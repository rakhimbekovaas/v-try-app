# my_app - Система избранного с Firebase

## ✅ Полная конфигурация готова!

Это приложение на Flutter с полной интеграцией **Firebase** для сохранения избранных товаров.

## 🎯 Главные возможности

✅ **Каталог товаров** - просмотр и фильтрация товаров  
✅ **Система избранного** - добавление/удаление товаров в реальном времени  
✅ **Firebase Firestore** - облачное хранилище данных  
✅ **Синхронизация в реальном времени** - изменения видны моментально  
✅ **Security Rules** - защита данных пользователей  
✅ **Красивый UI** - современный дизайн с Material Design  

## 🚀 Быстрый старт

### 1. Запустить приложение

```bash
cd /Users/zeuy/development/my_app

# Получить зависимости
flutter pub get

# Запустить на эмуляторе
flutter run
```

### 2. Проверить что всё работает

1. **Авторизуйтесь** в приложении
2. **Перейдите в Каталог** (вкладка внизу)
3. **Кликните ❤️** на любом товаре - товар добавится в избранное
4. **Перейдите в Избранное** - увидите добавленный товар
5. **Откройте Firebase Console** - проверьте данные в базе

## 📱 Структура приложения

### Экраны

| Экран | Функция |
|-------|---------|
| **Приветствие** | Начальный экран |
| **Вход / Регистрация** | Аутентификация |
| **Каталог** | Просмотр товаров с фильтрацией |
| **Избранное** | Список сохранённых товаров |
| **Профиль** | Данные пользователя |

### Товары

4 товара уже добавлены при первом запуске:
- Футболка Classic (Nike) - 2 990 ₸
- Худи Essentials (Adidas) - 5 990 ₸  
- Джинсы Slim Fit (Levi's) - 6 990 ₸
- Кроссовки Air Max (Nike) - 12 990 ₸

## 🔥 Firebase интеграция

### Инициализирован проект: **very-d6a11**

**Коллекции в Firestore:**
- `users` - профили пользователей
- `users/{userId}/favorites` - избранные товары
- `products` - каталог товаров
- `orders` - заказы (готово к использованию)

**Функции:**
```dart
import 'package:my_app/helpers/firebase_helper.dart';

// Добавить в избранное
await FirebaseHelper.addToFavorites(
  'product_id',
  productData: productData
);

// Получить избранное (Stream)
FirebaseHelper.getFavoritesStream();

// Удалить из избранного
await FirebaseHelper.removeFromFavorites('product_id');

// Проверить есть ли в избранном
bool isFav = await FirebaseHelper.isFavorited('product_id');
```

## 🔐 Security Rules

Данные защищены следующими правилами:

```firestore
- Пользователи видят только свои данные
- Фаворитов закрыты от других пользователей
- Товары доступны для чтения всем
- Заказы доступны только владельцу
```

Правила находятся в файле `firestore.rules` и уже развёрнуты.

## 📁 Важные файлы

```
lib/
├── main.dart                    ← Firebase инициализирована здесь
├── helpers/firebase_helper.dart ← Все Firebase функции
└── screens/
    ├── catalog_screen.dart      ← Каталог с избранным
    ├── favorites_screen.dart    ← Избранные товары
    └── profile_screen.dart      ← Профиль пользователя

firebase.rules                  ← Security Rules для Firestore
pubspec.yaml                    ← Зависимости включая Firebase
```

## 🧪 Как проверить данные

### В приложении

1. Откройте **Каталог**
2. Кликните ❤️ на товаре
3. Перейдите в **Избранное**
4. Товар должен появиться в списке

### В Firebase Console

1. Откройте [https://console.firebase.google.com/](https://console.firebase.google.com/)
2. Выберите проект **very-d6a11**
3. Перейдите в **Firestore Database**
4. Раскройте коллекцию `users`
5. Откройте документ с вашим userId
6. Посмотрите подколлекцию `favorites` - там будут ваши избранные товары

## ❌ Решение проблем

### "Permission denied" при открытии избранного
- Убедитесь что вы авторизованы в приложении
- Проверьте что Firestore Rules развёрнуты:
  ```bash
  firebase deploy --only firestore:rules
  ```

### Товары не загружаются
- Откройте Каталог и подождите несколько секунд
- Проверьте интернет соединение
- Обновите Firebase Console (F5)

### iOS: "GoogleService-Info.plist not found"
- Откройте `ios/Runner.xcworkspace` в Xcode
- Добавьте файл `GoogleService-Info.plist` в проект
- Убедитесь что файл добавлен в target "Runner"

## 📚 Ссылки на документацию

- [FlutterFire](https://firebase.flutter.dev/)
- [Cloud Firestore](https://firebase.google.com/docs/firestore)
- [Firebase Security Rules](https://firebase.google.com/docs/firestore/security/start)
- [Flutter Documentation](https://docs.flutter.dev/)

## ✨ Что дальше

Вы можете:
- Добавить больше товаров в Firestore
- Создать систему заказов (код уже готов)
- Добавить поиск товаров
- Создать систему отзывов
- Добавить изображения товаров
- Реализовать платежи

## 🎉 Готово!

Приложение полностью готово к работе. Все данные сохраняются в Firebase и синхронизируются в реальном времени.

**Приятного использования!** ❤️

