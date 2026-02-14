import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../utils/web_service_controller.dart';

class AppleLogin extends ConsumerStatefulWidget {
  const AppleLogin({super.key});

  @override
  ConsumerState createState() => _AppleLoginState();
}

class _AppleLoginState extends ConsumerState<AppleLogin> {
  late final WebViewController webViewAppleController;

  @override
  void initState() {
    super.initState();
    webViewAppleController =
        ref.read(webViewServiceAppleProvider).createWebViewController();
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
      body: WebViewWidget(controller: webViewAppleController),
    );
  }
}
