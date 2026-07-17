import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../domain/usecases/url_interceptor_usecase.dart';

class WebviewPage extends StatefulWidget {
  const WebviewPage({super.key});

  @override
  State<WebviewPage> createState() => _WebviewPageState();
}

class _WebviewPageState extends State<WebviewPage> {
  late final WebViewController _webController;
  final UrlInterceptorUseCase _interceptor = const UrlInterceptorUseCase();

  bool _navigationLocked = false;

  @override
  void initState() {
    super.initState();
    _initializeWebView();
  }

  void _initializeWebView() {
    _webController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..addJavaScriptChannel(
        'ClickChannel',
        onMessageReceived: _handleJavaScriptMessage,
      )
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (_) => _injectClickListener(),
        ),
      )
      ..loadRequest(Uri.parse('https://www.espn.in/'));
  }

  void _handleJavaScriptMessage(JavaScriptMessage message) {
    if (_navigationLocked) return;

    _navigationLocked = true;

    final routeName = _interceptor.execute(message.message);

    if (!mounted) {
      _navigationLocked = false;
      return;
    }

    Navigator.of(context).pushNamed(routeName).then((_) {
      if (mounted) {
        setState(() {
          _navigationLocked = false;
        });
      }
    });
  }

  Future<void> _injectClickListener() async {
    try {
      await _webController.runJavaScript('''
        document.addEventListener('click', function(event) {
          const anchor = event.target.closest('a');
          if (!anchor) return;

          event.preventDefault();
          event.stopPropagation();

          const clickedText = (anchor.textContent || '')
              .toLowerCase()
              .trim();

          let targetUrl = (anchor.href || '')
                .toLowerCase()
                .split('?')[0];

          const isFootballTab =
            clickedText === 'football' ||
            clickedText === 'soccer' ||
            targetUrl.endsWith('/football') ||
            targetUrl.endsWith('/football/') ||
            targetUrl.endsWith('/soccer') ||
            targetUrl.endsWith('/soccer/');

          ClickChannel.postMessage(
            isFootballTab ? 'football' : 'other'
          );
        }, true);
      ''');
    } catch (e) {
      debugPrint('Error injecting JS: \$e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        // Wrapping in Material and LayoutBuilder to resolve platform view constraint issues
        child: Material(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SizedBox(
                width: constraints.maxWidth,
                height: constraints.maxHeight,
                child: WebViewWidget(
                  controller: _webController,
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
