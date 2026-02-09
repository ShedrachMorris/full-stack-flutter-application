import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_application_1/models/car.dart';

class ApiService {
  static const String baseUrl =
      'https://flutter-backend-production-5ae1.up.railway.app/car';

  static Future<List<Car>> getAllCars() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        return jsonData.map((json) => Car.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load cars: ${response.statusCode}');
      }
    } catch (e) {
      rethrow;
    }
  }
}
