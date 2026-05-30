import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:mypamba/sharedPreference/shared_prefs.dart';
class UserProfile {
  String email;
  String userName;

  UserProfile({
    required this.userName,
    required this.email
});

  factory UserProfile.fromJson(Map<String, dynamic> json){
    return UserProfile(
        userName: json['user_name'],
        email: json['email']
    );
  }
}

Future<UserProfile> getUserProfile({required Future<String?> userId})async{
  final baseUrl = dotenv.env['BASE_URL'];
  final id = await userId;
  final url = Uri.parse('$baseUrl/profile/$id');
  final  headers = {
    'Content-Type' : 'application/json'
  };

  try{
    final response = await http.get(
      url,
      headers: headers
    );

    if(response.statusCode == 200){
      final data = jsonDecode(response.body);
      saveUsername(username: data['user_name']);
      return UserProfile.fromJson(data);
    }else{
      throw Exception('An error has occurred');
    }
  }catch(e){
    throw Exception('$e');
  }
}