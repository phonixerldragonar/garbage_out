
import 'package:garbage_out/src/utils/web_view_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'web_service_controller.g.dart';

@riverpod
WebViewService webViewServiceGmail(ref) =>
    WebViewService(initialUrl: 'https://mail.google.com');

@riverpod
WebViewService webViewServiceApple(ref) =>
    WebViewService(initialUrl: 'https://www.apple.com/');
