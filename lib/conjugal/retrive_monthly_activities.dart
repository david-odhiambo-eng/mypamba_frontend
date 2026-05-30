import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:mypamba/sharedPreference/shared_prefs.dart';
class RetrieveMonthlyActivities {
  String id;
  String date;
  String activity;
  String count;
  bool success;
  String itemId;

  RetrieveMonthlyActivities({
    required this.success,
    required this.activity,
    required this.date,
    required this.id,
    required this.count,
    required this.itemId
});

  factory RetrieveMonthlyActivities.fromJson(Map<String, dynamic>json){
    return RetrieveMonthlyActivities(
        success: json['owner']['success'] ?? false,
        activity: json['activity'] ?? '',
        date: json['date'] ?? '',
        id: json['id'] ?? '',
        count: json['count'].toString(),
        itemId: json['item_id']
    );
  }
}

Future<RetrieveMonthlyActivities> retrieveMonthlyActivities({
required String userId,
required DateTime date
})async{
  final baseUrl = dotenv.env['BASE_URL'];
  final url = Uri.parse('$baseUrl/conjugal-records/$userId/$date');
  final headers = {'Content-Type' : 'application/json'};

  try{
    final response = await http.get(
        url,
      headers: headers
    );
    if(response.statusCode == 200){
      final data = jsonDecode(response.body);
      saveLogId(logId: data['item_id']);
      return RetrieveMonthlyActivities.fromJson(data);
    }else{
      throw Exception('An error occurred');
    }
  }catch(e){
    throw Exception('$e');
  }
}