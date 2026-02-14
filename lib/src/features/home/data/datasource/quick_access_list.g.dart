// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quick_access_list.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(quickAccessListItem)
const quickAccessListItemProvider = QuickAccessListItemProvider._();

final class QuickAccessListItemProvider
    extends
        $FunctionalProvider<
          List<QuickAccess>,
          List<QuickAccess>,
          List<QuickAccess>
        >
    with $Provider<List<QuickAccess>> {
  const QuickAccessListItemProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'quickAccessListItemProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$quickAccessListItemHash();

  @$internal
  @override
  $ProviderElement<List<QuickAccess>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<QuickAccess> create(Ref ref) {
    return quickAccessListItem(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<QuickAccess> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<QuickAccess>>(value),
    );
  }
}

String _$quickAccessListItemHash() =>
    r'70d06e57b8980a64f2efef5f8232239d536dc23f';
