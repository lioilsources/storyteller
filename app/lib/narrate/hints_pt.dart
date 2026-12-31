import 'beat.dart';

/// Brazilian Portuguese prompts, same two rules as the Czech ones:
/// `{postava}` stands only as the subject (labels aren't inflected), and
/// no pronoun or gendered ending (ele/ela, sozinho/sozinha) points back at
/// the character — Portuguese lets the subject drop, so none is needed.
const hintsPt = <StoryBeat, List<String>>{
  StoryBeat.cast: [
    'Como {postava} aparece pela primeira vez?',
    'O que {postava} está fazendo logo antes de a história começar?',
    'Do que {postava} tem medo?',
    'Como você percebe que {postava} está chegando?',
    'Quem deles se conhece há muito tempo, e de onde?',
    'Como está o tempo quando eles se encontram?',
    'O que {postava} leva no bolso?',
  ],
  StoryBeat.task: [
    'Quando {postava} entende que não tem outro jeito?',
    'Quem deu o conselho, e por que {postava} escuta?',
    'O que {postava} precisa deixar em casa?',
    'Qual é o tamanho do caminho, e por onde passa?',
    'O que {postava} promete antes de partir?',
    'Por que ninguém mais pode fazer isso?',
  ],
  StoryBeat.problem: [
    'Bem nessa hora se ouve um som — qual?',
    'O que dá errado primeiro?',
    'O que {postava} tenta primeiro, e por que não funciona?',
    'Quem se recusa a ajudar, mesmo podendo?',
    'O que aconteceria se todo mundo desistisse agora?',
    'Há algo de triste nesse obstáculo?',
    'O que {postava} diz em voz alta nesse momento?',
  ],
  StoryBeat.ending: [
    'Como {postava} resolve tudo no fim — com força ou com uma ideia?',
    'Quem ajuda, mesmo sem precisar?',
    'Qual é a primeira coisa que {postava} faz quando tudo acaba?',
    'O que está diferente no fim em relação ao começo?',
    'Para onde {postava} volta, e quem está esperando lá?',
    'Qual é a última frase antes de a luz se apagar?',
  ],
};

/// Who `{postava}` becomes when nobody was cast: "personagem" is used for
/// both genders in Brazil, and "a personagem principal" reads naturally
/// mid-sentence.
const heroPt = 'a personagem principal';
