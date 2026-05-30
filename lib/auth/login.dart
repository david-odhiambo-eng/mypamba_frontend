import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:mypamba/sharedPreference/shared_prefs.dart';
//login with email and password
class Login {
  bool success;
  String id;
  String accessToken;
  String tokenType;
  String detail;
  
  Login({
    required this.accessToken,
    required this.success,
    required this.id,
    required this.tokenType,
    required this.detail
});
  
  factory Login.fromJson(Map<String, dynamic>json){
    return Login(
        accessToken: json['access_token'] ?? '',
        success: json['success'] ?? false,
        id: json['id'] ?? '',
        tokenType: json['token_type'] ?? '',
        detail: json['detail'] ?? ''
    );
  }
}
Future<Login> login({
  required String email,
  required String password
})async{
  final baseUrl = dotenv.env['BASE_URL']!;
  final url = Uri.parse('$baseUrl/signin');

  final Map<String, String> headers = {
    'Content-Type' : 'application/json'
  };

  final body = jsonEncode({
    'email' : email,
    'password' : password
  });

  try{
    final response = await http.post(
        url,
      headers: headers,
      body: body
    );

    if(response.statusCode == 200){
      final  data = jsonDecode(response.body);
      saveUserId(id: data['id']);
      saveAccessToken(accessToken: data['access_token']);
      return Login.fromJson(data);
    }else{
      final errorData = jsonDecode(response.body);
      return Login.fromJson(errorData);
    }
  }catch(e){
    throw Exception('$e');
  }

}
