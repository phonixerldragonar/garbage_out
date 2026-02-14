import 'package:freezed_annotation/freezed_annotation.dart';
part 'quick_access.g.dart';
part 'quick_access.freezed.dart';

@freezed
  abstract class QuickAccess with _$QuickAccess {
  const factory QuickAccess({
    required String iconImage,
    required String iconDescription,
    required String iconRoute,
  }) = _QuickAccess;

  factory QuickAccess.fromJson(Map<String, dynamic> json) =>
      _$QuickAccessFromJson(json);
}