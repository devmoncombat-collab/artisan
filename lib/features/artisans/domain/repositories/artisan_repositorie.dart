import 'package:artisanconnect/features/artisans/data/models/artisan_model.dart';

abstract class ArtisanRepository {
  Future<List<ArtisanModel>> getAllArtisans({
    required int page,
    required int limit,
    String? query,
    String? job,
  });
}