import 'package:artisanconnect/features/artisans/data/models/artisan_model.dart';
import 'package:artisanconnect/features/artisans/domain/repositories/artisan_repositorie.dart';


class ArtisanRepositoryImpl implements ArtisanRepository {
  @override
  Future<List<ArtisanModel>> getAllArtisans({
    required int page,
    required int limit,
    String? query,
    String? job,
  }) async {
    // 🔥 simulation réseau
    await Future.delayed(const Duration(seconds: 1));

    // 👉 FAKE DATA (remplace par Firebase après)
    List<ArtisanModel> all = [
      ArtisanModel(
        id: '1',
        name: 'Koffi Amani',
        job: 'Plombier',
        location: 'Port-au-Prince',
        rating: 4.8,
        reviews: 120,
        distance: 2.5,
        imageUrl: 'https://images.unsplash.com/photo-1621905252507-b35492cc74b4',
      ),
      ArtisanModel(
        id: '2',
        name: 'Yao Kouamé',
        job: 'Électricien',
        location: 'Delmas',
        rating: 4.7,
        reviews: 98,
        distance: 3.1,
        imageUrl: 'https://images.unsplash.com/photo-1581578731548-c64695cc6952',
      ),
      ArtisanModel(
        id: '3',
        name: 'Assi Brou',
        job: 'Maçon',
        location: 'Tabarre',
        rating: 4.6,
        reviews: 76,
        distance: 3.7,
        imageUrl: 'https://images.unsplash.com/photo-1600880292203-757bb62b4baf',
      ),
    ];

    // 🔍 FILTRE PAR MÉTIER
    if (job != null && job.isNotEmpty) {
      all = all.where((a) => a.job == job).toList();
    }

    // 🔎 SEARCH
    if (query != null && query.isNotEmpty) {
      all = all
          .where((a) =>
              a.name.toLowerCase().contains(query.toLowerCase()) ||
              a.job.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }

    // 📄 PAGINATION SIMPLE
    final start = (page - 1) * limit;
    final end = start + limit;

    if (start >= all.length) return [];

    return all.sublist(
      start,
      end > all.length ? all.length : end,
    );
  }
}