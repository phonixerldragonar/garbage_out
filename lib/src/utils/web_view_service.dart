import 'package:webview_flutter/webview_flutter.dart';

class WebViewService {
  const WebViewService({required this.initialUrl});

  final String initialUrl;

  WebViewController createWebViewController() {
    return WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {},
          onPageStarted: (String url) {},
          onPageFinished: (String url) {},
          onWebResourceError: (WebResourceError error) {},
        ),
      )
      ..loadRequest(Uri.parse(initialUrl));
  }
}

