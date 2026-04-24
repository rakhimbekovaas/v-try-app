# Финальная конфигурация Firebase - Краткая инструкция

## ✅ Что сделано

1. **pubspec.yaml** - Очищена конфигурация, добавлены Firebase пакеты ✅
2. **main.dart** - Firebase инициализирован с credentials проекта very-d6a11 ✅
3. **google-services.json** - Конфигурация Android ✅
4. **GoogleService-Info.plist** - Конфигурация iOS создана ✅
5. **firestore.rules** - Правила безопасности базы данных ✅
6. **firebase_helper.dart** - Вспомогательный класс для работы с Firestore ✅

## 🚀 Быстрый старт

### 1. Добавить GoogleService-Info.plist в Xcode (только для iOS)

```bash
# Откройте проект в Xcode
open ios/Runner.xcworkspace
```

В Xcode:
- Нажмите **Runner** в левой панели
- Правой кнопкой → **Add Files to "Runner"**
- Выберите `ios/Runner/GoogleService-Info.plist`
- Убедитесь что target **Runner** отмечен

### 2. Синхронизировать проект

```bash
flutter pub get
```

### 3. Развернуть Firestore Rules

```bash
# Установить Firebase CLI если ещё не установлен
npm install -g firebase-tools

# Авторизоваться
firebase login

# Выбрать проект
firebase use very-d6a11

# Развернуть rules
firebase deploy --only firestore:rules
```

## 📱 Использование в коде

### Добавить в избранное
```dart
import 'package:my_app/helpers/firebase_helper.dart';

// Добавить товар в избранное
await FirebaseHelper.addToFavorites('product_id');

// Получить список избранного
final favorites = FirebaseHelper.getFavoritesStream();

// Удалить из избранного
await FirebaseHelper.removeFromFavorites('product_id');
```

### Работа с профилем
```dart
// Получить данные профиля
final profile = await FirebaseHelper.getUserProfile();

// Обновить профиль
await FirebaseHelper.updateUserProfile(
  name: 'John Doe',
  email: 'john@example.com',
  phoneNumber: '+7 999 999-99-99',
);

// Stream профиля для real-time обновлений
final profileStream = FirebaseHelper.getUserProfileStream();
```

### Работа с товарами
```dart
// Получить все товары
final products = FirebaseHelper.getProductsStream();

// Получить товары определённой категории
final categoryProducts = FirebaseHelper.getProductsStream(
  category: 'shoes',
);

// Поиск товаров
final searchResults = await FirebaseHelper.searchProducts('Nike');

// Получить конкретный товар
final product = await FirebaseHelper.getProduct('product_id');
```

### Работа с заказами
```dart
// Создать заказ
final orderId = await FirebaseHelper.createOrder(
  products: [
    {'id': 'product1', 'quantity': 2, 'price': 5000},
  ],
  totalPrice: 10000,
);

// Получить заказы пользователя
final orders = FirebaseHelper.getUserOrdersStream();

// Получить конкретный заказ
final order = await FirebaseHelper.getOrder(orderId);
```

## 🔐 Структура базы данных

```
Firebase Project: very-d6a11

Collections:
├── users/
│   └── {userId}
│       ├── name: string
│       ├── email: string
│       ├── phoneNumber: string (опционально)
│       ├── address: string (опционально)
│       └── favorites/ (подколлекция)
│           └── {productId}: {addedAt: timestamp}
│
├── products/
│   └── {productId}
│       ├── name: string
│       ├── price: number
│       ├── image: string
│       ├── category: string
│       └── description: string
│
└── orders/
    └── {orderId}
        ├── userId: string
        ├── products: array
        ├── totalPrice: number
        ├── status: string (pending, completed, cancelled)
        ├── createdAt: timestamp
        └── updatedAt: timestamp
```

## 🔐 Правила доступа

- **Пользователи**: видят и редактируют только свои данные
- **Фаворитов**: защищены от других пользователей
- **Товары**: доступны для чтения всем
- **Заказы**: доступны только владельцу заказа

## 🧪 Локальное тестирование

### Использовать Firebase Emulator (опционально)

```bash
# Установить Firebase Emulator Suite
firebase init emulator

# Запустить эмулятор
firebase emulators:start

# В main.dart для тестирования:
await Firebase.initializeApp(
  options: const FirebaseOptions(...),
);

// Подключиться к локальному эмулятору (только для разработки!)
await FirebaseAuth.instance.useAuthEmulator('localhost', 9099);
await FirebaseFirestore.instance.useFirestoreEmulator('localhost', 8080);
```

## ❌ Типичные ошибки и решения

### Ошибка: "The caller does not have permission to access this resource"
- Проверьте правила доступа в `firestore.rules`
- Убедитесь что пользователь авторизован
- Перезагрузите правила: `firebase deploy --only firestore:rules`

### Ошибка: "The specified authentication credentials are invalid"
- Проверьте что firebase credentials в main.dart верны
- Убедитесь что GoogleService-Info.plist добавлен в Xcode (iOS)
- Перестройте проект: `flutter clean && flutter pub get`

### Ошибка: "Cannot read property 'uid' of null"
- Пользователь не авторизован
- Добавьте проверку: `if (FirebaseAuth.instance.currentUser == null) {...}`

## 📚 Дополнительные ресурсы

- [FIREBASE_SETUP.md](FIREBASE_SETUP.md) - Полная инструкция по настройке
- [FIREBASE_USAGE_EXAMPLES.md](FIREBASE_USAGE_EXAMPLES.md) - Примеры использования в экранах
- [Firestore Rules Reference](https://firebase.google.com/docs/firestore/security/rules-structure)
- [FlutterFire Documentation](https://firebase.flutter.dev/)
