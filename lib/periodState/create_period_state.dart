import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class CreatePeriodState {
  bool isSuccess;
  CreatePeriodState({required this.isSuccess});
  factory CreatePeriodState.fromJson(Map<String, dynamic>json){
    return CreatePeriodState(isSuccess: json['success']);
  }
}

Future<CreatePeriodState>createPeriodState({
required String userId,
required String status
})async{
  final baseUrl = dotenv.env['BASE_URL'];
  final url = Uri.parse('$baseUrl/period-state/$userId');
  final headers = {'Content-Type': 'application/json'};
  final body = jsonEncode({
    'user_id': userId,
    'status': status
  });

  try{
    final response = await http.post(
        url,
        headers: headers,
        body: body
    );
    if(response.statusCode == 201){
      final data = jsonDecode(response.body);
      return CreatePeriodState.fromJson(data);
    }else{
      throw Exception('An error has occurred');
    }
  }catch(e){
    throw Exception('$e');
  }
}