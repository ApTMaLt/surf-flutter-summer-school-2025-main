import 'package:surf_places/features/common/domain/enitities/place_entity.dart';

abstract class IPlacesRepository {
  Future<List<PlaceEntity>> getPlaces({bool forceRefresh = false});
}