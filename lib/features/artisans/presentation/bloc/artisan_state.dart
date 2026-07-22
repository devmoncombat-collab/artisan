import 'package:equatable/equatable.dart';

import '../../domain/entities/artisan_entity.dart';

abstract class ArtisanState extends Equatable {
  const ArtisanState();

  @override
  List<Object?> get props => [];
}

class ArtisanInitial extends ArtisanState {
  const ArtisanInitial();

  @override
  List<Object?> get props => [];
}

class ArtisanLoading extends ArtisanState {
  const ArtisanLoading();

  @override
  List<Object?> get props => [];
}

class ArtisanLoadingMore extends ArtisanState {
  final List<ArtisanEntity> artisans;

  const ArtisanLoadingMore(this.artisans);

  @override
  List<Object?> get props => [artisans];
}

class ArtisanLoaded extends ArtisanState {
  final List<ArtisanEntity> artisans;
  final bool hasReachedMax;
  final int page;
  final String query;
  final String? jobFilter;

  const ArtisanLoaded({
    required this.artisans,
    required this.hasReachedMax,
    required this.page,
    this.query = '',
    this.jobFilter,
  });

  ArtisanLoaded copyWith({
    List<ArtisanEntity>? artisans,
    bool? hasReachedMax,
    int? page,
    String? query,
    String? jobFilter,
  }) {
    return ArtisanLoaded(
      artisans: artisans ?? this.artisans,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      page: page ?? this.page,
      query: query ?? this.query,
      jobFilter: jobFilter ?? this.jobFilter,
    );
  }

  @override
  List<Object?> get props => [
    artisans,
    hasReachedMax,
    page,
    query,
    jobFilter,
  ];
}

class ArtisanError extends ArtisanState {
  final String message;

  const ArtisanError(this.message);

  @override
  List<Object?> get props => [message];
}

class SingleArtisanLoaded extends ArtisanState {
  final ArtisanEntity artisan;

  const SingleArtisanLoaded(this.artisan);

  @override
  List<Object?> get props => [artisan];
}