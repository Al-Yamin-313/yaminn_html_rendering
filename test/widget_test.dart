import 'package:flutter_test/flutter_test.dart';
import 'package:yamin_html_rendering_local/main.dart';
import 'package:webview_flutter/webview_flutter.dart';

void main() {
  testWidgets('App should load WebViewPage initially', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that WebviewPage is rendered.
    // Since WebViewWidget is a platform view, we can check for its presence in the tree.
    expect(find.byType(WebViewWidget), findsOneWidget);
  });
}
