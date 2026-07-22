import '../../domain/entities/artisan_entity.dart';

class ArtisanModel extends ArtisanEntity {
  ArtisanModel({
    required super.id,
    required super.name,
    required super.job,
    required super.location,
    required super.imageUrl,
    required super.rating,
    required super.reviews,
    required super.distance,
    super.phone,
    super.email,
    super.bio,
  });

  factory ArtisanModel.fromJson(Map<String, dynamic> json) {
    return ArtisanModel(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      job: json['job'] as String? ?? '',
      location: json['location'] as String? ?? '',
      imageUrl: json['imageUrl'] as String? ?? '',
      rating: (json['rating'] as num? ?? 0).toDouble(),
      reviews: json['reviews'] as int? ?? 0,
      distance: (json['distance'] as num? ?? 0).toDouble(),
      phone: json['phone'] as String?,
      email: json['email'] as String?,
      bio: json['bio'] as String?,
    );
  }

  factory ArtisanModel.fromFirestore(Map<String, dynamic> data, String docId) {
    return ArtisanModel(
      id: docId,
      name: data['name'] as String? ?? '',
      job: data['job'] as String? ?? '',
      location: data['location'] as String? ?? '',
      imageUrl: data['imageUrl'] as String? ?? '',
      rating: (data['rating'] as num? ?? 0).toDouble(),
      reviews: data['reviews'] as int? ?? 0,
      distance: (data['distance'] as num? ?? 0).toDouble(),
      phone: data['phone'] as String?,
      email: data['email'] as String?,
      bio: data['bio'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'job': job,
    'location': location,
    'imageUrl': imageUrl,
    'rating': rating,
    'reviews': reviews,
    'distance': distance,
    'phone': phone,
    'email': email,
    'bio': bio,
  };

  factory ArtisanModel.fromEntity(ArtisanEntity entity) {
    return ArtisanModel(
      id: entity.id,
      name: entity.name,
      job: entity.job,
      location: entity.location,
      imageUrl: entity.imageUrl,
      rating: entity.rating,
      reviews: entity.reviews,
      distance: entity.distance,
      phone: entity.phone,
      email: entity.email,
      bio: entity.bio,
    );
  }

  ArtisanEntity toEntity() => this;

  @override
  String toString() =>
      'ArtisanModel(id: $id, name: $name, job: $job, rating: $rating)';
}