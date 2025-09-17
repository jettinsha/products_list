import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  static const String baseUrl = 'http://skilltestflutter.zybotechlab.com';

  Future<Map<String, dynamic>> verifyUser(String phoneNumber) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/verify/'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'phone': phoneNumber}),
    );
    return jsonDecode(response.body);
  }

  Future<Map<String, dynamic>> loginRegister(
      String phoneNumber, String? name) async {
    final body = {'phone': phoneNumber};
    if (name != null) body['name'] = name;

    final response = await http.post(
      Uri.parse('$baseUrl/api/login-register/'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );
    return jsonDecode(response.body);
  }

  Future<List<dynamic>> getProducts() async {
    final response = await http.get(Uri.parse('$baseUrl/api/products/'));
    return jsonDecode(response.body);
  }

  Future<List<dynamic>> getBanners() async {
    final response = await http.get(Uri.parse('$baseUrl/api/banners/'));
    return jsonDecode(response.body);
  }

  Future<Map<String, dynamic>> getUserData() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('jwt_token');

    final response = await http.get(
      Uri.parse('$baseUrl/user-data/'),
      headers: {'Authorization': 'Bearer $token'},
    );
    return jsonDecode(response.body);
  }

  Future<List<dynamic>> getWishlist() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('jwt_token');

    final response = await http.get(
      Uri.parse('$baseUrl/api/wishlist/'),
      headers: {'Authorization': 'Bearer $token'},
    );
    return jsonDecode(response.body);
  }

  Future<Map<String, dynamic>> addRemoveWishlist(int productId) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('jwt_token');

    final response = await http.post(
      Uri.parse('$baseUrl/api/add-remove-wishlist/'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({'product_id': productId}),
    );
    return jsonDecode(response.body);
  }

  Future<List<dynamic>> searchProducts(String query) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/search/?query=$query'),
      headers: {'Content-Type': 'application/json'},
    );
    return jsonDecode(response.body);
  }
}
