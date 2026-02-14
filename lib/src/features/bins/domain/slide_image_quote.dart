import 'package:freezed_annotation/freezed_annotation.dart';
part 'slide_image_quote.g.dart';
part 'slide_image_quote.freezed.dart';

@freezed
abstract class SlideImageQuote with _$SlideImageQuote {
  const factory SlideImageQuote({
    required String backgroundImage,
    required String quote,
    required String author,
  }) = _SlideImageQuote;

  factory SlideImageQuote.fromJson(Map<String, dynamic> json) =>
      _$SlideImageQuoteFromJson(json);
}