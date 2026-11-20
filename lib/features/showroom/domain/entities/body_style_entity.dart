import 'package:equatable/equatable.dart';

/// Entity representing vehicle body style category (e.g. Sedans, SUVs, Coupes).
class BodyStyleEntity extends Equatable {
  final String id;
  final String slug;
  final String name;
  final String nameEn;
  final String image;

  const BodyStyleEntity({
    required this.id,
    required this.slug,
    required this.name,
    required this.nameEn,
    required this.image,
  });

  @override
  List<Object?> get props => [id, slug, name, nameEn, image];
}
