import 'package:flutter/material.dart';

import '../presentation/pages/argentina_page.dart';
import '../presentation/pages/unavailable_page.dart';
import '../presentation/pages/webview_page.dart';

class AppRoutes {
  AppRoutes._();

  static const String webview = '/';
  static const String argentina = '/argentina';
  static const String unavailable = '/unavailable';

  static Map<String, WidgetBuilder> getRoutes() {
    return {
      webview: (context) => const WebviewPage(),
      argentina: (context) => const ArgentinaPage(),
      unavailable: (context) => const UnavailablePage(),
    };
  }
}