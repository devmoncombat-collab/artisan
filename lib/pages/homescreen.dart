import 'package:artisanconnect/pages/artisans_liste.dart';
import 'package:artisanconnect/pages/categories_page.dart';
import 'package:artisanconnect/pages/search_artisan_page.dart';
import 'package:flutter/material.dart';
import 'package:artisanconnect/features/artisans/data/models/artisan_model.dart';
import 'package:artisanconnect/features/artisans/data/models/category_model.dart';
import 'package:artisanconnect/features/artisans/data/models/inspirations_model.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  static const Color primaryBlue = Color(0xFF0B2D89);
  static const Color accentOrange = Color(0xFFFF9800);
  static const Color darkText = Color(0xFF111827);
  static const Color lightText = Color(0xFF6B7280);
  static const Color borderColor = Color(0xFFE7EAF0);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

 final List<Widget> _pages = [
    _HomeContent(),
    Center(child: Text("Messages")),
    Center(child: Text("Devis")),
    Center(child: Text("Favoris")),
    Center(child: Text("Profil")),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF2458FF),
        unselectedItemColor: HomePage.darkText,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Messages'),
          BottomNavigationBarItem(icon: Icon(Icons.description), label: 'Devis'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favoris'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}

/// =======================================================
/// HOME CONTENT
/// =======================================================

class _HomeContent extends StatelessWidget {
  const _HomeContent();

  @override
  Widget build(BuildContext context) {
    final categories = [
      const CategoryModel(
        title: 'Plomberie',
        icon: Icons.plumbing,
        iconColor: Color(0xFF2458FF),
        bgColor: Color(0xFFF3F6FF),
      ),
      const CategoryModel(
        title: 'Électricité',
        icon: Icons.bolt,
        iconColor: Color(0xFFFF9800),
        bgColor: Color(0xFFFFF7EB),
      ),
      const CategoryModel(
        title: 'Maçonnerie',
        icon: Icons.construction,
        iconColor: Color(0xFF16A34A),
        bgColor: Color(0xFFF0FDF4),
      ),
      const CategoryModel(
        title: 'Menuiserie',
        icon: Icons.handyman,
        iconColor: Color(0xFF8B5CF6),
        bgColor: Color(0xFFF5F3FF),
      ),
      const CategoryModel(
        title: 'Plus',
        icon: Icons.grid_view,
        iconColor: Colors.black,
        bgColor: Color(0xFFF3F4F6),
      ),
    ];

    final artisans = [
      ArtisanModel(
        id: '1',
        name: 'franck',
        job: 'plombier',
        location: 'Port-au-Prince',
        rating: 4.8,
        reviews: 120,
        distance: 2.5,
        imageUrl:
            'https://airagent.fr/wp-content/uploads/2025/05/agent-vocal-ia-plombier-callbot-chatbot-vocal-ia.webp',
      ),
      ArtisanModel(
        id: '2',
        name: 'laura',
        job: 'coiffeuse',
        location: 'Port-au-Prince',
        rating: 4.7,
        reviews: 98,
        distance: 3.1,
        imageUrl:
            'https://img-4.linternaute.com/5PIVMMiT5YkdWG3QSu9BZXBMaIk=/1080x/smart/b9d19b5167254eb39755f6f410e58cfb/ccmcms-linternaute/90380975.jpg',
      ),
      ArtisanModel(
        id: '3',
        name: 'Yasmin',
        job: 'sculpteure',
        location: 'Port-au-Prince',
        rating: 4.7,
        reviews: 98,
        distance: 3.1,
        imageUrl:
            'https://www.shutterstock.com/image-photo/concentrated-craftswoman-decorates-clay-tableware-260nw-2568587487.jpg',
      ),
    ];

    final inspirations = [
      const InspirationModel(
        title: 'Réparation\nfuite d’eau',
        category: 'Plomberie',
        icon: Icons.plumbing,
        iconColor: Color(0xFF2458FF),
        bgColor: Color(0xFFF3F6FF),
      ),
      const InspirationModel(
        title: 'Installation\nprise électrique',
        category: 'Électricité',
        icon: Icons.bolt,
        iconColor: Color(0xFFFF9800),
        bgColor: Color(0xFFFFF7EB),
      ),
    ];

    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          /// ================= HEADER =================
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
            decoration: const BoxDecoration(
              color: HomePage.primaryBlue,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(28),
                bottomRight: Radius.circular(28),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.location_on, color: Colors.amber, size: 28),
                    const SizedBox(width: 8),
                    const Text(
                      'Pointe-Noire, Congo',
                      style: TextStyle(color: Colors.white),
                    ),
                    const Spacer(),
                    const Icon(Icons.notifications_none, color: Colors.white),
                  ],
                ),
                const SizedBox(height: 20),
                const Text(
                  "Bonjour 👋",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Que recherchez-vous aujourd’hui ?",
                  style: TextStyle(color: Colors.white),
                ),
                const SizedBox(height: 20),

                /// SEARCH
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const SearchArtisanPage(),
                      ),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    height: 55,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Row(
                      children: [
                        Expanded(
                          child: Text("Rechercher un artisan..."),
                        ),
                        Icon(Icons.search),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          /// ================= BODY =================
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// CATEGORIES
                  const Text(
                    "Catégories",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),

                  SizedBox(
                    height: 100,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: categories.length,
                     separatorBuilder: (_, _) => const SizedBox(width: 12),
                      itemBuilder: (context, i) =>
                          _CategoryItem(category: categories[i]),
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// ARTISANS + VOIR TOUT
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Artisans populaires",
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const ArtisanListPage(),
                            ),
                          );
                        },
                        child: const Text("Voir tout"),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  SizedBox(
                    height: 285,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: artisans.length,
                      itemBuilder: (context, i) =>
                          _ArtisanCard(artisan: artisans[i]),
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    "Inspirations",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Row(
                    children: [
                      Expanded(
                        child: _InspirationCard(item: inspirations[0]),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _InspirationCard(item: inspirations[1]),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// =======================================================
/// WIDGETS
/// =======================================================

class _CategoryItem extends StatelessWidget {
  final CategoryModel category;
  const _CategoryItem({required this.category});

  @override
  Widget build(BuildContext context) {
    final isMore = category.title == "Plus";

    return GestureDetector(
      onTap: () {
        if (isMore) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const CategoriesPage(),
            ),
          );
        }
      },
      child: Column(
        children: [
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              color: category.bgColor,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(category.icon, color: category.iconColor),
          ),
          const SizedBox(height: 6),
          Text(category.title),
        ],
      ),
    );
  }
}

