import 'package:exodus_diver/core/controller/base_controller.dart';
import 'package:exodus_diver/core/utils/debug_logger.dart';
import 'package:exodus_diver/domain/usecases/auth/change_password_usecases.dart';
import 'package:exodus_diver/domain/usecases/auth/reset_password_usecases.dart';

import '../../../../domain/usecases/auth/forgate_password_usecases.dart';

class PasswordResetController extends BaseController {
  // Use cases
  final ForgotPasswordUseCase forgotPasswordUseCase;
  final ResetPasswordUseCase resetPasswordUseCase;
  final ChangePasswordUseCase changePasswordUseCase;

  PasswordResetController({
    required this.forgotPasswordUseCase,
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

  // Forgot Password - Request password reset
  Future<void> forgotPassword(String email) async {
    setLoading(true);
    notifyListeners();

    try {
      final result = await forgotPasswordUseCase.call(email);
      dPrint("Forgot Password Result: $result");

      // You might want to handle the result here
      // For example, check if it was successful and store any necessary data
    } catch (e) {
      dPrint("Error in forgotPassword: $e");
      // Handle error appropriately
    } finally {
      setLoading(false);
    }
  }
}
