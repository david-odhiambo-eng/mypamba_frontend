import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class CreatePregnancy {
  bool isSuccess;
  CreatePregnancy({required this.isSuccess});
  factory CreatePregnancy.fromJson(Map<String, dynamic>json){
    return CreatePregnancy(isSuccess: json['success']);
  }
}

Future<CreatePregnancy> createPregnancyRecord({
  required String userId,
  required DateTime startDate,
  required DateTime dueDate
})async{
  final baseUrl = dotenv.env['BASE_URL'];
  final url = Uri.parse('$baseUrl/due-date/$userId');
  final headers = {'Content-Type': 'application/json'};
  final body = jsonEncode({
    'user_id': userId,
    'start_date': startDate.toIso8601String(),
    'due_date': dueDate.toIso8601String()
  });

  try{
    final response = await http.post(
        url,
      headers: headers,
      body: body
    );
    if(response.statusCode == 201){
      final data = jsonDecode(response.body);
      return CreatePregnancy.fromJson(data);
    }else{
      throw Exception('An error has occurred');
    }
  }catch(e){
    throw Exception('$e');
  }
}