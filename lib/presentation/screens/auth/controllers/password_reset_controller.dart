import 'package:exodus_diver/core/controller/base_controller.dart';
import 'package:exodus_diver/core/utils/debug_logger.dart';
import 'package:exodus_diver/domain/usecases/auth/change_password_usecases.dart';
import 'package:exodus_diver/domain/usecases/auth/reset_password_usecases.dart';

class PasswordResetController extends BaseController {
  // Use cases
  final ResetPasswordUseCase resetPasswordUseCase;
  final ChangePasswordUseCase changePasswordUseCase;

  PasswordResetController({
    required this.resetPasswordUseCase,
    required this.changePasswordUseCase,
  }) : super();

  // Change Password
  Future<void> changePassword(
    String email,
    String oldPassword,
    String newPassword,
  ) async {
    setLoading(true);
    notifyListeners();

    final result = await changePasswordUseCase.call(
      email,
      oldPassword,
      newPassword,
    );

    dPrint("Change Password Result: $result");
    setLoading(false);
  }
}
