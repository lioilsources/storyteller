import 'package:flutter/widgets.dart' show Locale, WidgetsBinding;
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Jazyky rozhraní (lib/l10n/app_*.arb). Obsah balíčků (karty, nápovědy,
/// přechody) jde za ním, pokud ho binárka v tom jazyce nese — jinak česky
/// nebo anglicky, viz `RagStore.openBundled`. `zh` je zjednodušená čínština,
/// `zh_Hant` tradiční; portugalština je jedna (brazilská).
const supportedLangs = [
  'cs', 'en', 'de', 'pt', 'es', 'fr', //
  'ar', 'bn', 'ca', 'da', 'el', 'fi', 'gu', 'he', 'hi', 'hr', 'hu', 'id', 'it', 'ja', 'kn', 'ko', 'ml', 'mr', 'ms', 'nb', 'nl', 'or', 'pa', 'pl', //
  'ro', 'ru', 'sk', 'sl', 'sv', 'ta', 'te', 'th', 'tr', 'uk', 'ur', 'vi', 'zh', 'zh_Hant',
];

/// `--dart-define=STORYTELLER_LANG=en` přebije jazyk zařízení (screenshoty, vývoj).
const _forced = String.fromEnvironment('STORYTELLER_LANG');

/// Jazyk zařízení → jazyk appky: podporované jazyky samy za sebe
/// (portugalština je brazilská, i pro pt-PT; norština `no` je `nb`, hebrejština
/// `iw` je `he`; čínština podle písma nebo země), všechno ostatní anglicky.
String resolveLang(Iterable<Locale> device) {
  if (supportedLangs.contains(_forced)) return _forced;
  for (final l in device) {
    final c = switch (l.languageCode) {
      'no' => 'nb',
      'iw' => 'he',
      'zh' => _isTraditional(l) ? 'zh_Hant' : 'zh',
      final other => other,
    };
    if (supportedLangs.contains(c)) return c;
  }
  return 'en';
}

bool _isTraditional(Locale l) => l.scriptCode == 'Hant' || (l.scriptCode == null && const {'TW', 'HK', 'MO'}.contains(l.countryCode));

/// App language → [Locale] of the generated localizations (`zh_Hant` has a script subtag).
Locale localeOfLang(String lang) => lang == 'zh_Hant' ? const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant') : Locale(lang);

/// Jazyk rozhraní pro tenhle běh appky. Přepnutí jazyka v systému iOS
/// i Android appku restartuje, takže se počítá jednou. Přes binding,
/// ne `PlatformDispatcher.instance`: testy jazyk nastavují na bindingu.
final appLangProvider = Provider<String>((ref) => resolveLang(WidgetsBinding.instance.platformDispatcher.locales));

/// Jméno z geo assetu (`assets/geo/*.json`): `n` je česky, `n_<lang>`
/// ostatní jazyky; kde překlad chybí, anglicky, a nakonec česky.
String geoName(Map<String, dynamic> j, String lang) => (lang == 'cs' ? null : j['n_$lang'] as String? ?? j['n_en'] as String?) ?? j['n'] as String;
