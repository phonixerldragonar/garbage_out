// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'slide_image_quote.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SlideImageQuote {

 String get backgroundImage; String get quote; String get author;
/// Create a copy of SlideImageQuote
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SlideImageQuoteCopyWith<SlideImageQuote> get copyWith => _$SlideImageQuoteCopyWithImpl<SlideImageQuote>(this as SlideImageQuote, _$identity);

  /// Serializes this SlideImageQuote to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SlideImageQuote&&(identical(other.backgroundImage, backgroundImage) || other.backgroundImage == backgroundImage)&&(identical(other.quote, quote) || other.quote == quote)&&(identical(other.author, author) || other.author == author));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,backgroundImage,quote,author);

@override
String toString() {
  return 'SlideImageQuote(backgroundImage: $backgroundImage, quote: $quote, author: $author)';
}


}

/// @nodoc
abstract mixin class $SlideImageQuoteCopyWith<$Res>  {
  factory $SlideImageQuoteCopyWith(SlideImageQuote value, $Res Function(SlideImageQuote) _then) = _$SlideImageQuoteCopyWithImpl;
@useResult
$Res call({
 String backgroundImage, String quote, String author
});




}
/// @nodoc
class _$SlideImageQuoteCopyWithImpl<$Res>
    implements $SlideImageQuoteCopyWith<$Res> {
  _$SlideImageQuoteCopyWithImpl(this._self, this._then);

  final SlideImageQuote _self;
  final $Res Function(SlideImageQuote) _then;

/// Create a copy of SlideImageQuote
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? backgroundImage = null,Object? quote = null,Object? author = null,}) {
  return _then(_self.copyWith(
backgroundImage: null == backgroundImage ? _self.backgroundImage : backgroundImage // ignore: cast_nullable_to_non_nullable
as String,quote: null == quote ? _self.quote : quote // ignore: cast_nullable_to_non_nullable
as String,author: null == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SlideImageQuote].
extension SlideImageQuotePatterns on SlideImageQuote {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SlideImageQuote value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SlideImageQuote() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SlideImageQuote value)  $default,){
final _that = this;
switch (_that) {
case _SlideImageQuote():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SlideImageQuote value)?  $default,){
final _that = this;
switch (_that) {
case _SlideImageQuote() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String backgroundImage,  String quote,  String author)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SlideImageQuote() when $default != null:
return $default(_that.backgroundImage,_that.quote,_that.author);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String backgroundImage,  String quote,  String author)  $default,) {final _that = this;
switch (_that) {
case _SlideImageQuote():
return $default(_that.backgroundImage,_that.quote,_that.author);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String backgroundImage,  String quote,  String author)?  $default,) {final _that = this;
switch (_that) {
case _SlideImageQuote() when $default != null:
return $default(_that.backgroundImage,_that.quote,_that.author);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SlideImageQuote implements SlideImageQuote {
  const _SlideImageQuote({required this.backgroundImage, required this.quote, required this.author});
  factory _SlideImageQuote.fromJson(Map<String, dynamic> json) => _$SlideImageQuoteFromJson(json);

@override final  String backgroundImage;
@override final  String quote;
@override final  String author;

/// Create a copy of SlideImageQuote
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SlideImageQuoteCopyWith<_SlideImageQuote> get copyWith => __$SlideImageQuoteCopyWithImpl<_SlideImageQuote>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SlideImageQuoteToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SlideImageQuote&&(identical(other.backgroundImage, backgroundImage) || other.backgroundImage == backgroundImage)&&(identical(other.quote, quote) || other.quote == quote)&&(identical(other.author, author) || other.author == author));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,backgroundImage,quote,author);

@override
String toString() {
  return 'SlideImageQuote(backgroundImage: $backgroundImage, quote: $quote, author: $author)';
}


}

/// @nodoc
abstract mixin class _$SlideImageQuoteCopyWith<$Res> implements $SlideImageQuoteCopyWith<$Res> {
  factory _$SlideImageQuoteCopyWith(_SlideImageQuote value, $Res Function(_SlideImageQuote) _then) = __$SlideImageQuoteCopyWithImpl;
@override @useResult
$Res call({
 String backgroundImage, String quote, String author
});




}
/// @nodoc
class __$SlideImageQuoteCopyWithImpl<$Res>
    implements _$SlideImageQuoteCopyWith<$Res> {
  __$SlideImageQuoteCopyWithImpl(this._self, this._then);

  final _SlideImageQuote _self;
  final $Res Function(_SlideImageQuote) _then;

/// Create a copy of SlideImageQuote
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? backgroundImage = null,Object? quote = null,Object? author = null,}) {
  return _then(_SlideImageQuote(
backgroundImage: null == backgroundImage ? _self.backgroundImage : backgroundImage // ignore: cast_nullable_to_non_nullable
as String,quote: null == quote ? _self.quote : quote // ignore: cast_nullable_to_non_nullable
as String,author: null == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
