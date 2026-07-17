import 'package:flutter/material.dart';

import 'core/routes.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final appTheme = ThemeData(
      colorSchemeSeed: Colors.blue,
      useMaterial3: true,
    );

    return MaterialApp(
      title: 'Yamin HTML Rendering',
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      initialRoute: AppRoutes.webview,
      routes: AppRoutes.getRoutes(),
    );
  }
}