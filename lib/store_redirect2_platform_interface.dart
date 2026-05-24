import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'store_redirect2_method_channel.dart';

abstract class StoreRedirect2Platform extends PlatformInterface {
  StoreRedirect2Platform() : super(token: _token);

  static final Object _token = Object();

  static StoreRedirect2Platform _instance = MethodChannelStoreRedirect2();

  static StoreRedirect2Platform get instance => _instance;

  static set instance(StoreRedirect2Platform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<void> redirect({String? androidAppId, String? iOSAppId}) {
    throw UnimplementedError('redirect() has not been implemented.');
  }
}
