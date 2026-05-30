import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:mypamba/sharedPreference/shared_prefs.dart';
//posting dates model
class Calculator {
  bool success;
  Calculator({required this.success});
  factory Calculator.fromJson(Map<String, dynamic> json){
    return Calculator(
        success: json['owner']['success'] ?? false
    );
  }
}

Future<Calculator>postCalculation({
  required DateTime periodStart,
  required DateTime periodEnd,
  required DateTime earlyOvulation,
  required DateTime peakOvulation,
  required DateTime lateOvulation,
  required String ownerId
})async{
  final baseUrl = dotenv.env['BASE_URL'];
  final url = Uri.parse('$baseUrl/calculator');
  final headers = {'Content-Type': 'application/json'};
  final body = jsonEncode({
    'period_start' : periodStart.toIso8601String(),
    'period_end': periodEnd.toIso8601String(),
    'early_ovulation': earlyOvulation.toIso8601String(),
    'peak_ovulation': peakOvulation.toIso8601String(),
    'late_ovulation': lateOvulation.toIso8601String(),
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
      return Calculator.fromJson(data);
    }else{
      throw Exception('An error occurred');
    }
  }catch(e){
    throw Exception('$e');
  }
}

//retrieving dates model
class CalcResults{
  bool success;
  String periodStart;
  String periodEnd;
  String earlyOvulation;
  String peakOvulation;
  String lateOvulation;
  String id;

  CalcResults({
    required this.success,
    required this.lateOvulation,
    required this.peakOvulation,
    required this.earlyOvulation,
    required this.periodEnd,
    required this.periodStart,
    required this.id
  });

  factory CalcResults.fromJson(Map<String, dynamic>json){
    return CalcResults(
        success: json['owner']['success'],
        lateOvulation: json['late_ovulation'],
        peakOvulation: json['peak_ovulation'],
        earlyOvulation: json['early_ovulation'],
        periodEnd: json['period_end'],
        periodStart: json['period_start'],
        id: json['id']
    );
  }

}

Future<CalcResults> retrieveDates({required String userId})async{
  final baseUrl = dotenv.env['BASE_URL'];
  final url = Uri.parse('$baseUrl/get-calculations/$userId');
  final headers = {'Content-Type': 'application/json'};

  try{
    final response = await http.get(
        url,
      headers: headers
    );

    if(response.statusCode == 200){
      final data = jsonDecode(response.body);
      saveRecordId(id: data['id']);
      return CalcResults.fromJson(data);
    }else{
      throw Exception('An error has occurred');
    }
  }catch(e){
    throw Exception('$e');
  }
}

class DeleteRecord{
  bool success;
  DeleteRecord({required this.success});
  factory DeleteRecord.fromJson(Map<String, dynamic>json){
    return DeleteRecord(success: json['success']);
  }
}

Future<DeleteRecord> deleteRecord({required String userId})async{
  final baseUrl = dotenv.env['BASE_URL'];
  final url = Uri.parse('$baseUrl/delete-record/$userId');
  final headers = {'Content-Type': 'application/json'};

  try{
    final response = await http.delete(
        url,
        headers: headers
    );

    if(response.statusCode == 200){
      final data = jsonDecode(response.body);
      return DeleteRecord.fromJson(data);
    }else{
      throw Exception('An error has occurred');
    }
  }catch(e){
    throw Exception('$e');
  }
}

Future<String> getServerRecordId({required String userId})async{
  final baseUrl = dotenv.env['BASE_URL'];
  final url = Uri.parse('$baseUrl/get-calculations/$userId');
  final headers = {'Content-Type': 'application/json'};

  try{
    final response = await http.get(
        url,
        headers: headers
    );

    if(response.statusCode == 200){
      final data = jsonDecode(response.body);
      final recordId = data['id'];
      saveRecordId(id: recordId);
      return recordId;
    }else{
      throw Exception('An error has occurred');
    }
  }catch(e){
    throw Exception('$e');
  }
}