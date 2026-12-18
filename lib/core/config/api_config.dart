class ApiConfig {
  static const String baseUrl =
      'https://naturally-postings-such-nov.trycloudflare.com/api';

  static const Duration timeout = Duration(seconds: 10);

  static const String login = '$baseUrl/auth/login';

  static const String me = '$baseUrl/auth/me';

  static const String refresh = '$baseUrl/auth/refresh';
}
