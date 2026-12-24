// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/app_shell.dart';
import 'services/waitway_api.dart';
import 'theme/waitway_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(WaitWayApp(api: ServerpodWaitWayApi(client)));
}

/// Root WaitWay Flutter application.
class WaitWayApp extends StatelessWidget {
  final WaitWayApi api;

  const WaitWayApp({
    super.key,
    required this.api,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WaitWay — Know the wait. Plan your day.',
      debugShowCheckedModeBanner: false,
      theme: WaitWayTheme.darkTheme(),
      home: WaitWayShell(api: api),
    );
  }
}
