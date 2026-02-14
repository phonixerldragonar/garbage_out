// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quick_access.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuickAccess {

 String get iconImage; String get iconDescription; String get iconRoute;
/// Create a copy of QuickAccess
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuickAccessCopyWith<QuickAccess> get copyWith => _$QuickAccessCopyWithImpl<QuickAccess>(this as QuickAccess, _$identity);

  /// Serializes this QuickAccess to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuickAccess&&(identical(other.iconImage, iconImage) || other.iconImage == iconImage)&&(identical(other.iconDescription, iconDescription) || other.iconDescription == iconDescription)&&(identical(other.iconRoute, iconRoute) || other.iconRoute == iconRoute));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,iconImage,iconDescription,iconRoute);

@override
String toString() {
  return 'QuickAccess(iconImage: $iconImage, iconDescription: $iconDescription, iconRoute: $iconRoute)';
}


}

/// @nodoc
abstract mixin class $QuickAccessCopyWith<$Res>  {
  factory $QuickAccessCopyWith(QuickAccess value, $Res Function(QuickAccess) _then) = _$QuickAccessCopyWithImpl;
@useResult
$Res call({
 String iconImage, String iconDescription, String iconRoute
});




}
/// @nodoc
class _$QuickAccessCopyWithImpl<$Res>
    implements $QuickAccessCopyWith<$Res> {
  _$QuickAccessCopyWithImpl(this._self, this._then);

  final QuickAccess _self;
  final $Res Function(QuickAccess) _then;

/// Create a copy of QuickAccess
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? iconImage = null,Object? iconDescription = null,Object? iconRoute = null,}) {
  return _then(_self.copyWith(
iconImage: null == iconImage ? _self.iconImage : iconImage // ignore: cast_nullable_to_non_nullable
as String,iconDescription: null == iconDescription ? _self.iconDescription : iconDescription // ignore: cast_nullable_to_non_nullable
as String,iconRoute: null == iconRoute ? _self.iconRoute : iconRoute // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [QuickAccess].
extension QuickAccessPatterns on QuickAccess {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuickAccess value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuickAccess() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuickAccess value)  $default,){
final _that = this;
switch (_that) {
case _QuickAccess():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuickAccess value)?  $default,){
final _that = this;
switch (_that) {
case _QuickAccess() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String iconImage,  String iconDescription,  String iconRoute)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuickAccess() when $default != null:
return $default(_that.iconImage,_that.iconDescription,_that.iconRoute);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String iconImage,  String iconDescription,  String iconRoute)  $default,) {final _that = this;
switch (_that) {
case _QuickAccess():
return $default(_that.iconImage,_that.iconDescription,_that.iconRoute);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String iconImage,  String iconDescription,  String iconRoute)?  $default,) {final _that = this;
switch (_that) {
case _QuickAccess() when $default != null:
return $default(_that.iconImage,_that.iconDescription,_that.iconRoute);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QuickAccess implements QuickAccess {
  const _QuickAccess({required this.iconImage, required this.iconDescription, required this.iconRoute});
  factory _QuickAccess.fromJson(Map<String, dynamic> json) => _$QuickAccessFromJson(json);

@override final  String iconImage;
@override final  String iconDescription;
@override final  String iconRoute;

/// Create a copy of QuickAccess
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuickAccessCopyWith<_QuickAccess> get copyWith => __$QuickAccessCopyWithImpl<_QuickAccess>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuickAccessToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuickAccess&&(identical(other.iconImage, iconImage) || other.iconImage == iconImage)&&(identical(other.iconDescription, iconDescription) || other.iconDescription == iconDescription)&&(identical(other.iconRoute, iconRoute) || other.iconRoute == iconRoute));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,iconImage,iconDescription,iconRoute);

@override
String toString() {
  return 'QuickAccess(iconImage: $iconImage, iconDescription: $iconDescription, iconRoute: $iconRoute)';
}


}

/// @nodoc
abstract mixin class _$QuickAccessCopyWith<$Res> implements $QuickAccessCopyWith<$Res> {
  factory _$QuickAccessCopyWith(_QuickAccess value, $Res Function(_QuickAccess) _then) = __$QuickAccessCopyWithImpl;
@override @useResult
$Res call({
 String iconImage, String iconDescription, String iconRoute
});




}
/// @nodoc
class __$QuickAccessCopyWithImpl<$Res>
    implements _$QuickAccessCopyWith<$Res> {
  __$QuickAccessCopyWithImpl(this._self, this._then);

  final _QuickAccess _self;
  final $Res Function(_QuickAccess) _then;

/// Create a copy of QuickAccess
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? iconImage = null,Object? iconDescription = null,Object? iconRoute = null,}) {
  return _then(_QuickAccess(
iconImage: null == iconImage ? _self.iconImage : iconImage // ignore: cast_nullable_to_non_nullable
as String,iconDescription: null == iconDescription ? _self.iconDescription : iconDescription // ignore: cast_nullable_to_non_nullable
as String,iconRoute: null == iconRoute ? _self.iconRoute : iconRoute // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
