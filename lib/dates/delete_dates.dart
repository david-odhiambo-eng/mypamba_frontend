import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
class DeleteDates {
  bool success;
  DeleteDates({required this.success});

  factory DeleteDates.fromJson(Map<String, dynamic>json){
    return DeleteDates(success: json['success']);
  }
}

Future<DeleteDates> deleteServerDates({
  required String userId,

})async{
  final baseUrl = dotenv.env['BASE_URL'];
  final url = Uri.parse('$baseUrl/delete/$userId');
  final headers = {'Content-Type': 'application/json'};

  try{
    final response = await http.delete(
        url,
      headers: headers
    );

    if(response.statusCode == 200){
      final data = jsonDecode(response.body);
      return DeleteDates.fromJson(data);
    }else{
      throw Exception('An error has occurred');
    }
  }catch(e){
    throw Exception('$e');
  }
}