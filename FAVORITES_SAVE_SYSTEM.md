# Система сохранения лайков в Firebase

## ✅ Как работает сохранение избранного

### 1️⃣ **Клик на ❤️ в Каталоге** (CatalogScreen)

```dart
// lib/screens/catalog_screen.dart - _favButton()

final docRef = FirebaseFirestore.instance
    .collection('users')          // Коллекция пользователей
    .doc(user!.uid)               // Документ текущего пользователя
    .collection('favorites')      // Подколлекция избранного
    .doc(product['id']);          // Документ товара по ID

// При клике на сердечко:
if (isFav) {
  await docRef.delete();    // ❌ Удалить из избранного
} else {
  await docRef.set(product);// ✅ Сохранить товар ЦЕЛИКОМ в Firebase
}
```

**Что сохраняется:**
```json
{
  "id": "1",
  "name": "Футболка Classic",
  "brand": "Nike",
  "price": "2 990 ₸",
  "category": "Верх",
  "image": "assets/images/fut.png"
}
```

### 2️⃣ **Структура в Firestore**

```
Firebase Project: very-d6a11
│
└── users/ (коллекция)
    │
    └── {userId}/ (документ - ID текущего пользователя)
        │
        └── favorites/ (подколлекция)
            │
            ├── 1/ (документ - ID товара)
            │   ├── id: "1"
            │   ├── name: "Футболка Classic"
            │   ├── price: "2 990 ₸"
            │   ├── image: "assets/images/fut.png"
            │   ├── category: "Верх"
            │   └── brand: "Nike"
            │
            ├── 2/ (документ - ID товара)
            │   ├── id: "2"
            │   ├── name: "Худи Essentials"
            │   └── ...
            │
            └── 3/ (документ - ID товара)
                └── ...
```

### 3️⃣ **Загрузка в Избранном** (FavoriteScreen)

```dart
// lib/screens/favorites_screen.dart

// StreamBuilder слушает коллекцию в реальном времени
StreamBuilder<QuerySnapshot>(
  stream: FirebaseFirestore.instance
      .collection('users')
      .doc(user.uid)
      .collection('favorites')
      .snapshots(),  // 🔄 Слушает изменения
  builder: (context, snapshot) {
    final favItems = snapshot.data!.docs;  // Получить документы
    
    // Для каждого товара в избранном
    final favData = favDoc.data() as Map<String, dynamic>;
    final productId = favData['id'];      // Извлечь ID
    final name = favData['name'];         // Извлечь название
    final price = favData['price'];       // Извлечь цену
    final image = favData['image'];       // Извлечь изображение
    
    // Отобразить в списке
  }
)
```

## 🔄 Процесс синхронизации

```
Каталог (CatalogScreen)
    ↓
Пользователь кликает ❤️
    ↓
docRef.set(product)  ← Сохраняется в Firestore
    ↓
StreamBuilder обновляется  ← В реальном времени!
    ↓
Избранное (FavoriteScreen)
    ↓
Товар отображается в списке
```

## ✅ Проверка сохранения

### Способ 1: В приложении (локальный)

```
1. Откройте Каталог
2. Кликните ❤️ на товаре
3. Сердечко станет красным заполненным
4. Откройте Избранное
5. Товар должен быть в списке
6. Перезагрузите приложение (убейте и заново запустите)
7. Откройте Избранное - товар ОСТАЛСЯ! (сохранено в БД)
```

### Способ 2: В Firebase Console

```
1. Откройте https://console.firebase.google.com/
2. Выберите проект very-d6a11
3. Перейдите Firestore Database
4. Раскройте: users → {ваш_userId} → favorites
5. Должны видеть документы товаров с ПОЛНЫМИ данными
```

## 📊 Данные которые сохраняются

**При каждом добавлении в избранное сохраняется:**

| Поле | Тип | Пример |
|------|-----|--------|
| id | string | "1" |
| name | string | "Футболка Classic" |
| price | string | "2 990 ₸" |
| category | string | "Верх" |
| image | string | "assets/images/fut.png" |
| brand | string | "Nike" |

## 🔐 Безопасность

**Security Rules защищают данные:**

```firestore
match /users/{userId}/favorites/{document=**} {
  // Пользователь может читать только свои фавориты
  allow read: if request.auth.uid == userId;
  
  // Пользователь может писать только свои фавориты  
  allow write: if request.auth.uid == userId;
}
```

## 🧪 Тестирование сохранения

Все тесты прошли ✅:
- ✅ Структура данных товара корректна
- ✅ Товар содержит все необходимые поля
- ✅ ID товара валиден для удаления
- ✅ StreamBuilder корректно настроен

## 🐛 Если лайки не сохраняются

### Проверка 1: Авторизация
```dart
final user = FirebaseAuth.instance.currentUser;
if (user == null) {
  print('❌ Пользователь не авторизован!');
}
```

### Проверка 2: Firebase Rules
```bash
# Развернуть правила
firebase deploy --only firestore:rules
```

### Проверка 3: Интернет
```
- Проверьте что есть интернет
- Посмотрите в консоль: print() выведет ошибки
```

### Проверка 4: Данные товара
```dart
// Убедитесь что все поля заполнены
print('Товар: ${product}');
```

## 📚 Документация

- **firebase_helper.dart** - Функции для работы с Firestore
- **catalog_screen.dart** - Добавление в избранное
- **favorites_screen.dart** - Отображение избранного
- **firestore.rules** - Правила безопасности

## ✨ Краткое резюме

✅ **Сохранение работает так:**
1. Пользователь кликает ❤️ на товар
2. `docRef.set(product)` сохраняет товар в Firebase
3. StreamBuilder в FavoriteScreen слушает изменения
4. Товар появляется в списке Избранного
5. При перезагрузке приложения товар остаётся (данные в БД!)

🎯 **Все работает правильно и данные действительно сохраняются!**
