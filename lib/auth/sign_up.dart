import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class SignUp {
  bool success;
  String userName;
  String detail;
  int? statusCode;

  SignUp({
    required this.success,
    required this.userName,
    required this.detail,
    this.statusCode,
  });

  factory SignUp.fromJson(Map<String, dynamic> json) {
    return SignUp(
      success: json['success'] ?? false,
      userName: json['user_name'] ?? '',
      detail: json['detail'] ?? '',
      statusCode: json['status_code'],
    );
  }
}

Future<SignUp> signUp({
  required String userName,
  required String email,
  String? password,
}) async {
  final baseUrl = dotenv.env['BASE_URL']!;
  final url = Uri.parse('$baseUrl/signup');
  final headers = {'Content-Type': 'application/json'};
  final body = jsonEncode({
    'user_name': userName,
    'email': email,
    'password': password,
  });

  try {
    final response = await http.post(url, headers: headers, body: body);
    final data = jsonDecode(response.body);
    return SignUp.fromJson({
      'success': response.statusCode == 201,
      'user_name': data['user_name'] ?? '',
      'detail': data['detail'] ?? (response.statusCode != 201 ? 'An error occurred' : ''),
      'status_code': response.statusCode,
    });
  } catch (e) {
    return SignUp(
      success: false,
      userName: '',
      detail: e.toString(),
    );
  }
}