import 'package:android_intent_plus/android_intent.dart';

void openLocationSetting() async {
  const AndroidIntent intent = AndroidIntent(
    action: 'android.settings.LOCATION_SOURCE_SETTINGS',
  );
  await intent.launch();
}
