import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/expense.dart';

class ApiService {
  // Use http://10.0.2.2:5000 for Android Emulator to access localhost
  static const String baseUrl = 'http://10.0.2.2:5000';

  Future<Map<String, dynamic>> fetchSummary() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/summary'));
      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load summary');
      }
    } catch (e) {
      print('API Error: $e');
      return {'total': 0.0, 'categories': {}};
    }
  }

  Future<bool> sendExpenseToBackend(Expense expense) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/add'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(expense.toJson()),
      );
      return response.statusCode == 201;
    } catch (e) {
      print('API Error: $e');
      return false;
    }
  }
}
