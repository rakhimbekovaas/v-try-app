import 'package:firebase_auth/firebase_auth.dart';
import 'dart:developer' as dev;

/// Универсальный обработчик ошибок Firebase для Web и мобильных платформ
class ErrorHandler {
  /// Преобразует любую ошибку в человеческое сообщение
  static String getErrorMessage(dynamic error) {
    dev.log('ErrorHandler: получена ошибка типа: ${error.runtimeType}',
        name: 'error_handler');
    dev.log('ErrorHandler: ошибка toString: ${error.toString()}',
        name: 'error_handler');

    // Для Web и мобильных: обработка FirebaseAuthException
    if (error is FirebaseAuthException) {
      return _handleFirebaseAuthException(error);
    }

    // Для Web и мобильных: обработка FirebaseException напрямую
    if (error is FirebaseException) {
      return _handleFirebaseException(error);
    }

    // Для Web: обработка JavaScriptObject (веб-специфичные ошибки)
    String errorLog = error.toString().toLowerCase();

    // Пытаемся получить код ошибки из JavaScript объекта
    try {
      if (error.toString().contains('firebase')) {
        return _parseFirebaseErrorFromJavaScript(error);
      }
    } catch (e) {
      dev.log('Ошибка при парсинге JS объекта: $e', name: 'error_handler');
    }

    // Fallback: парсим текст ошибки
    return _parseErrorText(errorLog);
  }

  /// Парсит ошибки Firebase из JavaScript объекта (для веб)
  static String _parseFirebaseErrorFromJavaScript(dynamic error) {
    String errorStr = error.toString().toLowerCase();

    if (errorStr.contains('email-already-in-use')) {
      return "Этот email уже зарегистрирован";
    } else if (errorStr.contains('invalid-email')) {
      return "Некорректный формат email";
    } else if (errorStr.contains('operation-not-allowed')) {
      return "Включите Email в Firebase Authentication!";
    } else if (errorStr.contains('permission-denied')) {
      return "Доступ в базу запрещен. Проверьте Rules!";
    } else if (errorStr.contains('user-not-found')) {
      return "Пользователь не найден";
    } else if (errorStr.contains('wrong-password') ||
        errorStr.contains('invalid-credential')) {
      return "Неверный email или пароль";
    } else if (errorStr.contains('weak-password')) {
      return "Пароль должен быть минимум 6 символов";
    } else if (errorStr.contains('network')) {
      return "Проверьте подключение к интернету";
    } else if (errorStr.contains('too-many-requests')) {
      return "Слишком много попыток. Попробуйте позже";
    }

    return errorStr;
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
    } else if (code.contains("network") || code.contains("unavailable")) {
      return "Проверьте подключение к интернету";
    } else if (code.contains("too-many-requests")) {
      return "Слишком много попыток. Попробуйте позже";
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
    } else if (code == "too-many-requests") {
      return "Слишком много попыток. Попробуйте позже";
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
    } else if (errorLog.contains("network") ||
        errorLog.contains("unavailable")) {
      return "Проверьте подключение к интернету";
    } else if (errorLog.contains("too-many-requests")) {
      return "Слишком много попыток. Попробуйте позже";
    } else if (errorLog.contains("firebase")) {
      // Пытаемся вытащить код ошибки из строки Firebase
      final parts = errorLog.split(']');
      if (parts.length > 1) {
        return parts.last.trim();
      }
    }

    return "Произошла ошибка. Попробуйте еще раз";
  }
}
