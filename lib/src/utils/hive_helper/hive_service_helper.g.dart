// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hive_service_helper.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(hiveServiceHelper)
const hiveServiceHelperProvider = HiveServiceHelperProvider._();

final class HiveServiceHelperProvider
    extends
        $FunctionalProvider<
          HiveServiceHelper,
          HiveServiceHelper,
          HiveServiceHelper
        >
    with $Provider<HiveServiceHelper> {
  const HiveServiceHelperProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'hiveServiceHelperProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$hiveServiceHelperHash();

  @$internal
  @override
  $ProviderElement<HiveServiceHelper> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  HiveServiceHelper create(Ref ref) {
    return hiveServiceHelper(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(HiveServiceHelper value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<HiveServiceHelper>(value),
    );
  }
}

String _$hiveServiceHelperHash() => r'3b6b1e29181e3cbe7d6a3d8ba3522d61c74f89ed';
