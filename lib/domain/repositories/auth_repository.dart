import 'package:exodus_diver/core/network/api_result.dart';
import 'package:exodus_diver/data/models/auth/login_response.dart';
import 'package:exodus_diver/data/models/auth/user_data_response.dart';

// auth_repository.dart
abstract class AuthRepository {
  Future<ApiResult<LoginResponse>> login(String email, String password);
  Future<ApiResult<UserData>> getUserData();
  Future<ApiResult<void>> verifyOTP(String email, String otp);
  Future<ApiResult<void>> forgatePassword(String email);
  Future<ApiResult<void>> resetPassword(
    String email,
    String otp,
    String newPassword,
  );
  Future<ApiResult<void>> changePassword(
    String email,
    String oldPassword,
    String newPassword,
  );
}
