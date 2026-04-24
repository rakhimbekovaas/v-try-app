// Примеры использования Firebase в экранах
// Добавьте эти примеры в соответствующие экраны

// ========== Пример для FavoriteScreen ==========
/*
import 'package:my_app/helpers/firebase_helper.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Избранное')),
      body: StreamBuilder(
        stream: FirebaseHelper.getFavoritesStream(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Ошибка: ${snapshot.error}'));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final favorites = snapshot.data?.docs ?? [];

          if (favorites.isEmpty) {
            return const Center(
              child: Text('Нет избранных товаров'),
            );
          }

          return ListView.builder(
            itemCount: favorites.length,
            itemBuilder: (context, index) {
              final favorite = favorites[index];
              final productId = favorite['productId'];

              return FutureBuilder(
                future: FirebaseHelper.getProduct(productId),
                builder: (context, productSnapshot) {
                  if (!productSnapshot.hasData) {
                    return const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: CircularProgressIndicator(),
                    );
                  }

                  final product = productSnapshot.data?.data() as Map;

                  return ListTile(
                    title: Text(product['name'] ?? 'No name'),
                    subtitle: Text('${product['price']} ₽'),
                    trailing: IconButton(
                      icon: const Icon(Icons.favorite, color: Colors.red),
                      onPressed: () async {
                        await FirebaseHelper.removeFromFavorites(productId);
                      },
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
*/

// ========== Пример для ProfileScreen ==========
/*
import 'package:my_app/helpers/firebase_helper.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late TextEditingController _nameController;
  late TextEditingController _emailController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _emailController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseHelper.getCurrentUser();

    return Scaffold(
      appBar: AppBar(title: const Text('Профиль')),
      body: user == null
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Пожалуйста, войдите в аккаунт'),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () => Navigator.pushNamed(context, '/login'),
                    child: const Text('Войти'),
                  ),
                ],
              ),
            )
          : StreamBuilder(
              stream: FirebaseHelper.getUserProfileStream(),
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Center(child: Text('Ошибка: ${snapshot.error}'));
                }

                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                final profileData = snapshot.data?.data() as Map?;

                if (profileData != null) {
                  _nameController.text = profileData['name'] ?? '';
                  _emailController.text = profileData['email'] ?? '';
                }

                return Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      TextField(
                        controller: _nameController,
                        decoration: const InputDecoration(
                          labelText: 'Имя',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextField(
                        controller: _emailController,
                        decoration: const InputDecoration(
                          labelText: 'Email',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () async {
                          await FirebaseHelper.updateUserProfile(
                            name: _nameController.text,
                            email: _emailController.text,
                          );
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Профиль обновлён'),
                            ),
                          );
                        },
                        child: const Text('Сохранить'),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
*/

// ========== Пример для добавления в избранное ==========
/*
// В любом месте где нужно добавить товар в избранное:

bool isFavorited = false;

// Получить статус
isFavorited = await FirebaseHelper.isFavorited(productId);

// Добавить в избранное
await FirebaseHelper.addToFavorites(productId);

// Удалить из избранного
await FirebaseHelper.removeFromFavorites(productId);
*/

// ========== Пример для поиска товаров ==========
/*
// В CatalogScreen:

final searchResults = await FirebaseHelper.searchProducts('Nike');

// Или получить все товары
Stream<QuerySnapshot> products = FirebaseHelper.getProductsStream(
  category: 'shoes',
  limit: 50,
);
*/

// ========== Пример для заказов ==========
/*
// Создать заказ
final orderId = await FirebaseHelper.createOrder(
  products: [
    {'id': 'product1', 'quantity': 2, 'price': 5000},
    {'id': 'product2', 'quantity': 1, 'price': 3000},
  ],
  totalPrice: 13000,
);

// Получить заказы пользователя
Stream<QuerySnapshot> orders = FirebaseHelper.getUserOrdersStream();

// Получить детали конкретного заказа
final order = await FirebaseHelper.getOrder(orderId);
*/
