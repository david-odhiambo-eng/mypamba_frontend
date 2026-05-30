import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
class GetDateId {
  String dateId;
  GetDateId({required this.dateId});

  factory GetDateId.fromJson(Map<String, dynamic>json){
    return GetDateId(dateId: json['id']);
  }
}

Future<GetDateId> retrieveDateId({required String userId})async{
  final baseUrl = dotenv.env['BASE_URL'];
  final url = Uri.parse('$baseUrl/date_id/$userId');
  final headers = {'Content-Type': 'application/json'};

  try{
    final response = await http.get(url, headers: headers);
    if(response.statusCode == 200){
      final data = jsonDecode(response.body);
      return GetDateId.fromJson(data);
    }else{
      throw Exception('An error has occurred');
    }
  }catch(e){
    throw Exception('$e');
  }
}