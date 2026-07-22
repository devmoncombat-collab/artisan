import 'package:artisanconnect/features/artisans/data/models/artisan_model.dart';
import 'package:artisanconnect/pages/homescreen.dart';
import 'package:flutter/material.dart';

class ArtisanListPage extends StatelessWidget {
  final String? category;

  const ArtisanListPage({super.key, this.category});

  @override
  Widget build(BuildContext context) {
    final allArtisans = [
      ArtisanModel(
        id: '1',
        name: 'Franck',
        job: 'Plomberie',
        location: 'Port-au-Prince',
        rating: 4.8,
        reviews: 120,
        distance: 2.5,
        imageUrl:
            'https://airagent.fr/wp-content/uploads/2025/05/agent-vocal-ia-plombier-callbot-chatbot-vocal-ia.webp',
      ),
      ArtisanModel(
        id: '2',
        name: 'Mireille',
        job: 'Plomberie',
        location: 'Port-au-Prince',
        rating: 4.6,
        reviews: 88,
        distance: 1.8,
        imageUrl:
            'https://images.unsplash.com/photo-1581578731548-c64695cc6952?q=80&w=1200&auto=format&fit=crop',
      ),
      ArtisanModel(
        id: '3',
        name: 'Patrick',
        job: 'Électricité',
        location: 'Delmas',
        rating: 4.9,
        reviews: 150,
        distance: 3.0,
        imageUrl:
            'https://images.unsplash.com/photo-1621905252507-b35492cc74b4?q=80&w=1200&auto=format&fit=crop',
      ),
      ArtisanModel(
        id: '4',
        name: 'Bruno',
        job: 'Électricité',
        location: 'Port-au-Prince',
        rating: 4.7,
        reviews: 97,
        distance: 2.2,
        imageUrl:
            'https://images.unsplash.com/photo-1607400201889-565b1ee75f8e?q=80&w=1200&auto=format&fit=crop',
      ),
      ArtisanModel(
        id: '5',
        name: 'Armand',
        job: 'Maçonnerie',
        location: 'Tabarre',
        rating: 4.5,
        reviews: 72,
        distance: 4.1,
        imageUrl:
            'https://images.unsplash.com/photo-1504307651254-35680f356dfd?q=80&w=1200&auto=format&fit=crop',
      ),
      ArtisanModel(
        id: '6',
        name: 'Christian',
        job: 'Maçonnerie',
        location: 'Port-au-Prince',
        rating: 4.4,
        reviews: 61,
        distance: 5.0,
        imageUrl:
            'https://images.unsplash.com/photo-1517048676732-d65bc937f952?q=80&w=1200&auto=format&fit=crop',
      ),
      ArtisanModel(
        id: '7',
        name: 'Junior',
        job: 'Menuiserie',
        location: 'Petion-Ville',
        rating: 4.8,
        reviews: 110,
        distance: 2.9,
        imageUrl:
            'https://images.unsplash.com/photo-1513467655676-561b7d489a88?q=80&w=1200&auto=format&fit=crop',
      ),
      ArtisanModel(
        id: '8',
        name: 'Blaise',
        job: 'Menuiserie',
        location: 'Port-au-Prince',
        rating: 4.6,
        reviews: 84,
        distance: 3.7,
        imageUrl:
            'https://images.unsplash.com/photo-1503387762-592deb58ef4e?q=80&w=1200&auto=format&fit=crop',
      ),
      ArtisanModel(
        id: '9',
        name: 'Rosine',
        job: 'Peinture',
        location: 'Kenscoff',
        rating: 4.7,
        reviews: 90,
        distance: 1.9,
        imageUrl:
            'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?q=80&w=1200&auto=format&fit=crop',
      ),
      ArtisanModel(
        id: '10',
        name: 'Didier',
        job: 'Peinture',
        location: 'Port-au-Prince',
        rating: 4.5,
        reviews: 63,
        distance: 3.3,
        imageUrl:
            'https://images.unsplash.com/photo-1505693416388-ac5ce068fe85?q=80&w=1200&auto=format&fit=crop',
      ),
      ArtisanModel(
        id: '11',
        name: 'Serge',
        job: 'Soudure',
        location: 'Delmas',
        rating: 4.6,
        reviews: 75,
        distance: 4.4,
        imageUrl:
            'https://images.unsplash.com/photo-1530124566582-a618bc2615dc?q=80&w=1200&auto=format&fit=crop',
      ),
      ArtisanModel(
        id: '12',
        name: 'Moïse',
        job: 'Soudure',
        location: 'Port-au-Prince',
        rating: 4.4,
        reviews: 54,
        distance: 5.1,
        imageUrl:
            'https://images.unsplash.com/photo-1517048676732-d65bc937f952?q=80&w=1200&auto=format&fit=crop',
      ),
      ArtisanModel(
        id: '13',
        name: 'Laura',
        job: 'Couture',
        location: 'Petion-Ville',
        rating: 4.7,
        reviews: 98,
        distance: 3.1,
        imageUrl:
            'https://img-4.linternaute.com/5PIVMMiT5YkdWG3QSu9BZXBMaIk=/1080x/smart/b9d19b5167254eb39755f6f410e58cfb/ccmcms-linternaute/90380975.jpg',
      ),
      ArtisanModel(
        id: '14',
        name: 'Yasmine',
        job: 'Couture',
        location: 'Port-au-Prince',
        rating: 4.8,
        reviews: 104,
        distance: 2.6,
        imageUrl:
            'https://images.unsplash.com/photo-1521572267360-ee0c2909d518?q=80&w=1200&auto=format&fit=crop',
      ),
    ];

    final filteredArtisans = category == null
        ? allArtisans
        : allArtisans
            .where(
              (artisan) =>
                  artisan.job.toLowerCase() == category!.toLowerCase(),
            )
            .toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: HomePage.primaryBlue,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          category ?? "Tous les artisans",
          style: const TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: filteredArtisans.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  'Aucun artisan trouvé pour la catégorie "${category ?? ""}"',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 16,
                    color: HomePage.lightText,
                  ),
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: filteredArtisans.length,
              itemBuilder: (context, index) {
                final artisan = filteredArtisans[index];
                return _ArtisanListCard(artisan: artisan);
              },
            ),
    );
  }
}

class _ArtisanListCard extends StatelessWidget {
  final ArtisanModel artisan;

  const _ArtisanListCard({required this.artisan});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: HomePage.borderColor),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.horizontal(
              left: Radius.circular(20),
            ),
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
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    artisan.name,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: HomePage.darkText,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    artisan.job,
                    style: const TextStyle(
                      fontSize: 14,
                      color: HomePage.lightText,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.orange, size: 18),
                      const SizedBox(width: 4),
                      Text(
                        '${artisan.rating} (${artisan.reviews} avis)',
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
                        size: 17,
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
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 38,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: HomePage.primaryBlue,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(horizontal: 18),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text("Voir profil"),
                    ),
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