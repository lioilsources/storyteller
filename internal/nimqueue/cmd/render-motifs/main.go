// Command render-motifs renders one card image per RAG pack motif with
// flux-schnell (gen-queue on Spark), in the same watercolor style as the
// hand-picked cards in app/assets/motifs/. rag.build_pack then embeds the
// images into the pack (table motif_images), so art ships with the data.
//
// Input is a JSON array of {"id", "text_en"} — rag/data/motif_cards.json
// (rag.build_pack --export-cards) or, with -kind scene, scene_cards.json
// (--export-scenes: scene_prompts with a generic hero in the character
// slot). Resumable: an id whose <id>.jpg already exists is skipped.
//
//	go run ./internal/nimqueue/cmd/render-motifs \
//	  -in rag/data/motif_cards.json -out rag/data/motif_images
//
// flux-schnell and swarm-director don't fit on Spark together: stop the
// director before running this, bring it back after.
//
// -backend comfy renders through ComfyUI instead, with the workflow in
// -model-dir (default comfy/workflows/qwen-image: Qwen-Image, Apache 2.0,
// the model for shipped app graphics). Same prompts and seeds; the PNG
// ComfyUI returns is re-encoded as JPEG so packs keep one format.
package main

import (
	"bytes"
	"context"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"flag"
	"fmt"
	"image"
	"image/jpeg"
	_ "image/png"
	"log"
	"os"
	"path/filepath"
	"sync"
	"sync/atomic"
	"time"

	"github.com/lioilsources/storyteller/internal/comfy"
	"github.com/lioilsources/storyteller/internal/contentkey"
	"github.com/lioilsources/storyteller/internal/nimqueue"
)

// style for motif-card and scene: the sentence framed as a painted scene.
// The original ", soft watercolor illustration for a children's picture
// book, …, no text" (2026-09-25) had flux-schnell letter fake captions
// onto ~40% of renders (2026-09-28); it ignores "no text", and "picture
// book" invites a caption.
const scenePrefix = "Watercolor painting of a scene: "
const style = ". Soft warm colors, gentle storybook painting, wide view."

// characterStyle for -kind character: "picture book" plus an abstract
// motif ("who offers deceptive advice") made flux-schnell letter a fake
// caption onto about half the cards (2026-09-28); it ignores "no text".
// A portrait framing with nothing to caption keeps them wordless.
const characterPrefix = "Watercolor character portrait: "
const characterStyle = ". One figure, full body, standing on a plain soft cream background, soft warm colors, gentle storybook painting."

// framing is the prompt wrapper per -style. watercolor is tier 0 (above);
// pixar-3d is the tier 2 style the user picked flux-schnell for (2026-09-30,
// STORYTELLER_CHARACTER_MODELS.md), block from the lab's storyteller-styles
// candidate, with the same "nothing to caption" framing. The seed does not
// depend on the style, so both variants share composition (MODELS_PLAN §0.1).
//
// sticker is for the globe's landmark icons (STORYTELLER_GLOBE_PLAN.md
// §6.2): text_en names an object, not a scene, and the flat background is
// there to be cut away afterwards (app/tool/build_globe_atlas.py), so it must be a
// colour no building is — hence -bg. Same wrapper for every -kind.
type framing struct{ scenePrefix, sceneSuffix, charPrefix, charSuffix string }

const stickerPrefix = "Cute sticker icon of "
const stickerSuffix = ", children's cartoon sticker with a thick white outline, soft flat shading, light from the top left, one single object centered with empty space all around it, plain flat solid %s background."

var framings = map[string]framing{
	"watercolor": {scenePrefix, style, characterPrefix, characterStyle},
	"pixar-3d": {
		"3D animated film still of a scene: ",
		". Pixar-style render, soft global illumination, rounded stylized proportions, warm colors, wide view.",
		"3D animated film character render: ",
		". One figure, full body, standing on a plain soft cream background, Pixar-style, smooth subsurface skin, big expressive eyes, soft global illumination, rounded stylized proportions.",
	},
}

type card struct {
	ID     string `json:"id"`
	TextEn string `json:"text_en"`
}

// seed is stable per motif: contentkey.Seed over sha256("motif-card", id),
// so a re-render of the same motif gives the same picture. The flux-schnell
// NIM rejects seeds ≥ 2^32 with HTTP 422 (found 2026-09-27: every job of the
// first run failed on it), so only the low 32 bits go out.
func seed(kind, id string) int64 {
	h := sha256.Sum256([]byte(kind + "\x1f" + id))
	s, err := contentkey.Seed(hex.EncodeToString(h[:]))
	if err != nil {
		panic(err) // a sha256 hex digest always satisfies Seed
	}
	return s & 0xffffffff
}

