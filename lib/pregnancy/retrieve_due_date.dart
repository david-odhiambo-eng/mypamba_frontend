import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:mypamba/sharedPreference/pregnancy_prefs.dart';
class RetrieveDueDate {
  bool success;
  String startDate;
  String dueDate;
  String userId;
  String pregId;
  RetrieveDueDate({
    required this.success,
    required this.dueDate,
    required this.startDate,
    required this.userId,
    required this.pregId
  });
  factory RetrieveDueDate.fromJson(Map<String, dynamic>json){
    return RetrieveDueDate(
        success: json['success'],
        dueDate: json['due_date'],
        startDate: json['start_date'],
        userId: json['id'],
      pregId: json['preg_id']
    );
  }
}

Future<RetrieveDueDate> retrieveDueDate({required String userId})async{
  final baseUrl = dotenv.env['BASE_URL'];
  final url = Uri.parse('$baseUrl/pregnancy-dates/$userId');
  final headers = {'Content-Type': 'application/json'};

  try{
    final response = await http.get(
        url,
      headers: headers
    );
    if(response.statusCode == 200){
      final data = jsonDecode(response.body);
      savePregStartDate(pregStart: data['start_date']);
      saveDueDate(dueDate: data['due_date']);
      saveUserPregId(userPregId: data['id']);
      savePregId(pregId: data['preg_id']);
      return RetrieveDueDate.fromJson(data);
    }else{
      throw Exception('An error has occurred');
    }
  }catch(e){
    throw Exception('$e has occurred');
  }
}