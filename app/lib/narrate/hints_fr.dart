import 'beat.dart';

/// French prompts, same rules as the Czech ones (beat.dart): `{postava}` is
/// the subject (often after the verb: „Que fait {postava}…“), never after
/// „que“/„de“ that would have to elide before a vowel, and no il/elle or
/// gendered agreement points back at the character. A no-break space sits
/// before „?“ so it never wraps alone.
const hintsFr = <StoryBeat, List<String>>{
  StoryBeat.cast: [
    "À quoi ressemble {postava} à sa première apparition ?",
    "Que fait {postava} juste avant que toute l’histoire commence ?",
    "De quoi a peur {postava} ?",
    "Comment sait-on que c’est bien {postava} qui arrive ?",
    "Lesquels se connaissent depuis longtemps, et d’où ?",
    "Quel est le temps au moment de leur rencontre ?",
    "Que garde {postava} dans sa poche ?",
  ],
  StoryBeat.task: [
    "À quel moment comprend {postava} que rien d’autre n’est possible ?",
    "Qui a donné le conseil, et pourquoi l’écoute {postava} ?",
    "Que doit laisser {postava} à la maison ?",
    "Combien de temps dure le voyage, et que traverse la route ?",
    "Que promet {postava} avant de partir ?",
    "Pourquoi est-ce que personne d’autre ne peut le faire ?",
  ],
  StoryBeat.problem: [
    "Juste à ce moment, on entend un bruit — lequel ?",
    "Qu’est-ce qui tourne mal en premier ?",
    "Qu’essaie {postava} en premier, et pourquoi ça ne marche pas ?",
    "Qui refuse d’aider, alors que ce serait possible ?",
    "Et si tout le monde abandonnait maintenant ?",
    "Est-ce que cet obstacle cache quelque chose de triste ?",
    "Que dit {postava} à voix haute à ce moment-là ?",
  ],
  StoryBeat.ending: [
    "Avec quoi s’en sort {postava} à la fin — la force ou une bonne idée ?",
    "Qui aide, même sans y être obligé ?",
    "Que fait {postava} en tout premier, quand tout est fini ?",
    "Qu’est-ce qui a changé entre le début et la fin ?",
    "Où retourne {postava}, et qui attend là-bas ?",
    "Quelle est la dernière phrase avant d’éteindre la lumière ?",
  ],
};

/// Fills `{postava}` when nobody has been cast yet.
const heroFr = 'le personnage principal';
