#!/usr/bin/env python3
"""Turn raw simulator screenshots into App Store Connect upload sets.

    python3 tool/appstore_shots.py [--src DIR] [--targets iphone-6.9,ipad-13]
    python3 tool/appstore_shots.py --captions --src DIR [--locales ja,de-DE]

Input:  build/store_screenshots/*.png  (tool/store_screenshots.sh, 1320x2868)
Output: ../store/appstore_screenshots/<size>/NN_<name>.png

With --captions, DIR holds one folder per app language (DIR/en/01_globe.png, …)
and every store locale in ../store/appstore_captions.json gets its own set with
a headline: ../store/appstore_screenshots/localized/<locale>/<size>/, plus
play-phone (1080x1920) and play-tablet (1600x2560). A locale the app does not
speak shows what the app would (lib/l10n/lang.dart): Czech for sk, else English.

Two fitting strategies, picked per target:

  cover  — the target's aspect matches the capture (both 19.5:9), so scale
           and trim the few leftover pixels.
  frame  — iPad is 3:4 against a 19.5:9 capture; cropping would throw away
           most of the screen, so the capture is centred at full height on
           the app's cream background.

Output is RGB without alpha: App Store Connect rejects an alpha channel.
"""
import json
import pathlib
import re
import sys

from PIL import Image, ImageDraw, ImageFilter, ImageFont

APP = pathlib.Path(__file__).resolve().parent.parent
DEFAULT_SRC = APP / "build" / "store_screenshots"
OUT_DIR = APP.parent / "store" / "appstore_screenshots"

# iPhone 6.9" is mandatory; iPad 13" too, because the Xcode target declares
# TARGETED_DEVICE_FAMILY "1,2".
TARGETS = {
    "iphone-6.9": ((1290, 2796), "cover"),
    # The "iPhone with Dynamic Island (medium display)" slot (6.1" / 6.3")
    # takes 1206x2622 or 1179x2556 and nothing larger.
    "iphone-6.3": ((1206, 2622), "cover"),
    "ipad-13": ((2064, 2752), "frame"),
}

FRAME_BG = (250, 232, 214)  # peach, a shade deeper than the app's cream


CAPTION_TARGETS = {
    "iphone-6.9": (1320, 2868),
    "ipad-13": (2064, 2752),
    "play-phone": (1080, 1920),
    "play-tablet": (1600, 2560),
}
APP_LANGS = {"cs", "en", "de", "pt", "es", "fr"}
CAPTION_COLOR = (178, 84, 48)
NOTE_COLOR = (110, 82, 72)
# Baloo 2 covers Latin only; the rest are macOS system fonts.
SCRIPT_FONTS = {
    "ja": "/System/Library/Fonts/ヒラギノ角ゴシック W7.ttc",
    "ko": "/System/Library/Fonts/AppleSDGothicNeo.ttc",
    "ru": "/System/Library/Fonts/SFNSRounded.ttf",
    "uk": "/System/Library/Fonts/SFNSRounded.ttf",
}


def baloo():
    found = sorted(pathlib.Path.home().glob(".pub-cache/git/CuteKidFonts-*/fonts/Baloo2-Variable.ttf"))
    if not found:
        raise SystemExit("Baloo 2 not found: run `flutter pub get` first")
    return str(found[-1])


def caption_font(locale, size, bold=True):
    path = SCRIPT_FONTS.get(locale) or baloo()
    if path.endswith("AppleSDGothicNeo.ttc"):
        return ImageFont.truetype(path, size, index=6 if bold else 2)
    f = ImageFont.truetype(path, size)
    try:
        axes = f.get_variation_axes()
    except OSError:
        return f  # static font
    f.set_variation_by_axes([
        (760 if bold else 500) if a["name"] in (b"Weight", "Weight") else a["default"] for a in axes])
    return f


def wrap(text, f, width):
    """Break at spaces; Japanese has none, so there also after a particle."""
    words = re.split(r"(?<=[をのにで])", text) if " " not in text else text.split(" ")
    joint = "" if " " not in text else " "
    lines = [words[0]]
    for w in filter(None, words[1:]):
        if f.getlength(lines[-1] + joint + w) <= width:
            lines[-1] += joint + w
        else:
            lines.append(w)
    return lines


