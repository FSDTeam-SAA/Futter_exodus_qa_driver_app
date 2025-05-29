import 'package:exodus_diver/core/network/api_result.dart';
import 'package:exodus_diver/domain/repositories/auth_repository.dart';

class ResetPasswordUseCase {
  final AuthRepository _repository;

  ResetPasswordUseCase(this._repository);

  Future<ApiResult<void>> call(String email, String otp, String newPassword) {
    return _repository.resetPassword(email, otp, newPassword);
  }
}
