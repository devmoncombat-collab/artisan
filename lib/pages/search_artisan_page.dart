import 'package:flutter/material.dart';
import 'package:artisanconnect/features/artisans/data/models/artisan_model.dart';

class SearchArtisanPage extends StatefulWidget {
  const SearchArtisanPage({super.key});

  @override
  State<SearchArtisanPage> createState() => _SearchArtisanPageState();
}

class _SearchArtisanPageState extends State<SearchArtisanPage> {
  final TextEditingController _searchController = TextEditingController();

  final List<ArtisanModel> _allArtisans = [
    ArtisanModel(
      id: '1',
      name: 'Koffi Amani',
      job: 'Plombier',
      location: 'Port-au-Prince',
      rating: 4.8,
      reviews: 120,
      distance: 2.5,
      imageUrl:
          'https://images.unsplash.com/photo-1621905252507-b35492cc74b4?q=80&w=1200',
    ),
    ArtisanModel(
      id: '2',
      name: 'Yao Kouamé',
      job: 'Électricien',
      location: 'Delmas',
      rating: 4.7,
      reviews: 98,
      distance: 3.1,
      imageUrl:
          'https://images.unsplash.com/photo-1581578731548-c64695cc6952?q=80&w=1200',
    ),
    ArtisanModel(
      id: '3',
      name: 'Moussa Bemba',
      job: 'Maçon',
      location: 'Tabarre',
      rating: 4.6,
      reviews: 74,
      distance: 1.8,
      imageUrl:
          'https://images.unsplash.com/photo-1504307651254-35680f356dfd?q=80&w=1200',
    ),
    ArtisanModel(
      id: '4',
      name: 'Armel Ndzi',
      job: 'Menuisier',
      location: 'Petion-Ville',
      rating: 4.9,
      reviews: 64,
      distance: 4.2,
      imageUrl:
          'https://images.unsplash.com/photo-1517048676732-d65bc937f952?q=80&w=1200',
    ),
    ArtisanModel(
      id: '5',
      name: 'Junior Matondo',
      job: 'Peintre',
      location: 'Port-au-Prince',
      rating: 4.5,
      reviews: 41,
      distance: 2.0,
      imageUrl:
          'https://images.unsplash.com/photo-1513467655676-561b7d489a88?q=80&w=1200',
    ),
  ];

  List<ArtisanModel> _filteredArtisans = [];

  @override
  void initState() {
    super.initState();
    _filteredArtisans = _allArtisans;
    _searchController.addListener(_filterArtisans);
  }

  void _filterArtisans() {
    final query = _searchController.text.trim().toLowerCase();

    setState(() {
      if (query.isEmpty) {
        _filteredArtisans = _allArtisans;
      } else {
        _filteredArtisans = _allArtisans.where((artisan) {
          return artisan.name.toLowerCase().contains(query) ||
              artisan.job.toLowerCase().contains(query);
        }).toList();
      }
    });
  }

  @override
  void dispose() {
    _searchController.removeListener(_filterArtisans);
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SafeArea(
        child: Column(
          children: [
            /// HEADER
            Container(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
              decoration: const BoxDecoration(
                color: Color(0xFF1E3A5F),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(28),
                  bottomRight: Radius.circular(28),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// top row
                  Row(
                    children: [
                      InkWell(
                        onTap: () => Navigator.pop(context),
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.arrow_back_ios_new,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          'Rechercher un artisan',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  /// search field
                  Container(
                    height: 56,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: 'Nom, métier... ex: plombier',
                        prefixIcon: const Icon(Icons.search),
                        suffixIcon: _searchController.text.isNotEmpty
                            ? IconButton(
                                onPressed: () {
                                  _searchController.clear();
                                  _filterArtisans();
                                },
                                icon: const Icon(Icons.close),
                              )
                            : null,
                        border: InputBorder.none,
                        contentPadding:
                            const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            /// RESULT COUNT
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 10),
              child: Row(
                children: [
                  Text(
                    '${_filteredArtisans.length} artisan(s) trouvé(s)',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF333333),
                    ),
                  ),
                ],
              ),
            ),

            /// LIST
            Expanded(
              child: _filteredArtisans.isEmpty
                  ? const _EmptySearchState()
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                      itemCount: _filteredArtisans.length,
                      separatorBuilder: (context, index) =>const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final artisan = _filteredArtisans[index];
                        return _SearchArtisanCard(artisan: artisan);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SearchArtisanCard extends StatelessWidget {
  final ArtisanModel artisan;
  const _SearchArtisanCard({required this.artisan});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Color(0xFFCCCCCC)),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black,
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          /// IMAGE
          ClipRRect(
            borderRadius: const BorderRadius.horizontal(
              left: Radius.circular(18),
            ),
            child: Image.network(
              artisan.imageUrl,
              width: 110,
              height: 120,
              fit: BoxFit.cover,
            ),
          ),

          /// INFOS
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(14),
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
                      color: Color(0xFF333333),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    artisan.job,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF666666),
                    ),
                  ),
                  const SizedBox(height: 10),

                  Row(
                    children: [
                      const Icon(
                        Icons.star,
                        size: 18,
                        color: Colors.orange,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${artisan.rating} (${artisan.reviews})',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF333333),
                          fontWeight: FontWeight.w500,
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
                        color: Color(0xFF666666),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${artisan.distance} km',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF666666),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          const Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(
              Icons.chevron_right,
              color: Color(0xFF666666),
              size: 24,
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptySearchState extends StatelessWidget {
  const _EmptySearchState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 88,
              height: 88,
              decoration: BoxDecoration(
                color: const Color(0xFFF3F6FF),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Icon(
                Icons.search_off_rounded,
                size: 42,
                color: Color(0xFF1E3A5F),
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'Aucun artisan trouvé',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF333333),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Essaie avec un autre nom ou un autre métier comme plombier, électricien ou menuisier.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF666666),
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}