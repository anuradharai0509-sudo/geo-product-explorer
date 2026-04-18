import 'package:dio/dio.dart';
import '../utils/network_utils.dart';

class ApiService {
  final Dio _dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );
  final String baseUrl = 'https://dummyjson.com';

  Future<List<dynamic>> fetchProducts() async {
    try {
      final hasInternet = await NetworkUtils.hasInternetConnection();
      if (!hasInternet) {
        throw NoInternetException();
      }

      final response = await _dio.get('$baseUrl/products?limit=20');
      return response.data['products'] ?? [];
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw TimeoutException();
      } else if (e.type == DioExceptionType.connectionError) {
        throw NoInternetException();
      } else {
        throw ApiException('Failed to fetch products');
      }
    } catch (e) {
      if (e is AppException) rethrow;
      throw ApiException('Unexpected error occurred');
    }
  }
}
