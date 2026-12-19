// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Pohádkomat';

  @override
  String get globeLoadFailed => 'Não foi possível carregar o planeta.';

  @override
  String get globeLoading => 'Preparando o planeta…';

  @override
  String get globeTitle => 'Um conto de onde?';

  @override
  String get globeDownloadedTooltip => 'Histórias baixadas';

  @override
  String get globeHintFar =>
      'Gire o planeta ou toque em um país. Os países verdes já têm contos da nossa coleção, os cinzas ainda não.';

  @override
  String get globeHintNear =>
      'Toque em um país ou em um monumento. Os países verdes já têm contos da nossa coleção, os cinzas ainda não.';

  @override
  String get globeWhole => 'O planeta inteiro';

  @override
  String get globeZoomIn => 'Aproximar';

  @override
  String get globeZoomOut => 'Afastar';

  @override
  String globeZoomInto(String region) {
    return 'Ir para $region →';
  }

  @override
  String get globeTellHere => 'Contar uma história daqui';

  @override
  String globeTellFrom(String from) {
    return 'Contar uma história $from →';
  }

  @override
  String get globeOpenSea => 'Mar aberto';

  @override
  String globeRegionCount(int n) {
    return '$n países juntos. Aproxime e escolha um.';
  }

  @override
  String get globeTurnToCountry => 'Gire o planeta até um país.';

  @override
  String get globeNothingHere => 'Ainda não temos contos daqui.';

  @override
  String get globeSpin => 'Girar';

  @override
  String motifsFromPack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n motivos',
      one: '1 motivo',
    );
    return '$_temp0 do pacote';
  }

  @override
  String plusFromPack(String base, int n) {
    return '$base + $n do pacote';
  }

  @override
  String motifsFromTales(int motifs, int tales) {
    String _temp0 = intl.Intl.pluralLogic(
      motifs,
      locale: localeName,
      other: '$motifs motivos',
      one: '1 motivo',
    );
    String _temp1 = intl.Intl.pluralLogic(
      tales,
      locale: localeName,
      other: '$tales contos',
      one: '1 conto',
    );
    return '$_temp0 de $_temp1';
  }

  @override
  String get offerWaitingStore => 'Esperando a loja…';

  @override
  String offerDownloading(int percent) {
    return 'Baixando contos… $percent %';
  }

  @override
  String offerBuy(String name, int n, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n contos',
      one: '1 conto',
    );
    return 'Comprar $name: $_temp0 por $price';
  }

  @override
  String offerDownloadFree(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n contos',
      one: '1 conto',
    );
    return 'Baixar $name: $_temp0 grátis ($size)';
  }

  @override
  String offerDownloadOwned(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n contos',
      one: '1 conto',
    );
    return 'Baixar $name: $_temp0 ($size)';
  }

  @override
  String offerDownloadTooltip(String name) {
    return 'Baixar $name';
  }

  @override
  String talesComing(int n, String region) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n contos',
      one: '1 conto',
    );
    return 'Estamos preparando $_temp0 daqui para o pacote $region.';
  }

  @override
  String talesFreeCount(int n) {
    return '$n grátis';
  }

  @override
  String talesInParts(int n, int parts, String region, String range) {
    String _temp0 = intl.Intl.pluralLogic(
      parts,
      locale: localeName,
      other: 'partes',
      one: 'parte',
    );
    return '$n em $region, $_temp0 $range';
  }

  @override
  String talesTotal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n contos',
      one: '1 conto',
    );
    return '$_temp0';
  }

  @override
  String talesTotalFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n contos grátis',
      one: '1 conto grátis',
    );
    return '$_temp0';
  }

  @override
  String talesYouHave(int n) {
    return 'você tem $n';
  }

  @override
  String talesMoreComing(int n) {
    return 'mais $n a caminho';
  }

  @override
  String get castTitle => 'Quem participa?';

  @override
  String get castCaption =>
      'Toque em uma carta para trocar de personagem. Tire uma carta com o X. Música e sons sempre vêm prontos com o pacote do país — só a imagem de uma personagem às vezes demora um pouquinho.';

  @override
  String get castAdd => 'Adicionar personagem';

  @override
  String get castCount => 'Elenco: ';

  @override
  String get castShuffleAll => 'Embaralhar tudo';

  @override
  String get next => 'Continuar →';

  @override
  String get shuffle => 'Embaralhar';

  @override
  String get motifTaskTitle => 'Qual é a missão?';

  @override
  String get motifProblemTitle => 'Qual é o problema?';

  @override
  String get motifEndingTitle => 'Como termina?';

  @override
  String get motifTaskCaption =>
      'Toque em uma carta para escolher a missão da personagem principal.';

  @override
  String get motifProblemCaption =>
      'Toque em uma carta para escolher um obstáculo ou um vilão.';

  @override
  String get motifEndingCaption =>
      'Toque em uma carta para escolher um final feliz.';

  @override
  String get outlineTitle => 'Roteiro';

  @override
  String get outlineSummary => 'A história em resumo';

  @override
  String get outlineCharacters => 'Personagens';

  @override
  String get outlineTask => 'Missão';

  @override
  String get outlineProblem => 'Problema';

  @override
  String get outlineEnding => 'Final';

  @override
  String get outlineAgain => 'Começar de novo';

  @override
  String get outlineTell => 'Vou contar →';

  @override
  String get outlineHero => 'A personagem principal';

  @override
  String get beatCastTitle => 'Quem participa';

  @override
  String get beatTaskTitle => 'O que havia para fazer';

  @override
  String get beatProblemTitle => 'O que atrapalhou';

  @override
  String get beatEndingTitle => 'Como terminou';

  @override
  String get beatCastCaption =>
      'Apresente as personagens. Onde estão, como são, o que têm de especial?';

  @override
  String get beatTaskCaption =>
      'Conte o que a personagem principal quer e por que parte em viagem.';

  @override
  String get beatProblemCaption =>
      'Coloque algo no caminho. Por um tempo, deve parecer que não vai dar certo.';

  @override
  String get beatEndingCaption =>
      'Leve a história até o fim. Sem pressa — o final é o que a criança mais lembra.';

  @override
  String get narrNoEmbedder => 'o modelo das dicas não está nesta versão';

  @override
  String get narrGenericFallback =>
      'O pacote ainda não tem nada para isto — uma dica geral:';

  @override
  String get narrNotComposed => 'Esta história não está mais montada.';

  @override
  String get narrComposeNew => 'Montar uma nova';

  @override
  String narrTitle(int i, int n) {
    return 'Contando — $i de $n';
  }

  @override
  String narrBridge(String bridge) {
    return 'Como continuar: $bridge';
  }

  @override
  String get narrWhatsHappening =>
      'O que está acontecendo agora? (opcional, você pode ditar)';

  @override
  String get narrHintNote =>
      'Uma dica — não leia em voz alta, só use como ponto de partida.';

  @override
  String get narrHintGeneric => 'geral';

  @override
  String get narrHintMotif => 'para o motivo';

  @override
  String get narrSoundsNote =>
      'Sons — toque um quando combinar com a história.';

  @override
  String get narrMoodTense => 'tensão';

  @override
  String get narrMoodCalm => 'calma';

  @override
  String get narrSearching => 'Procurando…';

  @override
  String get narrHint => 'Me dê uma dica';

  @override
  String get narrAnother => 'Mais uma';

  @override
  String get back => 'Voltar';

  @override
  String get narrEnd => 'Fim';

  @override
  String get narrNext => 'Próximo →';

  @override
  String get narrGoodNight => 'Boa noite.';

  @override
  String get narrGoodNightBody =>
      'Ainda não dá para fazer uma imagem final nem guardar numa biblioteca — esta história não vai para lugar nenhum, ficou só entre vocês dois.';

  @override
  String get close => 'Fechar';

  @override
  String get settingsRate => 'Avaliar o app';

  @override
  String get artExact => 'ilustração · para este motivo';

  @override
  String get artSimilar => 'ilustração · uma cena parecida';

  @override
  String get artCard => 'carta do motivo · ainda não há cena para este passo';

  @override
  String get packDownloadFailed => 'Não foi possível baixar os contos.';

  @override
  String get packPartUnavailable => 'Esta parte não pode ser comprada agora.';

  @override
  String get packPurchasePending =>
      'A compra está aguardando aprovação. A parte será baixada assim que for aprovada.';

  @override
  String get packPurchaseFailed => 'A compra não foi concluída.';

  @override
  String get packScenesFailed => 'Não foi possível baixar as imagens.';

  @override
  String get packNoDownloads => 'Downloads não estão disponíveis aqui.';

  @override
  String get packOffline =>
      'Estamos sem internet — tente de novo quando houver sinal.';

  @override
  String get restoreNone => 'Não há compras nesta conta.';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n partes restauradas. Baixe no planeta.',
      one: '1 parte restaurada. Baixe no planeta.',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'Não foi possível restaurar as compras — tente de novo quando houver sinal.';

  @override
  String get storageTitle => 'Histórias baixadas';

  @override
  String get storageEmpty =>
      'Nada ainda — mais contos podem ser baixados no planeta.';

  @override
  String storageSummary(int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pacotes',
      one: '1 pacote',
    );
    return '$_temp0, $size';
  }

  @override
  String storageScenes(String iso) {
    return 'Cenas $iso';
  }

  @override
  String get storageFree => 'grátis';

  @override
  String get storageBought => 'comprado';

  @override
  String get storageDelete => 'Apagar';

  @override
  String storageScenesSubtitle(String size) {
    return 'Uma imagem para cada passo da história · $size · grátis';
  }

  @override
  String get storageDownload => 'Baixar';

  @override
  String get storageNothingFreed => 'Tudo foi usado nos últimos 30 dias.';

  @override
  String storageFreed(String size) {
    return '$size liberados.';
  }

  @override
  String get storageFreeUp => 'Liberar espaço (sem uso há 30 dias)';

  @override
  String get storageRestoring => 'Restaurando compras…';

  @override
  String get storageRestore => 'Restaurar compras';

  @override
  String get decimalSeparator => ',';
}
