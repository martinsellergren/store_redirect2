import 'package:flutter_test/flutter_test.dart';
import 'package:store_redirect2/store_redirect2.dart';
import 'package:store_redirect2/store_redirect2_platform_interface.dart';
import 'package:store_redirect2/store_redirect2_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockStoreRedirect2Platform
    with MockPlatformInterfaceMixin
    implements StoreRedirect2Platform {
  @override
  Future<void> redirect({String? androidAppId, String? iOSAppId}) async {}
}

void main() {
  final StoreRedirect2Platform initialPlatform = StoreRedirect2Platform.instance;

  test('$MethodChannelStoreRedirect2 is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelStoreRedirect2>());
  });

  test('redirect', () async {
    MockStoreRedirect2Platform fakePlatform = MockStoreRedirect2Platform();
    StoreRedirect2Platform.instance = fakePlatform;

    await StoreRedirect.redirect(androidAppId: 'com.example.app', iOSAppId: '123456789');
  });
}
