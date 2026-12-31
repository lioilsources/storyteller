import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:ol1n_pass/ol1n_pass.dart';

import 'store_gateway.dart';

/// Ol1n Pass in Pohádkomat: owns every paid part (`*`) next to the app's own
/// purchases; the parts still download from the globe as after a purchase.
/// Builds without the RevenueCat keys have no Pass at all: no SDK start, no
/// button. The Firebase tester APK is built without them.
class PassAccess {
  PassAccess._();

  static const _iosKey = String.fromEnvironment('RC_IOS_KEY');
  static const _androidKey = String.fromEnvironment('RC_ANDROID_KEY');
  static const _keychainGroup = String.fromEnvironment('PASS_KEYCHAIN_GROUP');

  static bool get available =>
      !kIsWeb &&
      !unlockAllForDev &&
      switch (defaultTargetPlatform) {
        TargetPlatform.iOS => _iosKey.isNotEmpty,
        TargetPlatform.android => _androidKey.isNotEmpty,
        _ => false,
      };

  /// Starts the Pass SDK. Not awaited by main(): ownership follows
  /// [PassService.hasPass] whenever it arrives.
  static Future<void> init() async {
    if (!available) return;
    await PassService.instance.init(
      const PassConfig(
        appSlug: 'storyteller',
        revenueCatApiKeyIos: _iosKey,
        revenueCatApiKeyAndroid: _androidKey,
        iosKeychainAccessGroup: _keychainGroup,
      ),
    );
  }

  /// [store] with the Pass when this build has one.
  static StoreGateway wrap(StoreGateway store) {
    if (!available) return store;
    final pass = PassService.instance;
    return PassStoreGateway(store, pass.hasPass, restorePass: pass.restore);
  }

  /// No single "everything" product here: the paywall offers the Pass alone.
  static Future<void> showPaywall(BuildContext context) =>
      showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        builder: (context) => const PassPaywall(
          // Yearly is not sold, and link codes need pass-api.
          showYearly: false,
          showLinkCode: false,
        ),
      );
}

/// Opens the Pass paywall; nothing when the build has no Pass.
class PassButton extends StatelessWidget {
  const PassButton({super.key});

  @override
  Widget build(BuildContext context) {
    if (!PassAccess.available) return const SizedBox.shrink();
    return TextButton(
      style: TextButton.styleFrom(foregroundColor: const Color(0xFF3E2723)),
      onPressed: () => PassAccess.showPaywall(context),
      child: const Text(
        'OL1N PASS',
        style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 2),
      ),
    );
  }
}
