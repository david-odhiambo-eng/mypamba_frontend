import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:mypamba/sharedPreference/shared_prefs.dart';
class GetRoles {
  String roleId;
  String role;
  bool success;

  GetRoles({required this.role, required this.roleId, required this.success});
  factory GetRoles.fromJson(Map<String, dynamic>json){
    return GetRoles(
        roleId: json['role_id'],
        role: json['user_role'],
        success: json['success']);
  }
}

Future<GetRoles> getRole({required String userId})async{
  final baseUrl = dotenv.env['BASE_URL'];
  final url = Uri.parse('$baseUrl/role/$userId');
  final headers = {'Content-Type': 'application/json'};

  try{
    final response = await http.get(
        url,
      headers: headers
    );

    if(response.statusCode == 200){
      final data = jsonDecode(response.body);
      saveRoleId(id: data['role_id']);
      return GetRoles.fromJson(data);
    }else{
      throw Exception('An error has occurred');
    }
  }catch(e){
    throw Exception('$e');
  }
}