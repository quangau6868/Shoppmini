import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shopmini/core/api_constants.dart';
import 'package:shopmini/features/auth/data/model/user_model.dart';

class AuthApiService {
  Future<void> register(UserModel user) async {
    final response = await http.post(
      Uri.parse('${ApiConstants.baseUrl}/users'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(user.toJson()),
    );

    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception('Register failed');
    }
  }

  Future<List<UserModel>> getUsers() async {
    final response = await http.get(
      Uri.parse('${ApiConstants.baseUrl}/users'),
    );

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => UserModel.fromJson(e)).toList();
    } else {
      throw Exception('Get users failed');
    }
  }
}