class _ArtisanCard extends StatelessWidget {
  final ArtisanModel artisan;
  const _ArtisanCard({required this.artisan});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: HomePage.borderColor),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
            child: Image.network(
  artisan.imageUrl,
  width: 120,
  height: 120,
  fit: BoxFit.cover,

  errorBuilder: (context, error, stackTrace) {
    return Container(
      width: 120,
      height: 120,
      color: Colors.grey[200],
      child: const Icon(Icons.broken_image, color: Colors.grey),
    );
  },

  loadingBuilder: (context, child, loadingProgress) {
    if (loadingProgress == null) return child;
    return const SizedBox(
      width: 120,
      height: 120,
      child: Center(child: CircularProgressIndicator()),
    );
  },
)
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  artisan.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: HomePage.darkText,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  artisan.job,
                  style: const TextStyle(
                    fontSize: 14,
                    color: HomePage.darkText,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.orange, size: 18),
                    const SizedBox(width: 4),
                    Text(
                      '${artisan.rating} (${artisan.reviews})',
                      style: const TextStyle(
                        fontSize: 14,
                        color: HomePage.darkText,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      size: 16,
                      color: HomePage.lightText,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${artisan.distance} km',
                      style: const TextStyle(
                        fontSize: 14,
                        color: HomePage.lightText,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InspirationCard extends StatelessWidget {
  final InspirationModel item;
  const _InspirationCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        border: Border.all(color: HomePage.borderColor),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(item.icon, color: item.iconColor),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              item.title,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(width: 8),
          const Icon(
            Icons.chevron_right,
            color: HomePage.darkText,
            size: 22,
          ),
        ],
      ),
    );
  }
}