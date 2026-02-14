// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bin_slide_list.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(binSlideListItem)
const binSlideListItemProvider = BinSlideListItemProvider._();

final class BinSlideListItemProvider
    extends
        $FunctionalProvider<
          List<SlideImageQuote>,
          List<SlideImageQuote>,
          List<SlideImageQuote>
        >
    with $Provider<List<SlideImageQuote>> {
  const BinSlideListItemProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'binSlideListItemProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$binSlideListItemHash();

  @$internal
  @override
  $ProviderElement<List<SlideImageQuote>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<SlideImageQuote> create(Ref ref) {
    return binSlideListItem(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<SlideImageQuote> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<SlideImageQuote>>(value),
    );
  }
}

String _$binSlideListItemHash() => r'dcc2c0f161bf4982b496d55450a1944b765accf3';
