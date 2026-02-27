import 'package:dio/dio.dart';
import '../../core/constants/api_endpoints.dart';
import '../models/internship_model.dart';
import '../../core/network/dio_client.dart';

class InternshipRepository {
  final DioClient _dioClient;

  InternshipRepository(this._dioClient);

  Future<List<Internship>> getInternships({String? categoryName, int? minStipend, bool? isFeatured}) async {
    try {
      final Map<String, dynamic> queryParams = {};
      if (categoryName != null) queryParams['category__name'] = categoryName;
      if (minStipend != null) queryParams['stipend_min__gte'] = minStipend;
      if (isFeatured != null) queryParams['is_featured'] = isFeatured;

      final response = await _dioClient.dio.get(
        ApiEndpoints.internships,
        queryParameters: queryParams,
      );

      final List<dynamic> data = response.data; // Assuming backend sends a raw list, not paginated. Adjust if paginated.
      return data.map((json) => Internship.fromJson(json)).toList();
    } on DioException catch (e) {
      throw Exception('Failed to fetch internships: ${e.message}');
    }
  }

  Future<List<Internship>> getFeaturedInternships() async {
    try {
      final response = await _dioClient.dio.get(ApiEndpoints.featuredInternships);
      final List<dynamic> data = response.data;
      return data.map((json) => Internship.fromJson(json)).toList();
    } on DioException catch (e) {
      throw Exception('Failed to fetch featured internships: ${e.message}');
    }
  }
}
