import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
class CheckUser {
  bool isUser;

  CheckUser({required this.isUser});
  factory CheckUser.fromJson(Map<String, dynamic>json){
    return CheckUser(isUser: json['success']);
  }
}

Future<CheckUser> checkUser({
required String userId,
required String dateId})async{
  final baseUrl = dotenv.env['BASE_URL'];
  final url = Uri.parse('$baseUrl/user-exists/$userId/$dateId');
  final headers = {'Content-Type': 'application/json'};

  try{
    final response = await http.get(url, headers: headers);
    if(response.statusCode == 200){
      final data = jsonDecode(response.body);
      return CheckUser.fromJson(data);
    }else{
      throw Exception('An error has occurred');
    }
  }catch(e){
    throw Exception('$e');
  }
}