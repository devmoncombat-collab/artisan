import '../entities/artisan_entity.dart';

abstract class ArtisanRepository {
  Future<List<ArtisanEntity>> getAllArtisans({
    int page = 1,
    int limit = 10,
  });

  Future<List<ArtisanEntity>> searchArtisans({
    required String query,
    int page = 1,
    int limit = 10,
  });

  Future<List<ArtisanEntity>> filterArtisansByJob({
    required String job,
    int page = 1,
    int limit = 10,
  });

  Future<ArtisanEntity> getArtisanById(String id);
}
