import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:universal_platform/universal_platform.dart';

Future<bool> hasPdfSupport() async {
  if (UniversalPlatform.isMacOS ||
      UniversalPlatform.isIOS ||
      UniversalPlatform.isWindows ||
      UniversalPlatform.isWeb ||
      UniversalPlatform.isAndroid||
      defaultTargetPlatform == TargetPlatform.ohos) {
    return true;
  }
  return false;
}
