import 'package:bee_chem/features/adduser/domain/entity/location_entity.dart';

class LocationModel extends LocationEntity {
  LocationModel({required super.latitude, required super.longitude});
  factory LocationModel.fromPosition(double latitude, double longitude) {
    return LocationModel(latitude: latitude, longitude: longitude);
  }
}
