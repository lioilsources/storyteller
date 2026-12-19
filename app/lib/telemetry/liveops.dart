import 'package:flutter/foundation.dart';
import 'package:ol1n_liveops/ol1n_liveops.dart';
import 'package:ol1n_telemetry/ol1n_telemetry.dart';

import 'telemetry_dictionary.dart';

/// The App Store id of Pohádkomat (`apple_id` in StoreMetrics `apps.yaml`);
/// the "Ohodnotit appku" row opens its store page.
const kAppStoreId = '6816062136';

/// The success checkpoint (`core_action` in StoreMetrics `apps.yaml`): a
/// tale told to the end.
const kStoryFinished = 'story_finished';

/// The review prompt (ol1n_liveops, README "Jen hodnocení"): the package
/// decides when the native dialog shows; the app only reports the success.
/// Not a kids app (decision 2026-12-15), so `kids: false`.
Future<void> startLiveOps(String supportDir) => Ol1nLiveOps.init(LiveOpsConfig(
      app: kTelemetryApp,
      appVersion: kAppVersion,
      appStoreId: kAppStoreId,
      store: TelemetryLiveOpsStore(FileTelemetryStore('$supportDir/liveops')),
      kids: false,
      meter: Telemetry.track,
    ));

/// ol1n_liveops state kept by the telemetry package's file store.
class TelemetryLiveOpsStore implements LiveOpsStore {
  TelemetryLiveOpsStore(this._store);

  final TelemetryStore _store;

  @override
  Future<String?> read(String key) => _store.read(key);

  @override
  Future<void> write(String key, String value) => _store.write(key, value);

  @override
  Future<void> remove(String key) => _store.remove(key);
}

/// A tale was told to the end: counts towards the review rules. Call
/// [storyFinishedMoment] once the "Dobrou noc" dialog is gone.
void storyFinished() => Ol1nLiveOps.coreAction(kStoryFinished);

/// After the success has been seen; the package may show the native dialog.
void storyFinishedMoment() => reviewMoment(kStoryFinished);

/// The package's own rules decide the dialog (tested there); tests swap
/// this to see that the app reports the moment at all.
@visibleForTesting
void Function(String moment) reviewMoment = (m) => Ol1nLiveOps.review.happyMoment(m);
