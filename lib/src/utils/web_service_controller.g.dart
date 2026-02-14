// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'web_service_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(webViewServiceGmail)
const webViewServiceGmailProvider = WebViewServiceGmailProvider._();

final class WebViewServiceGmailProvider
    extends $FunctionalProvider<WebViewService, WebViewService, WebViewService>
    with $Provider<WebViewService> {
  const WebViewServiceGmailProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'webViewServiceGmailProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$webViewServiceGmailHash();

  @$internal
  @override
  $ProviderElement<WebViewService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  WebViewService create(Ref ref) {
    return webViewServiceGmail(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WebViewService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WebViewService>(value),
    );
  }
}

String _$webViewServiceGmailHash() =>
    r'c86d12442904f606ff13cb94e4e002797e46af1f';

@ProviderFor(webViewServiceApple)
const webViewServiceAppleProvider = WebViewServiceAppleProvider._();

final class WebViewServiceAppleProvider
    extends $FunctionalProvider<WebViewService, WebViewService, WebViewService>
    with $Provider<WebViewService> {
  const WebViewServiceAppleProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'webViewServiceAppleProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$webViewServiceAppleHash();

  @$internal
  @override
  $ProviderElement<WebViewService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  WebViewService create(Ref ref) {
    return webViewServiceApple(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WebViewService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WebViewService>(value),
    );
  }
}

String _$webViewServiceAppleHash() =>
    r'85907976d82d9c54f80c3fed2105f1d00de33f17';
