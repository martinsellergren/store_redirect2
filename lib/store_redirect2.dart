import 'store_redirect2_platform_interface.dart';

class StoreRedirect {
  /// Note: It will not work with the iOS Simulator
  static Future<void> redirect({String? androidAppId, String? iOSAppId}) {
    return StoreRedirect2Platform.instance.redirect(
      androidAppId: androidAppId,
      iOSAppId: iOSAppId,
    );
  }
}
