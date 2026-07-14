import 'dart:io';

class ApiConfig {
  static const String _localHost = 'http://localhost:3000';
  static const String _emulatorHost = 'http://10.0.2.2:3000';

  static String get baseUrl {
    try {
      if (Platform.isAndroid) return _emulatorHost;
    } catch (_) {}
    return _localHost;
  }

  static String get carsUrl => '$baseUrl/cars';
  static String get customersUrl => '$baseUrl/customers';
  static String carUrl(int id) => '$baseUrl/cars/$id';
  static String customerUrl(int id) => '$baseUrl/customers/$id';
}
