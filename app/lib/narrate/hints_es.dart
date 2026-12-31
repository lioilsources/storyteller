import 'beat.dart';

/// Spanish prompts, the same rules as the others in `beat.dart`:
/// `{postava}` only as the subject, and nothing that points back at the
/// character with a gender — no él/ella/lo/la, no -o/-a adjectives about
/// them. Every one is an open question.
const hintsEs = <StoryBeat, List<String>>{
  StoryBeat.cast: [
    '¿Cómo se ve {postava} al aparecer por primera vez?',
    '¿Qué hace {postava} justo antes de que empiece toda la historia?',
    '¿A qué le tiene miedo {postava}?',
    '¿Cómo sabes que viene {postava}?',
    '¿Quiénes se conocen desde hace mucho, y de dónde?',
    '¿Qué tiempo hace cuando se encuentran?',
    '¿Qué lleva {postava} en el bolsillo?',
  ],
  StoryBeat.task: [
    '¿Cuándo entiende {postava} que no hay otra salida?',
    '¿Quién dio el consejo, y por qué {postava} hace caso?',
    '¿Qué tiene que dejar {postava} en casa?',
    '¿Qué tan largo es el camino y por dónde pasa?',
    '¿Qué promete {postava} antes de salir?',
    '¿Por qué no puede hacerlo otra persona?',
  ],
  StoryBeat.problem: [
    'Justo entonces se oye un sonido: ¿cuál?',
    '¿Qué es lo primero que sale mal?',
    '¿Qué intenta {postava} primero, y por qué no funciona?',
    '¿Quién se niega a ayudar, aunque podría?',
    '¿Qué pasaría si ahora todos se rindieran?',
    '¿Hay algo triste en este obstáculo?',
    '¿Qué dice {postava} en voz alta en ese momento?',
  ],
  StoryBeat.ending: [
    '¿Con qué lo logra {postava} al final: con fuerza o con una idea?',
    '¿Quién ayuda, aunque no tenga por qué?',
    '¿Qué es lo primerísimo que hace {postava} cuando todo termina?',
    '¿Qué es diferente al final comparado con el principio?',
    '¿Adónde vuelve {postava}, y quién espera allí?',
    '¿Cuál es la última frase antes de apagar la luz?',
  ],
};

/// Who `{postava}` becomes when no cast was picked.
const heroEs = 'el personaje principal';
