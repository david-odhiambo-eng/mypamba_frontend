//posting role
import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class PostRole {
  bool success;


  PostRole({
    required this.success

});

  factory PostRole.fromJson(Map<String, dynamic>json){
    return PostRole(
        success: json['success']

    );
  }
}

Future<PostRole> postRole({
  required String role,
required String userId
})async{
  final baseUrl = dotenv.env['BASE_URL'];
  final url = Uri.parse('$baseUrl/roles/$userId');
  final headers = {'Content-Type': 'application/json'};
  final body = jsonEncode({
    'role': role,
    'id': userId
  });

  try{
    final response = await http.post(
        url,
      headers: headers,
      body: body
    );

    if(response.statusCode == 201){
      final data = jsonDecode(response.body);
      return PostRole.fromJson(data);
    }else{
      throw Exception('An error has occurred');
    }
  }catch(e){
    throw Exception('$e');
  }
}