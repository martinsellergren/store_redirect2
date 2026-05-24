import 'package:flutter/material.dart';
import 'package:store_redirect2/store_redirect2.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: _HomePage());
  }
}

class _HomePage extends StatelessWidget {
  const _HomePage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('store_redirect2 example')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => StoreRedirect.redirect(
            // androidAppId: 'com.masel.localoresweden',
            // iOSAppId: '1609258294',
          ),
          child: const Text('Open Store'),
        ),
      ),
    );
  }
}
