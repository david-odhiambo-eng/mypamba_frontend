import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
class ConjugalList{
  bool success;
  String id;
  String activity;
  String count;
  String date;
  String itemId;

  ConjugalList({
    required this.date,
    required this.id,
    required this.activity,
    required this.success,
    required this.count,
    required this.itemId
});

  factory ConjugalList.fromJson(Map<String, dynamic>json){
    return ConjugalList(
        date: json['date'],
        id: json['id'],
        activity: json['activity'],
        success: json['owner']['success'],
        count: json['count'].toString(),
        itemId: json['item_id']
    );
  }
}

Future<List<ConjugalList>> fetchConjugal({
  required String userId,
  required DateTime date
})async{
  final baseUrl = dotenv.env['BASE_URL'];
  final url = Uri.parse('$baseUrl/conjugal-type/$userId/${date.toIso8601String()}');
  final headers = {'Content-Type': 'application/json'};

  try{
    final response = await http.get(
        url,
        headers: headers
    );

    if(response.statusCode == 200){
      final   List<dynamic> dataList = jsonDecode(response.body);
      final List<ConjugalList>data = dataList.map((json) =>
          ConjugalList.fromJson(json)).toList();
      return data;
    }else{
      throw Exception('An error has occurred');
    }
  }catch(e){
    throw Exception('$e');
  }
}