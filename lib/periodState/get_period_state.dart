import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
class GetPeriodState {
  bool isSuccess;
  String status;
  GetPeriodState({required this.isSuccess, required this.status});
  factory GetPeriodState.fromJson(Map<String, dynamic>json){
    return GetPeriodState(
        isSuccess: json['success'],
      status: json['status']
    );
  }
}

Future<GetPeriodState> getPeriodState({required String userId})async{
  final baseUrl = dotenv.env['BASE_URL'];
  final url = Uri.parse('$baseUrl/get-period-state/$userId');
  final headers = {'Content-Type': 'application/json'};

  try{
    final response = await http.get(url, headers: headers);
    if(response.statusCode == 200){
      final data = jsonDecode(response.body);
      return GetPeriodState.fromJson(data);
    }else{
      throw Exception('An error occurred');
    }
  }catch(e){
    throw Exception('$e');
  }
}