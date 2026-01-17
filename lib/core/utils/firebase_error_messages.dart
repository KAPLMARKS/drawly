class FirebaseErrorMessages {
  static String get(String code) {
    switch (code) {
      // Ошибки аутентификации
      case 'user-not-found':
        return 'Пользователь не найден';
      case 'wrong-password':
        return 'Неверный пароль';
      case 'invalid-credential':
        return 'Неверный email или пароль';
      
      // Ошибки регистрации
      case 'email-already-in-use':
        return 'Пользователь уже существует';
      case 'invalid-email':
        return 'Неверный формат email';
      
      // Ограничения
      case 'too-many-requests':
        return 'Слишком много попыток. Попробуйте позже';
      
      // Неизвестная ошибка — показываем код для отладки
      default:
        return 'Произошла ошибка: $code';
    }
  }
}
