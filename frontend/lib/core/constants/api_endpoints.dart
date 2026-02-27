class ApiEndpoints {
  // Use http://localhost:8000 for iOS Simulator
  // Use http://10.0.2.2:8000 for Android Emulator
  static const String baseUrl = 'http://localhost:8000/api';

  // Auth
  static const String register = '$baseUrl/auth/register/';
  static const String login = '$baseUrl/auth/login/';
  static const String profile = '$baseUrl/auth/profile/';

  // Internships
  static const String internships = '$baseUrl/internships/';
  static const String categories = '$baseUrl/internships/categories/';
  static const String featuredInternships = '$baseUrl/internships/featured/';

  // Bookmarks
  static const String bookmarks = '$baseUrl/auth/bookmarks/';
}
