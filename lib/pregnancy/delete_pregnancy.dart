import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:mypamba/pregnancy/create_pregnancy.dart';
import 'package:http/http.dart' as http;
class DeletePregnancy {
  bool success;
  DeletePregnancy({required this.success});
  factory DeletePregnancy.fromJson(Map<String, dynamic>json){
    return DeletePregnancy(success: json['success']);
  }
}

Future<DeletePregnancy> deletePregnancy({required String userId})async{
  final baseUrl = dotenv.env['BASE_URL'];
  final url = Uri.parse('$baseUrl/delete-pregnancy/$userId');
  final headers = {'Content-Type': 'application/json'};

  try{
    final response = await http.delete(
        url,
      headers: headers
    );
    if(response.statusCode == 200){
      final data = jsonDecode(response.body);
      return DeletePregnancy.fromJson(data);
    }else{
      throw Exception('An error has occurred');
    }
  }catch(e){
    throw Exception('$e');
  }
}