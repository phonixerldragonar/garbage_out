// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dio_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(dioService)
const dioServiceProvider = DioServiceProvider._();

final class DioServiceProvider
    extends $FunctionalProvider<DioService, DioService, DioService>
    with $Provider<DioService> {
  const DioServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dioServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dioServiceHash();

  @$internal
  @override
  $ProviderElement<DioService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DioService create(Ref ref) {
    return dioService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DioService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DioService>(value),
    );
  }
}

String _$dioServiceHash() => r'7e63cc1206a728764ac55be98e456c2bda5dff56';
