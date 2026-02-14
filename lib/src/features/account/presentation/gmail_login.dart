import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../../../utils/web_service_controller.dart';

class GmailLogin extends ConsumerStatefulWidget {
  const GmailLogin({super.key});

  @override
  ConsumerState createState() => _GmailLoginState();
}

class _GmailLoginState extends ConsumerState<GmailLogin> {
  late final WebViewController webViewGmailController;

  @override
  void initState() {
    super.initState();
    webViewGmailController =
        ref.read(webViewServiceGmailProvider).createWebViewController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  AppBar(
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: Icon(Icons.arrow_back_ios_new),
        ),
      ),
      body: WebViewWidget(controller: webViewGmailController),
    );
  }
}