func main() {
	url := flag.String("url", nimqueue.DefaultURL(), "gen-queue base URL (Spark LAN); default from SPARK_HOST")
	in := flag.String("in", "rag/data/motif_cards.json", "JSON array of {id, text_en}")
	out := flag.String("out", "rag/data/motif_images", "output dir, one <id>.jpg per motif")
	conc := flag.Int("concurrency", 2, "parallel jobs; gen-queue serialises on the one GPU anyway")
	kind := flag.String("kind", "motif-card", "seed namespace and prompt — motif-card, character (portrait framing) or scene")
	styleName := flag.String("style", "watercolor", "prompt framing: watercolor (tier 0), pixar-3d (tier 2) or sticker (globe icons); the seed is the same for all")
	timeout := flag.Duration("timeout", 5*time.Minute, "per-try wait incl. queueing; gen-queue is shared (2026-10-01: other sessions' batches queued our jobs past 90s, each timeout re-submitted a duplicate)")
	reroll := flag.String("reroll", "", "appended to the seed namespace: re-render a card that came out with fake lettering or a letterbox under a new seed")
	bg := flag.String("bg", "magenta", "-style sticker only: the flat background colour the icon is rendered on, to be keyed out afterwards")
	backend := flag.String("backend", "nim", "nim (flux-schnell via gen-queue, -url) or comfy (ComfyUI workflow in -model-dir, -comfy-url)")
	comfyURL := flag.String("comfy-url", "", "-backend comfy: ComfyUI base URL")
	modelDir := flag.String("model-dir", "comfy/workflows/qwen-image", "-backend comfy: workflow dir (txt2img.json + inputs.json)")
	negative := flag.String("negative", "text, letters, words, caption, watermark, signature, frame, border", "-backend comfy: negative prompt (Qwen-Image reads it; flux-schnell has none)")
	flag.Parse()
	fr, okStyle := framings[*styleName]
	if *styleName == "sticker" {
		suffix := fmt.Sprintf(stickerSuffix, *bg)
		fr, okStyle = framing{stickerPrefix, suffix, stickerPrefix, suffix}, true
	}
	if !okStyle {
		log.Fatalf("unknown -style %q (watercolor, pixar-3d, sticker)", *styleName)
	}

	raw, err := os.ReadFile(*in)
	if err != nil {
		log.Fatal(err)
	}
	var cards []card
	if err := json.Unmarshal(raw, &cards); err != nil {
		log.Fatal(err)
	}
	if err := os.MkdirAll(*out, 0o755); err != nil {
		log.Fatal(err)
	}

	var render func(ctx context.Context, prompt string, seed int64) ([]byte, error)
	switch *backend {
	case "nim":
		client := nimqueue.NewClient(*url)
		render = func(ctx context.Context, prompt string, seed int64) ([]byte, error) {
			// gen-queue labels it image/png but the bytes are JPEG (README).
			return client.GenerateSchnell(ctx, nimqueue.SchnellRequest{Prompt: prompt, Width: 1024, Height: 1024, Steps: 4, Seed: seed})
		}
	case "comfy":
		if *comfyURL == "" {
			log.Fatal("-backend comfy needs -comfy-url")
		}
		wf, im, err := comfy.LoadStage(*modelDir, "txt2img")
		if err != nil {
			log.Fatal(err)
		}
		client := comfy.NewClient(*comfyURL)
		render = func(ctx context.Context, prompt string, seed int64) ([]byte, error) {
			png, err := comfy.Render(ctx, client, wf, im, map[string]any{
				"prompt": prompt, "negative": *negative, "seed": seed, "width": 1024, "height": 1024,
			}, comfy.RenderOpts{Poll: 2 * time.Second, Timeout: *timeout})
			if err != nil {
				return nil, err
			}
			return toJPEG(png)
		}
	default:
		log.Fatalf("unknown -backend %q (nim, comfy)", *backend)
	}
	var ok, skipped, failed atomic.Int64
	jobs := make(chan card)
	var wg sync.WaitGroup
	for range *conc {
		wg.Add(1)
		go func() {
			defer wg.Done()
			for c := range jobs {
				path := filepath.Join(*out, c.ID+".jpg")
				if _, err := os.Stat(path); err == nil {
					skipped.Add(1)
					continue
				}
				var img []byte
				var err error
				for try := range 3 {
					ctx, cancel := context.WithTimeout(context.Background(), *timeout)
					prompt := fr.scenePrefix + c.TextEn + fr.sceneSuffix
					if *kind == "character" {
						prompt = fr.charPrefix + c.TextEn + fr.charSuffix
					}
					img, err = render(ctx, prompt, seed(*kind+*reroll, c.ID))
					cancel()
					if err == nil {
						break
					}
					log.Printf("  %s try %d: %v", c.ID, try+1, err)
					time.Sleep(time.Duration(try+1) * 3 * time.Second)
				}
				if err != nil {
					failed.Add(1)
					continue
				}
				tmp := path + ".tmp"
				if err := os.WriteFile(tmp, img, 0o644); err == nil {
					err = os.Rename(tmp, path)
				}
				if err != nil {
					log.Printf("  %s write: %v", c.ID, err)
					failed.Add(1)
					continue
				}
				if n := ok.Add(1); n%10 == 0 {
					log.Printf("rendered %d/%d", n, len(cards))
				}
			}
		}()
	}
	start := time.Now()
	for _, c := range cards {
		jobs <- c
	}
	close(jobs)
	wg.Wait()
	log.Printf("done in %s: %d rendered, %d already there, %d failed", time.Since(start).Round(time.Second), ok.Load(), skipped.Load(), failed.Load())
	if failed.Load() > 0 {
		os.Exit(1)
	}
}

// toJPEG re-encodes a ComfyUI PNG as the JPEG the packs carry.
func toJPEG(png []byte) ([]byte, error) {
	img, _, err := image.Decode(bytes.NewReader(png))
	if err != nil {
		return nil, fmt.Errorf("decode comfy image: %w", err)
	}
	var buf bytes.Buffer
	if err := jpeg.Encode(&buf, img, &jpeg.Options{Quality: 90}); err != nil {
		return nil, err
	}
	return buf.Bytes(), nil
}
