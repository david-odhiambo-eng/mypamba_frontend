import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class LogSex {
  bool success;
  
  LogSex({required this.success});
  
  factory LogSex.fromJson(Map<String, dynamic>json){
    return LogSex(success: json['success']);
  }
  
}

Future<LogSex> logSexActivities({
  required int id,
  required DateTime date,
  required String activity,
  required String ownerId
})async{
  final baseUrl = dotenv.env['BASE_URL'];
  final url = Uri.parse('$baseUrl/conjugal');
  final headers = {'Content-Type': 'application/json'};
  final body = jsonEncode({
    'id': id.toString(),
    'date': date.toIso8601String(),
    'activity': activity,
    'owner_id': ownerId
  });

  try{
    final response = await http.post(
        url,
      headers: headers,
      body: body
    );

    if(response.statusCode == 201 || response.statusCode == 200){
      final data = jsonDecode(response.body);
      return LogSex.fromJson(data);
    }else{
      throw Exception('An error has occurred');
    }
  }catch(e){
    throw Exception('$e');
  }
}