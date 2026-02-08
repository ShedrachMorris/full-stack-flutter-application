import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_application_1/models/car.dart';

class ApiService {
  // For Android emulator use 'http://10.0.2.2:4000/car'
  static const String baseUrl = 'http://localhost:4000/car';

  static Future<List<Car>> getAllCars() async {
    try {
      print('Fetching cars from $baseUrl');
      final response = await http.get(Uri.parse(baseUrl));
      print('Response stats: ${response.statusCode}');
      print('Response body: ${response.body}');

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        return jsonData.map((json) => Car.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load cars: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching cars: $e');
      rethrow;
    }
  }

  static Future<String> getCarDescription(String carId) async {
    // Keeping this for reference, but getAllCars fetches description too
    final response = await http.get(Uri.parse('$baseUrl/$carId'));

    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonData = json.decode(response.body);
      return jsonData['description'] ?? '';
    } else {
      throw Exception('Failed to load car description');
    }
  }
}
