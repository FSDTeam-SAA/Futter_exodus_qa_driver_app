import 'package:exodus_diver/core/network/api_client.dart';
import 'package:exodus_diver/core/network/api_result.dart';
import 'package:exodus_diver/core/utils/debug_logger.dart';
import 'package:exodus_diver/data/models/auth/login_response.dart';
import 'package:exodus_diver/data/models/auth/user_data_response.dart';
import 'package:exodus_diver/domain/repositories/auth_repository.dart';

import '../../core/constants/api/api_driver_constant.dart';

class AuthRepositoryImpl implements AuthRepository {
  final ApiClient _apiClient;

  AuthRepositoryImpl({required ApiClient apiClient}) : _apiClient = apiClient;

  @override
  Future<ApiResult<LoginResponse>> login(String email, String password) {
    dPrint("email : $email");
    return _apiClient.post<LoginResponse>(
      ApiDriverEndpoints.login,
      data: {"email": email, "password": password},
      fromJsonT: (json) => LoginResponse.fromJson(json),
    );
  }



  @override
  Future<ApiResult<void>> verifyOTP(String email, String otp) {
    return _apiClient.post(
      ApiDriverEndpoints.verifyOtp,
      data: {"email": email, "otp": otp},
      fromJsonT: (json) => {},
    );
  }

  @override
  Future<ApiResult<UserData>> getUserData() async {
    return _apiClient.get<UserData>(
      ApiDriverEndpoints.getUserData,
      fromJsonT: (json) => UserData.fromJson(json),
    );
  }

    @override
  Future<ApiResult<void>> forgatePassword(String email) {
    return _apiClient.post(
      ApiDriverEndpoints.forgetPassword,
      data: {"email": email},
      fromJsonT: (json) => {},
    );
  }


  @override
  Future<ApiResult<void>> resetPassword(
    String email,
    String otp,
    String newPassword,
  ) {
    return _apiClient.post(
      ApiDriverEndpoints.resetPassword,
      data: {"email": email, "otp": otp, "newPassword": newPassword},
      fromJsonT: (json) => {},
    );
  }

  @override
  Future<ApiResult<void>> changePassword(
    String email,
    String oldPassword,
    String newPassword,
  ) {
    return _apiClient.post(
      ApiDriverEndpoints.changePassword,
      data: {
        "email": email,
        "oldPassword": oldPassword,
        "newPassword": newPassword,
      },

      fromJsonT: (json) => {},
    );
  }
}
