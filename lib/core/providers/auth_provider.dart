import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:drawly/core/utils/firebase_error_messages.dart';

// Provider для аутентификации пользователя.
// Вход пользователя через Firebase (email/password)
// Валидация
// Обработка ошибок Firebase Auth
class AuthProvider extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  static final _emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  User? _user;
  bool _isLoading = false;
  String? _error;
  Timer? _debounce;

  User? get user => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _user != null;

  bool get isFormValid {
    return validateEmail(emailController.text) == null &&
        validatePassword(passwordController.text) == null;
  }

  AuthProvider() {
    // Подписываемся на состояние авторизации
    _auth.authStateChanges().listen((user) {
      _user = user;
      notifyListeners();
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  void onFieldChanged() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      notifyListeners();
    });
  }

  void clearFields() {
    emailController.clear();
    passwordController.clear();
    _error = null;
    notifyListeners();
  }

  String? validateEmail(String? email) => switch (email?.trim()) {
    null || '' => 'Введите email',
    String e when !_emailRegex.hasMatch(e) => 'Неверный формат email',
    _ => null,
  };

  String? validatePassword(String? password) => switch (password) {
    null || '' => 'Введите пароль',
    String p when p.length < 8 => 'Минимум 8 символов',
    String p when p.length > 16 => 'Максимум 16 символов',
    _ => null,
  };

  // Функция входа
  Future<bool> signIn() async {
    final isValid = formKey.currentState?.validate() ?? false;
    if (!isValid) return false;

    _isLoading = true;
    _error = null;
    notifyListeners();

    final result = await _performSignIn();

    _isLoading = false;
    notifyListeners();

    return result;
  }

  // Выход пользователя
  Future<void> signOut() async {
    await _auth.signOut();
  }

  // Функция, выполняющая вход с обработкой ошибок (Firebase)
  Future<bool> _performSignIn() async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text,
      );
      return true;
    } catch (e) {
      _error = switch (e) {
        FirebaseAuthException(:final code) => FirebaseErrorMessages.get(code),
        _ => 'Ошибка при входе',
      };
      return false;
    }
  }
}
