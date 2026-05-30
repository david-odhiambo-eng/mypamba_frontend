import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class UpdatePeriodState {
  bool isSuccess;
  UpdatePeriodState({required this.isSuccess});
  factory UpdatePeriodState.fromJson(Map<String, dynamic>json){
    return UpdatePeriodState(isSuccess: json['success']);
  }
}

Future<UpdatePeriodState>updatePeriodState({
  required String userId,
required String status
})async{
  final baseUrl = dotenv.env['BASE_URL'];
  final url = Uri.parse('$baseUrl/period-update/$userId');
  final headers = {'Content-Type': 'application/json'};
  final body = jsonEncode({
    'status': status
  });

  try{
    final response = await http.put(
        url,
      headers: headers,
      body: body
    );

    if(response.statusCode == 200){
      final data = jsonDecode(response.body);
      return UpdatePeriodState.fromJson(data);
    }else{
      throw Exception('An error has occurred');
    }
  }catch(e){
    throw Exception('$e');
  }
}