def captioned(im, size, locale, title, note):
    tw, th = size
    canvas = Image.new("RGB", size, FRAME_BG)
    draw = ImageDraw.Draw(canvas)
    head, pad = round(th * 0.15), round(tw * 0.06)
    note_h = round(th * 0.028) if note else 0
    px = round(tw * 0.085)
    while True:
        f = caption_font(locale, px)
        lines = wrap(title, f, tw - 2 * pad)
        lh = round(px * 1.12)
        if len(lines) <= 2 and max(map(f.getlength, lines)) <= tw - 2 * pad and lh * len(lines) + note_h <= head * 0.8:
            break
        px -= 2
    y = (head - lh * len(lines) - note_h) // 2 + lh // 2 + round(th * 0.008)
    for line in lines:
        draw.text((tw / 2, y), line, font=f, fill=CAPTION_COLOR, anchor="mm")
        y += lh
    if note:
        draw.text((tw / 2, y - lh // 2 + note_h * 0.6), note, font=caption_font(locale, round(th * 0.018), False),
                  fill=NOTE_COLOR, anchor="mm")

    bottom = round(th * 0.025)
    h = th - head - bottom
    w = round(im.width * h / im.height)
    if w > tw - 2 * pad:
        w = tw - 2 * pad
        h = round(im.height * w / im.width)
    shot = im.resize((w, h), Image.LANCZOS)
    radius = round(w * 0.06)
    mask = Image.new("L", shot.size, 0)
    ImageDraw.Draw(mask).rounded_rectangle([0, 0, w - 1, h - 1], radius=radius, fill=255)
    x, y = (tw - w) // 2, head
    shadow = Image.new("RGBA", size, (0, 0, 0, 0))
    shadow.paste((62, 39, 35, 80), (x, y + round(th * 0.006)), mask)
    shadow = shadow.filter(ImageFilter.GaussianBlur(round(th * 0.009)))
    canvas.paste(shadow, (0, 0), shadow)
    canvas.paste(shot, (x, y), mask)
    return canvas


def caption_sets(src, wanted):
    captions = json.loads((APP.parent / "store" / "appstore_captions.json").read_text())
    for locale, texts in captions.items():
        if locale.startswith("_") or (wanted and locale not in wanted):
            continue
        code = locale.split("-")[0]
        lang = "cs" if code == "sk" else code if code in APP_LANGS else "en"
        for target, size in CAPTION_TARGETS.items():
            out = OUT_DIR / "localized" / locale / target
            out.mkdir(parents=True, exist_ok=True)
            for old in out.glob("*.png"):
                old.unlink()
            for i, path in enumerate(sorted((src / lang).glob("*.png"))):
                im = flatten(Image.open(path))
                if target.startswith("play"):
                    im = im.crop((0, round(im.width * 0.135), im.width, im.height))  # no iOS status bar
                captioned(im, size, locale, texts[path.stem], texts.get("note") if i == 0 else None).save(
                    out / path.name, "PNG")
        print(f"{locale:<6} from {lang}")


def flatten(im):
    if im.mode != "RGBA":
        return im.convert("RGB")
    bg = Image.new("RGB", im.size, (255, 255, 255))
    bg.paste(im, (0, 0), im)
    return bg


def cover(im, size):
    tw, th = size
    scale = max(tw / im.width, th / im.height)
    scaled = im.resize((round(im.width * scale), round(im.height * scale)), Image.LANCZOS)
    left = (scaled.width - tw) // 2
    top = (scaled.height - th) // 2
    return scaled.crop((left, top, left + tw, top + th))


def frame(im, size):
    tw, th = size
    margin = round(th * 0.06)
    scale = (th - 2 * margin) / im.height
    shot = im.resize((round(im.width * scale), round(im.height * scale)), Image.LANCZOS)

    radius = round(shot.width * 0.045)
    mask = Image.new("L", shot.size, 0)
    ImageDraw.Draw(mask).rounded_rectangle([0, 0, shot.width - 1, shot.height - 1], radius=radius, fill=255)

    canvas = Image.new("RGB", size, FRAME_BG)
    pos = ((tw - shot.width) // 2, (th - shot.height) // 2)

    shadow = Image.new("RGBA", size, (0, 0, 0, 0))
    shadow.paste((62, 39, 35, 70), (pos[0], pos[1] + round(margin * 0.35)), mask)
    shadow = shadow.filter(ImageFilter.GaussianBlur(round(margin * 0.5)))
    canvas.paste(shadow, (0, 0), shadow)

    canvas.paste(shot, pos, mask)
    return canvas


def main():
    argv = sys.argv[1:]
    src = pathlib.Path(argv[argv.index("--src") + 1]) if "--src" in argv else DEFAULT_SRC
    if "--captions" in argv:
        wanted = argv[argv.index("--locales") + 1].split(",") if "--locales" in argv else None
        return caption_sets(src, wanted)
    targets = dict(TARGETS)
    if "--targets" in argv:
        targets = {n: TARGETS[n] for n in argv[argv.index("--targets") + 1].split(",")}

    # The capture names already carry their order (01_globe, 02_…).
    shots = sorted(src.glob("*.png"))
    if not shots:
        raise SystemExit(f"no screenshots in {src}")

    for name, (size, mode) in targets.items():
        out = OUT_DIR / name
        out.mkdir(parents=True, exist_ok=True)
        # Drop the old set so no stale file is left to be uploaded by mistake.
        for old in out.glob("*.png"):
            old.unlink()
        for path in shots:
            im = flatten(Image.open(path))
            result = cover(im, size) if mode == "cover" else frame(im, size)
            dest = out / path.name
            result.save(dest, "PNG")
            print(f"{name:<12} {size[0]}x{size[1]}  {dest.name}")


if __name__ == "__main__":
    main()
