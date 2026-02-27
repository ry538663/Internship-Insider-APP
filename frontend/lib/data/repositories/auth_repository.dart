import 'package:dio/dio.dart';
import '../../core/constants/api_endpoints.dart';
import '../models/user_model.dart';
import '../../core/network/dio_client.dart';

class AuthRepository {
  final DioClient _dioClient;

  AuthRepository(this._dioClient);

  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final response = await _dioClient.dio.post(
        ApiEndpoints.login,
        data: {'email': email, 'password': password},
      );
      // Returns { "access": "...", "refresh": "..." }
      return response.data;
    } on DioException catch (e) {
      throw Exception('Login failed: ${e.response?.data["detail"] ?? e.message}');
    }
  }

  Future<User> register(String email, String password, String firstName, String lastName) async {
    try {
      final response = await _dioClient.dio.post(
        ApiEndpoints.register,
        data: {
          'email': email,
          'password': password,
          'first_name': firstName,
          'last_name': lastName,
        },
      );
      return User.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception('Registration failed: ${e.response?.data ?? e.message}');
    }
  }

  Future<User> getUserProfile() async {
    try {
      final response = await _dioClient.dio.get(ApiEndpoints.profile);
      return User.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception('Failed to fetch profile: ${e.response?.data ?? e.message}');
    }
  }
}
