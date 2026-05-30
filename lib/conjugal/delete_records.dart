import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import'package:http/http.dart' as http;
import 'package:intl/intl.dart';
class DeleteRecords {
  bool success;

  DeleteRecords({required this.success});
  factory DeleteRecords.fromJson(Map<String, dynamic>json){
    return DeleteRecords(success: json['success']);
  }
}
Future<DeleteRecords> deleteARecord({
  required String itemId,
  required String ownerId
})async{
  
  final baseUrl = dotenv.env['BASE_URL'];
  final url = Uri.parse('$baseUrl/delete/$itemId/$ownerId');
  final headers = {'Content-Type': 'application/json'};

  try{
    final response = await http.delete(
        url,
      headers: headers
    );
    if(response.statusCode == 200){
      final data = jsonDecode(response.body);
      return DeleteRecords.fromJson(data);
    }else{
      throw Exception('An error has occurred');
    }
  }catch(e){
    throw Exception('$e');
  }
}

