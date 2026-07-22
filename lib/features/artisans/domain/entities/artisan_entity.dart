
class ArtisanEntity {
  final String id;
  final String name;
  final String job;
  final String location;
  final String imageUrl;
  final double rating;
  final int reviews;
  final double distance;
  final String? phone;
  final String? email;
  final String? bio;

  ArtisanEntity({
    required this.id,
    required this.name,
    required this.job,
    required this.location,
    required this.imageUrl,
    required this.rating,
    required this.reviews,
    required this.distance,
    this.phone,
    this.email,
    this.bio,
  });

  ArtisanEntity copyWith({
    String? id,
    String? name,
    String? job,
    String? location,
    String? imageUrl,
    double? rating,
    int? reviews,
    double? distance,
    String? phone,
    String? email,
    String? bio,
  }) {
    return ArtisanEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      job: job ?? this.job,
      location: location ?? this.location,
      imageUrl: imageUrl ?? this.imageUrl,
      rating: rating ?? this.rating,
      reviews: reviews ?? this.reviews,
      distance: distance ?? this.distance,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      bio: bio ?? this.bio,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ArtisanEntity &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          name == other.name &&
          job == other.job &&
          location == other.location &&
          imageUrl == other.imageUrl &&
          rating == other.rating &&
          reviews == other.reviews &&
          distance == other.distance &&
          phone == other.phone &&
          email == other.email &&
          bio == other.bio;

  @override
  int get hashCode =>
      id.hashCode ^
      name.hashCode ^
      job.hashCode ^
      location.hashCode ^
      imageUrl.hashCode ^
      rating.hashCode ^
      reviews.hashCode ^
      distance.hashCode ^
      phone.hashCode ^
      email.hashCode ^
      bio.hashCode;

  @override
  String toString() =>
      'ArtisanEntity(id: $id, name: $name, job: $job, location: $location)';
}
