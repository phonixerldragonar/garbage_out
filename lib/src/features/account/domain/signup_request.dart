import 'package:freezed_annotation/freezed_annotation.dart';

part 'signup_request.g.dart';
part 'signup_request.freezed.dart';

@freezed
abstract class SignupRequest with _$SignupRequest {
  const factory SignupRequest({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String phoneNumber,
    @Default('Admin') String role,
    required String assignedZone,
    required String vehicleNumber,
  }) = _SignupRequest;

  factory SignupRequest.fromJson(Map<String, dynamic> json) =>
      _$SignupRequestFromJson(json);
}
