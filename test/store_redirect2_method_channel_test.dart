import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:store_redirect2/store_redirect2_method_channel.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  MethodChannelStoreRedirect2 platform = MethodChannelStoreRedirect2();
  const MethodChannel channel = MethodChannel('store_redirect2');

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
          return null;
        });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  test('redirect', () async {
    await platform.redirect(androidAppId: 'com.example.app', iOSAppId: '123456789');
  });
}
