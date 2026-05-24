import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'store_redirect2_platform_interface.dart';

class MethodChannelStoreRedirect2 extends StoreRedirect2Platform {
  @visibleForTesting
  final methodChannel = const MethodChannel('store_redirect2');

  @override
  Future<void> redirect({String? androidAppId, String? iOSAppId}) async {
    await methodChannel.invokeMethod<void>('redirect', {
      'androidAppId': androidAppId,
      'iOSAppId': iOSAppId,
    });
  }
}
