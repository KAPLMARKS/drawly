import 'package:flutter/material.dart';
import 'package:drawly/core/providers/registration_provider.dart';
import 'package:drawly/core/widgets/app_button.dart';
import 'package:drawly/core/widgets/app_input.dart';
import 'package:drawly/core/widgets/background_layout.dart';
import 'package:drawly/core/widgets/neon_text.dart';
import 'package:drawly/features/main/main_screen.dart';
import 'package:provider/provider.dart';

class RegistrationScreen extends StatelessWidget {
  const RegistrationScreen({super.key});

  void _signUp(BuildContext context) async {
    final provider = context.read<RegistrationProvider>();
    final success = await provider.signUp();

    if (success && context.mounted) {
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 300),
          pageBuilder: (_, _, _) => const MainScreen(),
          transitionsBuilder: (_, animation, _, child) =>
              FadeTransition(opacity: animation, child: child),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BackgroundLayout(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: MediaQuery.of(context).size.height,
            ),
            child: IntrinsicHeight(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 32,
                ),
                child: Consumer<RegistrationProvider>(
                  builder: (context, provider, _) {
                    return Form(
                      key: provider.formKey,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Spacer(),
                          NeonText(text: 'Регистрация'),
                          const SizedBox(height: 24),
                          AppInput(
                            label: 'Имя',
                            hint: 'Введите ваше имя',
                            controller: provider.nameController,
                            validator: provider.validateName,
                            onChanged: (_) => provider.onFieldChanged(),
                          ),
                          const SizedBox(height: 24),
                          AppInput(
                            label: 'e-mail',
                            hint: 'Ваша электронная почта',
                            controller: provider.emailController,
                            validator: provider.validateEmail,
                            onChanged: (_) => provider.onFieldChanged(),
                          ),
                          const SizedBox(height: 12),
                          const Divider(
                            thickness: 0.5,
                            color: Color(0xFF404040),
                          ),
                          const SizedBox(height: 12),
                          AppInput(
                            label: 'Пароль',
                            hint: '8-16 символов',
                            obscureText: true,
                            controller: provider.passwordController,
                            validator: provider.validatePassword,
                            onChanged: (_) => provider.onFieldChanged(),
                          ),
                          const SizedBox(height: 12),
                          const Divider(
                            thickness: 0.5,
                            color: Color(0xFF404040),
                          ),
                          const SizedBox(height: 12),
                          AppInput(
                            label: 'Подтверждение пароля',
                            hint: '8-16 символов',
                            obscureText: true,
                            controller: provider.confirmPasswordController,
                            validator: provider.validateConfirmPassword,
                            onChanged: (_) => provider.onFieldChanged(),
                          ),
                          if (provider.error != null) ...[
                            const SizedBox(height: 16),
                            Center(
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.red,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  provider.error!,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ),
                          ],
                          const Spacer(),
                          AppButton(
                            disabled: !provider.isFormValid,
                            text: 'Зарегистрироваться',
                            type: ButtonType.gradient,
                            isLoading: provider.isLoading,
                            onPressed: () => _signUp(context),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
