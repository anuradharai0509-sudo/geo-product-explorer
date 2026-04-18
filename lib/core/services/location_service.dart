import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class LocationService {
  Future<Map<String, dynamic>> getCurrentLocationWithStatus() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return {
        'status': 'service_disabled',
        'message': 'Location services are disabled',
        'position': null,
        'address': null,
      };
    }

    LocationPermission permission = await Geolocator.checkPermission();
    
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return {
          'status': 'permission_denied',
          'message': 'Location permission denied',
          'position': null,
          'address': null,
        };
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return {
        'status': 'permission_denied_forever',
        'message': 'Enable location from settings',
        'position': null,
        'address': null,
      };
    }

    try {
      Position position = await Geolocator.getCurrentPosition();
      String address = await getAddressFromCoordinates(
        position.latitude,
        position.longitude,
      );
      
      return {
        'status': 'success',
        'message': null,
        'position': position,
        'address': address,
      };
    } catch (e) {
      return {
        'status': 'error',
        'message': 'Failed to get location',
        'position': null,
        'address': null,
      };
    }
  }

  Future<Position?> getCurrentLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception('Location services are disabled');
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception('Location permissions are permanently denied');
    }

    return await Geolocator.getCurrentPosition();
  }

  Future<String> getAddressFromCoordinates(double lat, double lng) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(lat, lng);
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        return '${place.locality ?? ''}, ${place.country ?? ''}';
      }
      return 'Unknown Location';
    } catch (e) {
      return 'Unknown Location';
    }
  }
}
