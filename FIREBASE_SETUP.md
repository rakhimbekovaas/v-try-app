# Настройка Firebase для My App

## ✅ Выполненные действия

### 1. Конфигурация зависимостей (pubspec.yaml)
- ✅ Очищена дублирующаяся конфигурация
- ✅ Добавлены необходимые Firebase пакеты:
  - firebase_core: ^3.1.1
  - firebase_auth: ^5.1.1
  - cloud_firestore: ^5.0.1
  - firebase_database: ^11.0.1

### 2. Инициализация Firebase (main.dart)
- ✅ Firebase инициализирован с параметрами проекта very-d6a11
- ✅ Используются правильные credentials для всех платформ

### 3. Конфигурация платформ

#### Android
- ✅ google-services.json установлен в `android/app/`
- ✅ Package name: com.example.my_app

#### iOS
- ✅ GoogleService-Info.plist создан в `ios/Runner/`
- ✅ Требует добавления в Xcode проект вручную

### 4. Firestore Security Rules
- ✅ firestore.rules создан с правилами безопасности:
  - Пользователи могут читать/писать только свои данные
  - Подколлекция favorites защищена
  - Products доступны для чтения
  - Orders защищены правилами владения

## 🔧 Необходимые ручные действия

### Для iOS
1. Откройте проект в Xcode:
   ```bash
   open ios/Runner.xcworkspace
   ```

2. Добавьте GoogleService-Info.plist в проект:
   - Найдите файл `ios/Runner/GoogleService-Info.plist` в Finder
   - Перетащите его в Xcode (в Runner группу)
   - Убедитесь что "Copy if needed" отмечен
   - Выберите target "Runner"

3. В Build Settings проверьте:
   - Bundle Identifier совпадает с вашим app id

### Для Android
1. Синхронизируйте Gradle:
   ```bash
   cd android
   ./gradlew sync
   ```

### Развертывание Firestore Rules
1. Установите Firebase CLI:
   ```bash
   npm install -g firebase-tools
   ```

2. Авторизуйтесь:
   ```bash
   firebase login
   ```

3. Выберите проект:
   ```bash
   firebase use very-d6a11
   ```

4. Разверните rules:
   ```bash
   firebase deploy --only firestore:rules
   ```

## 📱 Структура базы данных

### Коллекция: users
```
/users/{userId}
├── name: string
├── email: string
├── favorites/ (подколлекция)
│   └── {productId}
└── orders/ (опционально)
```

### Коллекция: products
```
/products/{productId}
├── name: string
├── price: number
├── image: string
└── category: string
```

### Коллекция: orders
```
/orders/{orderId}
├── userId: string
├── products: array
├── totalPrice: number
└── createdAt: timestamp
```

## 🔐 Правила безопасности

- 🔒 Пользователи видят только свои данные
- 🔒 Фаворитов защищены от других пользователей
- 📖 Товары доступны для всех (только чтение)
- 🔒 Заказы доступны только владельцу

## ✅ Проверка

После развертывания проверьте:

```dart
// Тест чтения данных пользователя
final user = FirebaseAuth.instance.currentUser;
if (user != null) {
  final userData = await FirebaseFirestore.instance
      .collection('users')
      .doc(user.uid)
      .get();
  print(userData.data());
}

// Тест чтения товаров
final products = await FirebaseFirestore.instance
    .collection('products')
    .get();
print('${products.docs.length} товаров');
```

## 📚 Полезные ссылки

- [Firebase Console](https://console.firebase.google.com/)
- [FlutterFire Documentation](https://firebase.flutter.dev/)
- [Firestore Rules Documentation](https://firebase.google.com/docs/firestore/security/start)
