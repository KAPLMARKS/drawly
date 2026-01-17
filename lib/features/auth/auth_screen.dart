import 'package:flutter/material.dart';
import 'package:drawly/core/providers/auth_provider.dart';
import 'package:drawly/core/widgets/app_button.dart';
import 'package:drawly/core/widgets/app_input.dart';
import 'package:drawly/core/widgets/background_layout.dart';
import 'package:drawly/core/widgets/neon_text.dart';
import 'package:drawly/features/main/main_screen.dart';
import 'package:drawly/features/registration/registration_screen.dart';
import 'package:provider/provider.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  void _signIn(BuildContext context) async {
    final authProvider = context.read<AuthProvider>();
    final success = await authProvider.signIn();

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

  void _goToRegistration(BuildContext context) {
    context.read<AuthProvider>().clearFields();
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 300),
        pageBuilder: (_, _, _) => const RegistrationScreen(),
        transitionsBuilder: (_, animation, _, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    );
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
                child: Consumer<AuthProvider>(
                  builder: (context, authProvider, _) {
                    return Form(
                      key: authProvider.formKey,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Spacer(),
                          NeonText(text: 'Вход'),
                          const SizedBox(height: 24),
                          AppInput(
                            label: 'e-mail',
                            hint: 'Введите электронную почту',
                            controller: authProvider.emailController,
                            validator: authProvider.validateEmail,
                            onChanged: (_) => authProvider.clearError(),
                          ),
                          const SizedBox(height: 24),
                          AppInput(
                            label: 'Пароль',
                            hint: 'Введите пароль',
                            obscureText: true,
                            controller: authProvider.passwordController,
                            validator: authProvider.validatePassword,
                            onChanged: (_) => authProvider.clearError(),
                          ),
                          if (authProvider.error != null) ...[
                            const SizedBox(height: 16),
                            Center(
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.red,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  authProvider.error!,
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
                            text: 'Войти',
                            type: ButtonType.gradient,
                            isLoading: authProvider.isLoading,
                            onPressed: () => _signIn(context),
                          ),
                          const SizedBox(height: 16),
                          AppButton(
                            text: 'Регистрация',
                            type: ButtonType.white,
                            disabled: authProvider.isLoading,
                            onPressed: () => _goToRegistration(context),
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
