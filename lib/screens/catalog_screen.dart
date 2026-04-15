import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  int _selectedCategory = 0;
  final TextEditingController searchController = TextEditingController();
  final user = FirebaseAuth.instance.currentUser;

  final List<String> categories = [
    'Все',
    'Верх',
    'Низ',
    'Обувь',
    'Верхняя одежда',
  ];

  final List<Map<String, dynamic>> products = [
    {
      'id': '1',
      'name': 'Футболка Classic',
      'brand': 'Nike',
      'price': '2 990 ₸',
      'category': 'Верх',
      'image': 'assets/images/fut.png',
      'description': 'Универсальная футболка из органического хлопка.',
      'sizes': ['XS', 'S', 'M', 'L', 'XL'],
    },
    {
      'id': '2',
      'name': 'Худи Essentials',
      'brand': 'Adidas',
      'price': '5 990 ₸',
      'category': 'Верх',
      'image': 'assets/images/hudi.png',
      'description': 'Теплое худи с начесом и карманом-кенгуру.',
      'sizes': ['S', 'M', 'L', 'XL'],
    },
    {
      'id': '3',
      'name': 'Джинсы Slim Fit',
      'brand': "Levi's",
      'price': '6 990 ₸',
      'category': 'Низ',
      'image': 'assets/images/jeans.png',
      'description': 'Классические джинсы зауженного кроя.',
      'sizes': ['30', '32', '34'],
    },
    {
      'id': '4',
      'name': 'Кроссовки Air Max',
      'brand': 'Nike',
      'price': '12 990 ₸',
      'category': 'Обувь',
      'image': 'assets/images/levis.png', // Проверь название ассета здесь
      'description': 'Легендарная амортизация Air.',
      'sizes': ['40', '41', '42', '43'],
    },
    {
      'id': '5',
      'name': 'Кожаная куртка',
      'brand': 'Zara',
      'price': '18 990 ₸',
      'category': 'Верхняя одежда',
      'image': 'assets/images/kurtka.png',
      'description': 'Стильная косуха из мягкой эко-кожи.',
      'sizes': ['S', 'M', 'L'],
    },
  ];

  List<Map<String, dynamic>> get filteredProducts {
    if (_selectedCategory == 0) return products;
    return products
        .where((p) => p['category'] == categories[_selectedCategory])
        .toList();
  }

  // ФУНКЦИЯ ЛАЙКА (ДОБАВЛЕНИЕ/УДАЛЕНИЕ)
  Future<void> _toggleFavorite(Map<String, dynamic> product) async {
    if (user == null) return;
    final favRef = FirebaseDatabase.instance.ref(
      "users/${user!.uid}/favorites/${product['id']}",
    );
    final snapshot = await favRef.get();

    if (snapshot.exists) {
      await favRef.remove();
    } else {
      await favRef.set({
        'id': product['id'],
        'name': product['name'],
        'brand': product['brand'],
        'price': product['price'],
        'image': product['image'],
      });
    }
  }

  void _showProductDetails(Map<String, dynamic> product) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _ProductDetailsSheet(product: product),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfffaf5ff),
      bottomNavigationBar: _bottomNavBar(),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(20),
                itemCount: filteredProducts.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.73,
                ),
                itemBuilder: (context, i) => _productCard(filteredProducts[i]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.9),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Каталог',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const Icon(Icons.tune, color: Color(0xff8B5CF6)),
            ],
          ),
          const SizedBox(height: 16),
          TextField(
            controller: searchController,
            decoration: InputDecoration(
              hintText: 'Поиск одежды...',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(categories.length, (index) {
                final selected = _selectedCategory == index;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedCategory = index),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        gradient: selected
                            ? const LinearGradient(
                                colors: [Color(0xffC084FC), Color(0xffA78BFA)],
                              )
                            : null,
                        color: selected ? null : Colors.white,
                        borderRadius: BorderRadius.circular(50),
                        border: selected
                            ? null
                            : Border.all(color: const Color(0xffe5e7eb)),
                      ),
                      child: Text(
                        categories[index],
                        style: TextStyle(
                          color: selected ? Colors.white : Colors.grey[800],
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _productCard(Map<String, dynamic> product) {
    return GestureDetector(
      onTap: () => _showProductDetails(product),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 1,
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(24),
                    ),
                    child: Image.asset(
                      product['image'],
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(top: 8, right: 8, child: _favButton(product)),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "${product['brand']}",
                    style: const TextStyle(
                      color: Color(0xff8B5CF6),
                      fontSize: 12,
                    ),
                  ),
                  Text(
                    "${product['name']}",
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                  ),
                  Text(
                    "${product['price']}",
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _favButton(Map<String, dynamic> product) {
    return StreamBuilder(
      stream: FirebaseDatabase.instance
          .ref("users/${user?.uid}/favorites/${product['id']}")
          .onValue,
      builder: (context, snapshot) {
        bool isFav = snapshot.hasData && snapshot.data!.snapshot.value != null;
        return GestureDetector(
          onTap: () => _toggleFavorite(product), // ТЕПЕРЬ НАЖАТИЕ РАБОТАЕТ
          child: Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.8),
              shape: BoxShape.circle,
            ),
            child: Icon(
              isFav ? Icons.favorite : Icons.favorite_border,
              size: 16,
              color: isFav ? Colors.red : Colors.grey,
            ),
          ),
        );
      },
    );
  }

  Widget _bottomNavBar() {
    return BottomNavigationBar(
      currentIndex: 1,
      selectedItemColor: const Color(0xff8B5CF6),
      unselectedItemColor: Colors.grey,
      onTap: (index) {
        if (index == 0) Navigator.pushReplacementNamed(context, '/home');
        if (index == 2) Navigator.pushReplacementNamed(context, '/profile');
      },
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          label: 'Домой',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.shopping_bag_outlined),
          label: 'Каталог',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          label: 'Профиль',
        ),
      ],
    );
  }
}

class _ProductDetailsSheet extends StatefulWidget {
  final Map<String, dynamic> product;
  const _ProductDetailsSheet({required this.product});
  @override
  State<_ProductDetailsSheet> createState() => _ProductDetailsSheetState();
}

class _ProductDetailsSheetState extends State<_ProductDetailsSheet> {
  String selectedSize = "M";
  @override
  Widget build(BuildContext context) {
    final p = widget.product;
    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Детали товара',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(
                      p['image'],
                      width: double.infinity,
                      height: 350,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    "${p['brand']}",
                    style: const TextStyle(
                      color: Color(0xff8B5CF6),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    "${p['name']}",
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "${p['price']}",
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff8B5CF6),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'ОПИСАНИЕ',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "${p['description']}",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[800],
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'РАЗМЕРЫ',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 10,
                    children: (p['sizes'] as List<String>).map((size) {
                      bool isSel = selectedSize == size;
                      return GestureDetector(
                        onTap: () => setState(() => selectedSize = size),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: isSel
                                ? const Color(0xff8B5CF6)
                                : Colors.grey[100],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            size,
                            style: TextStyle(
                              color: isSel ? Colors.white : Colors.black,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xff8B5CF6),
                      minimumSize: const Size(double.infinity, 55),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: const Text(
                      'Примерить',
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
