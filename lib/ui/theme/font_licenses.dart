import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// The SIL Open Font License notice for every font bundled in
/// `assets/fonts/` (each family's copyright line, then the license once).
/// It is also served next to the fonts at `assets/assets/licenses/`, which is
/// what the OFL asks of a redistributed copy; `font_licenses_test` checks
/// that every bundled font is named in it.
const kFontLicenseAssetPath = 'assets/licenses/fonts-ofl.txt';

/// Registers [kFontLicenseAssetPath] with Flutter's license registry, like
/// the passphrase word lists' notice. Call once at startup (main.dart).
void registerFontLicenses() {
  LicenseRegistry.addLicense(() async* {
    final text = await rootBundle.loadString(kFontLicenseAssetPath);
    yield LicenseEntryWithLineBreaks(const [
      'DM Sans',
      'Instrument Serif',
      'JetBrains Mono',
      'Atkinson Hyperlegible',
      'Noto Sans Symbols 2',
      'Noto Sans Symbols',
      'Noto Sans Math',
    ], text);
  });
}
