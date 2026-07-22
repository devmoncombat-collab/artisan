import 'package:artisanconnect/features/artisans/data/models/artisan_model.dart';
import 'package:artisanconnect/features/artisans/domain/repositories/artisan_repositorie.dart';

class GetAllArtisansUseCase {
  final ArtisanRepository repository;

  GetAllArtisansUseCase(this.repository);

  Future<List<ArtisanModel>> call({
    required int page,
    required int limit,
    String? query,
    String? job,
  }) {
    return repository.getAllArtisans(
      page: page,
      limit: limit,
      query: query,
      job: job,
    );
  }
}