import 'package:bee_chem/features/adduser/data/model/location_model.dart';
import 'package:fpdart/fpdart.dart';
import 'package:geolocator/geolocator.dart';

abstract class AddUserLocalDataSource {
  Future<Either<String, LocationModel>> getLocation();
}

class AddUserLocalDataSourceImpl implements AddUserLocalDataSource {
  @override
  Future<Either<String, LocationModel>> getLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return left('Location services are disabled.');
      }
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return left('Location permission denied.');
        }
      }
      if (permission == LocationPermission.deniedForever) {
        return left('Location permission permanently denied.');
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );
      final model = LocationModel.fromPosition(
        position.latitude,
        position.longitude,
      );
      return right(model);
    } catch (e) {
      return left('Error getting location: $e');
    }
  }
}
