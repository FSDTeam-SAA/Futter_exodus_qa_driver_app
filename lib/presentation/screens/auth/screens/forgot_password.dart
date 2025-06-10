import '../../../../core/constants/app/app_gap.dart';
import '../../../../core/constants/app/app_padding.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/text_style.dart';
import '../../../../core/utils/extensions/button_extensions.dart';
import '../../../../core/utils/extensions/input_decoration_extensions.dart';
import '../../../../core/utils/validator/validators.dart';
import '../constants/auth_constant.dart';
import '../controllers/password_reset_controller.dart';
import '../../../widgets/app_logo.dart';
import '../../../widgets/app_scaffold.dart';
import 'package:flutter/material.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _emailController = TextEditingController();

  final passwordController = sl<PasswordResetController>();

  void _submit() {
    if (_formKey.currentState!.validate()) {
      passwordController.forgotPassword(_emailController.text.trim());
      Navigator.pushNamed(
        context,
        AppRoutes.codeVerify,
        arguments: {"email": _emailController.text.trim(), "fromLogin": false},
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: AppBar(),
      body: LayoutBuilder(
        builder: (context, constraints) {
          // Calculate max width for the form (600px for large screens)
          final double maxFormWidth =
              constraints.maxWidth > 600 ? 600 : constraints.maxWidth;
          final bool isMobile = constraints.maxWidth < 600;

          return Center(
            child: GestureDetector(
              onTap: () => FocusScope.of(context).unfocus(),
              child: SingleChildScrollView(
                padding: isMobile ? AppPaddings.bottom80 : AppPaddings.bottom20,
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: maxFormWidth),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        AppLogo(height: 117, width: 160),
                        Gap.h32,
                        Text(
                          AuthConstants.title.forgotPassword,
                          style: AppText.h1,
                        ),
                        Gap.h8,
                        Text(
                          AuthConstants.subtitle.forgotPassword,
                          style: AppText.bodyRegular,
                        ),
                        Gap.h22,
                        // Name Field
                        TextFormField(
                          controller: _emailController,
                          // textInputAction: TextInputAction.next,
                          decoration: context.primaryInputDecoration.copyWith(
                            hintText: AuthConstants.hint.email,
                            labelText: 'Email',
                          ),
                          validator: Validators.email,
                          onFieldSubmitted: (_) => _submit(),
                        ),

                        Gap.h22,
                        context.primaryButton(
                          onPressed: _submit,
                          text: "Send SMS",
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
