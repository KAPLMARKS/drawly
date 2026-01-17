import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:drawly/core/utils/firebase_error_messages.dart';

// Provider для регистрации пользователя.
// Регистрация нового пользователя через Firebase(email/password)
// Валидация
// Проверка паролей
// Обработка ошибок Firebase Auth
class RegistrationProvider extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  static final _emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool _isLoading = false;
  String? _error;
  Timer? _debounce;

  bool get isLoading => _isLoading;
  String? get error => _error;

  // Проверяет форму на валидность
  bool get isFormValid {
    return validateName(nameController.text) == null &&
        validateEmail(emailController.text) == null &&
        validatePassword(passwordController.text) == null &&
        validateConfirmPassword(confirmPasswordController.text) == null;
  }

  @override
  void dispose() {
    _debounce?.cancel();
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  // Функция, очищающая текущую ошибку
  void clearError() {
    _error = null;
    notifyListeners();
  }

  // Функция, вызывающаяся при изменении любого поля формы (с задержкой)
  void onFieldChanged() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      notifyListeners();
    });
  }

  /// Функция, очищает все поля формы и ошибки
  void clearFields() {
    nameController.clear();
    emailController.clear();
    passwordController.clear();
    confirmPasswordController.clear();
    _error = null;
    notifyListeners();
  }

  // Валидация имени
  String? validateName(String? name) => switch (name?.trim()) {
    null || '' => 'Введите имя',
    _ => null,
  };

  // Валидация email
  String? validateEmail(String? email) => switch (email?.trim()) {
    null || '' => 'Введите email',
    String e when !_emailRegex.hasMatch(e) => 'Неверный формат email',
    _ => null,
  };

  // Валидация пароля 8-16 символов
  String? validatePassword(String? password) => switch (password) {
    null || '' => 'Введите пароль',
    String p when p.length < 8 => 'Минимум 8 символов',
    String p when p.length > 16 => 'Максимум 16 символов',
    _ => null,
  };

  // Валидация подтверждения пароля
  String? validateConfirmPassword(String? confirmPassword) =>
      switch (confirmPassword) {
        null || '' => 'Подтвердите пароль',
        String c when c != passwordController.text => 'Пароли не совпадают',
        _ => null,
      };

  // Функция регистрации
  Future<bool> signUp() async {
    final isValid = formKey.currentState?.validate() ?? false;
    if (!isValid) return false;

    _isLoading = true;
    _error = null;
    notifyListeners();

    final result = await _performSignUp();

    _isLoading = false;
    notifyListeners();

    return result;
  }

  // Функция, выполняющая регистрацию с обработкой ошибок (Firebase)
  Future<bool> _performSignUp() async {
    try {
      // Создание пользователя
      final credential = await _auth.createUserWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text,
      );

      await credential.user?.updateDisplayName(nameController.text);
      return true;
    } catch (e) {
      _error = switch (e) {
        FirebaseAuthException(:final code) => FirebaseErrorMessages.get(code),
        _ => 'Ошибка при регистрации',
      };
      return false;
    }
  }
}
