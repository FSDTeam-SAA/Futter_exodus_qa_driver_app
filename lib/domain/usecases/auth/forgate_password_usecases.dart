import '../../../core/network/api_result.dart';
import '../../repositories/auth_repository.dart';

class ForgotPasswordUseCase {
  final AuthRepository _repository;

  ForgotPasswordUseCase(this._repository);

  Future<ApiResult<void>> call(String email) {
    return _repository.forgatePassword(email);
  }
}
