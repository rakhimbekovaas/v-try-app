import 'package:flutter/material.dart';
import '../helpers/favorites_manager.dart';
import '../helpers/history_manager.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  int _selectedCategory = 0;
  final TextEditingController searchController = TextEditingController();

  // Строка для хранения текущего текста поиска
  String _searchQuery = "";

  final List<String> categories = [
    'Все',
    'Верх',
    'Низ',
    'Обувь',
    'Верхняя одежда'
  ];

  final List<Map<String, dynamic>> products = [
    {
      'id': '1',
      'name': 'Футболка Classic',
      'brand': 'Nike',
      'price': '2 990 ₸',
      'category': 'Верх',
      'image': 'assets/images/fut.png',
      'description':
          'Базовая модель из 100% органического хлопка высшего качества. Ткань отлично пропускает воздух, обеспечивая комфорт в течение всего дня. Классический крой подходит для любого типа фигуры. Устойчива к многократным стиркам и сохраняет форму.',
    },
    {
      'id': '2',
      'name': 'Худи Essentials',
      'brand': 'Adidas',
      'price': '5 990 ₸',
      'category': 'Верх',
      'image': 'assets/images/hudi.png',
      'description':
          'Теплое худи с плотным начесом внутри, созданное специально для прохладной погоды. Эластичные манжеты и нижний край обеспечивают идеальную посадку. Вместительный карман-кенгуру и регулируемый капюшон делают эту модель максимально практичной.',
    },
    {
      'id': '3',
      'name': 'Джинсы Slim Fit',
      'brand': "Levi's",
      'price': '6 990 ₸',
      'category': 'Низ',
      'image': 'assets/images/jeans.png',
      'description':
          'Классический силуэт Slim Fit из износостойкого денима. Добавление небольшого процента эластана позволяет джинсам идеально садиться по фигуре и не сковывать движения. Идеальный выбор как для офиса с нестрогим дресс-кодом, так и для прогулок.',
    },
    {
      'id': '4',
      'name': 'Кроссовки Air Max',
      'brand': 'Nike',
      'price': '12 990 ₸',
      'category': 'Обувь',
      'image': 'assets/images/levis.png',
      'description':
          'Легендарные кроссовки с уникальной технологией амортизации Air Max. Подошва эффективно гасит ударные нагрузки, защищая суставы. Верх выполнен из комбинации дышащей сетки и поддерживающих вставок. Стильный дизайн, который остается актуальным годами.',
    },
    {
      'id': '5',
      'name': 'Кожаная куртка',
      'brand': 'Zara',
      'price': '18 990 ₸',
      'category': 'Верхняя одежда',
      'image': 'assets/images/kurtka.png',
      'description':
          'Стильная куртка-косуха из эко-кожи премиум-класса. Материал на ощупь и по внешнему виду практически не отличим от натуральной кожи, но более экологичен. Качественная металлическая фурнитура и мягкая подкладка обеспечивают долговечность и комфорт.',
    },
  ];

  // ИСПРАВЛЕННЫЙ ФИЛЬТР (Категория + Поиск)
  List<Map<String, dynamic>> get filteredProducts {
    return products.where((p) {
      final matchesCategory = _selectedCategory == 0 ||
          p['category'] == categories[_selectedCategory];
      final matchesSearch =
          p['name'].toLowerCase().contains(_searchQuery.toLowerCase()) ||
              p['brand'].toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();
  }

  void _toggleFavorite(Map<String, dynamic> product) {
    setState(() {
      bool isFav =
          FavoritesManager.items.any((item) => item['id'] == product['id']);
      if (isFav) {
        FavoritesManager.remove(product['id']);
      } else {
        FavoritesManager.add(product);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfffaf5ff),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: ValueListenableBuilder(
                valueListenable: FavoritesManager.notifier,
                builder: (context, _, __) {
                  return GridView.builder(
                    padding: const EdgeInsets.all(20),
                    itemCount: filteredProducts.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.65,
                    ),
                    itemBuilder: (context, i) =>
                        _productCard(filteredProducts[i]),
                  );
                },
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
              offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        children: [
          const Row(
            children: [
              Text('Каталог',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 16),
          // РАБОЧИЙ ПОИСКОВИК
          TextField(
            controller: searchController,
            onChanged: (value) {
              setState(() {
                _searchQuery = value;
              });
            },
            decoration: InputDecoration(
              hintText: 'Поиск одежды...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _searchQuery.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear, size: 20),
                      onPressed: () {
                        searchController.clear();
                        setState(() {
                          _searchQuery = "";
                        });
                      },
                    )
                  : null,
              filled: true,
              fillColor: const Color(0xffF3F4F6),
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none),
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
                          horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        gradient: selected
                            ? const LinearGradient(
                                colors: [Color(0xffC084FC), Color(0xffA78BFA)])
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
                            fontSize: 13),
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
    bool isFav =
        FavoritesManager.items.any((item) => item['id'] == product['id']);
    return GestureDetector(
      onTap: () {
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (context) => _ProductDetailsSheet(product: product),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 8,
                offset: const Offset(0, 2))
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
                    borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(24)),
                    child: Image.asset(
                      product['image'],
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          const Center(
                              child:
                                  Icon(Icons.broken_image, color: Colors.grey)),
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: GestureDetector(
                      onTap: () => _toggleFavorite(product),
                      child: Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.8),
                            shape: BoxShape.circle),
                        child: Icon(
                            isFav ? Icons.favorite : Icons.favorite_border,
                            size: 16,
                            color: isFav ? Colors.red : Colors.grey),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(product['brand'],
                        style: const TextStyle(
                            color: Color(0xff8B5CF6), fontSize: 11),
                        maxLines: 1),
                    Text(product['name'],
                        style: const TextStyle(
                            fontSize: 13, fontWeight: FontWeight.w600),
                        maxLines: 1),
                    Text(product['price'],
                        style: const TextStyle(
                            fontSize: 13, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProductDetailsSheet extends StatelessWidget {
  final Map<String, dynamic> product;
  const _ProductDetailsSheet({required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30))),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Детали товара',
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close)),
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
                      product['image'],
                      width: double.infinity,
                      height: 350,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                          height: 350,
                          color: Colors.grey[200],
                          child: const Icon(Icons.broken_image)),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(product['brand'],
                      style: const TextStyle(
                          color: Color(0xff8B5CF6),
                          fontWeight: FontWeight.w600)),
                  Text(product['name'],
                      style: const TextStyle(
                          fontSize: 24, fontWeight: FontWeight.bold)),
                  Text(product['price'],
                      style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xff8B5CF6))),
                  const SizedBox(height: 20),
                  const Text('ОПИСАНИЕ',
                      style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey)),
                  const SizedBox(height: 8),
                  // ЗДЕСЬ ТЕПЕРЬ ПОДРОБНОЕ ОПИСАНИЕ
                  Text(product['description'],
                      style: TextStyle(
                          fontSize: 14, color: Colors.grey[800], height: 1.6)),
                  const SizedBox(height: 30),
                  ElevatedButton(
                    onPressed: () {
                      HistoryManager.addToHistory(product);
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                          content: Text('Добавлено в историю примерок')));
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xff8B5CF6),
                      minimumSize: const Size(double.infinity, 55),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15)),
                    ),
                    child: const Text('Виртуальная примерка',
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold)),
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
