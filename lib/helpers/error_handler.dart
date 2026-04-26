import 'package:firebase_auth/firebase_auth.dart';

/// Универсальный обработчик ошибок Firebase для Web и мобильных платформ
class ErrorHandler {
  /// Преобразует любую ошибку в человеческое сообщение
  static String getErrorMessage(dynamic error) {
    // Для Web и мобильных: обработка FirebaseException напрямую
    if (error is FirebaseException) {
      return _handleFirebaseException(error);
    }

    // Для Web: обработка FirebaseAuthException
    if (error is FirebaseAuthException) {
      return _handleFirebaseAuthException(error);
    }

    // Fallback: парсим текст ошибки (для JavaScriptObject на Web)
    String errorLog = error.toString().toLowerCase();
    return _parseErrorText(errorLog);
  }

  static String _handleFirebaseException(FirebaseException error) {
    String code = error.code.toLowerCase();

    if (code.contains("email-already-in-use")) {
      return "Этот email уже зарегистрирован";
    } else if (code.contains("invalid-email")) {
      return "Некорректный формат email";
    } else if (code.contains("operation-not-allowed")) {
      return "Включите Email в Firebase Authentication!";
    } else if (code.contains("permission-denied")) {
      return "Доступ в базу запрещен. Проверьте Rules!";
    } else if (code.contains("user-not-found")) {
      return "Пользователь не найден";
    } else if (code.contains("wrong-password") ||
        code.contains("invalid-credential")) {
      return "Неверный email или пароль";
    } else if (code.contains("weak-password")) {
      return "Пароль должен быть минимум 6 символов";
    } else if (code.contains("network")) {
      return "Проверьте подключение к интернету";
    }

    return "Ошибка: ${error.message ?? error.code}";
  }

  static String _handleFirebaseAuthException(FirebaseAuthException error) {
    String code = error.code.toLowerCase();

    if (code == "email-already-in-use") {
      return "Этот email уже зарегистрирован";
    } else if (code == "invalid-email") {
      return "Некорректный формат email";
    } else if (code == "operation-not-allowed") {
      return "Включите Email в Firebase Authentication!";
    } else if (code == "user-not-found") {
      return "Пользователь не найден";
    } else if (code == "wrong-password" || code == "invalid-credential") {
      return "Неверный email или пароль";
    } else if (code == "weak-password") {
      return "Пароль должен быть минимум 6 символов";
    }

    return "Ошибка: ${error.message ?? error.code}";
  }

  static String _parseErrorText(String errorLog) {
    if (errorLog.contains("email-already-in-use")) {
      return "Этот email уже зарегистрирован";
    } else if (errorLog.contains("invalid-email")) {
      return "Некорректный формат email";
    } else if (errorLog.contains("operation-not-allowed")) {
      return "Включите Email в Firebase Authentication!";
    } else if (errorLog.contains("permission-denied")) {
      return "Доступ в базу запрещен. Проверьте Rules!";
    } else if (errorLog.contains("user-not-found")) {
      return "Пользователь не найден";
    } else if (errorLog.contains("wrong-password") ||
        errorLog.contains("invalid-credential")) {
      return "Неверный email или пароль";
    } else if (errorLog.contains("weak-password")) {
      return "Пароль должен быть минимум 6 символов";
    } else if (errorLog.contains("network")) {
      return "Проверьте подключение к интернету";
    }

    return "Ошибка: ${errorLog.split(']').last.trim()}";
  }
}
