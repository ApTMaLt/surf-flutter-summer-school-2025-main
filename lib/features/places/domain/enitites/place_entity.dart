// lib/features/places/domain/entities/place_entity.dart
class PlaceEntity {
  final int id;
  final String name;
  final String description;
  final String imageUrl;

  PlaceEntity({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
  });
}