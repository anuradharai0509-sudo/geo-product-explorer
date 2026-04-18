import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import '../../../core/services/location_service.dart';
import '../../../core/services/api_service.dart';

final locationServiceProvider = Provider((ref) => LocationService());
final apiServiceProvider = Provider((ref) => ApiService());

final locationProvider = FutureProvider<Map<String, dynamic>>((ref) async {
  final locationService = ref.read(locationServiceProvider);
  return await locationService.getCurrentLocationWithStatus();
});

final productsProvider = FutureProvider<List<dynamic>>((ref) async {
  final apiService = ref.read(apiServiceProvider);
  return await apiService.fetchProducts();
});
