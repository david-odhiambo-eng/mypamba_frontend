import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class CreateDates {
  bool success;

  CreateDates({required this.success});

  factory CreateDates.fromJson(Map<String, dynamic>json){
    return CreateDates(success: json['success']);
  }
}

Future<CreateDates> createDate({
  required DateTime date,
  required String userId,
  required int cycleLength,
  required int periodLength,

  //next period
  required DateTime periodDate,
  required DateTime npm2,
  required DateTime npm3,
  required DateTime npm4,
  required DateTime npm5,
  required DateTime npm6,
  required DateTime npm7,
  required DateTime npm8,
  required DateTime npm9,
  required DateTime npm10,
  required DateTime npm11,
  required DateTime npm12,

  //next ovulations
  required DateTime ovulationDate,
  required DateTime no2,
  required DateTime no3,
  required DateTime no4,
  required DateTime no5,
  required DateTime no6,
  required DateTime no7,
  required DateTime no8,
  required DateTime no9,
  required DateTime no10,
  required DateTime no11,
  required DateTime no12,

  //early ovulation
  required DateTime earlyOvulation,
  required DateTime eo2,
  required DateTime eo3,
  required DateTime eo4,
  required DateTime eo5,
  required DateTime eo6,
  required DateTime eo7,
  required DateTime eo8,
  required DateTime eo9,
  required DateTime eo10,
  required DateTime eo11,
  required DateTime eo12,

  //late ovulations
  required DateTime lateOvulation,
  required DateTime lo2,
  required DateTime lo3,
  required DateTime lo4,
  required DateTime lo5,
  required DateTime lo6,
  required DateTime lo7,
  required DateTime lo8,
  required DateTime lo9,
  required DateTime lo10,
  required DateTime lo11,
  required DateTime lo12,

  //end of periods
  required DateTime endOfPeriod,
  required DateTime enp2,
  required DateTime enp3,
  required DateTime enp4,
  required DateTime enp5,
  required DateTime enp6,
  required DateTime enp7,
  required DateTime enp8,
  required DateTime enp9,
  required DateTime enp10,
  required DateTime enp11,
  required DateTime enp12,


})async{
  final baseUrl = dotenv.env['BASE_URL'];
  final url = Uri.parse('$baseUrl/period');
  final headers = {'Content-Type': 'application/json'};
  final body = jsonEncode({
    'date': date.toIso8601String(),
    'owner_id': userId,
    'period_length': periodLength,
    'cycle_length': cycleLength,


    //next periods
    'period_date': periodDate.toIso8601String(),
    'npm2': npm2.toIso8601String(),
    'npm3': npm3.toIso8601String(),
    'npm4': npm4.toIso8601String(),
    'npm5': npm5.toIso8601String(),
    'npm6': npm6.toIso8601String(),
    'npm7': npm7.toIso8601String(),
    'npm8': npm8.toIso8601String(),
    'npm9': npm9.toIso8601String(),
    'npm10': npm10.toIso8601String(),
    'npm11': npm11.toIso8601String(),
    'npm12': npm12.toIso8601String(),

    //end of periods
    'end_of_period': endOfPeriod.toIso8601String(),
    'enp2': enp2.toIso8601String(),
    'enp3': enp3.toIso8601String(),
    'enp4': enp4.toIso8601String(),
    'enp5': enp5.toIso8601String(),
    'enp6': enp6.toIso8601String(),
    'enp7': enp7.toIso8601String(),
    'enp8': enp8.toIso8601String(),
    'enp9': enp9.toIso8601String(),
    'enp10': enp10.toIso8601String(),
    'enp11': enp11.toIso8601String(),
    'enp12': enp12.toIso8601String(),

    //next ovulation
    'ovulation_date': ovulationDate.toIso8601String(),
    'no2': no2.toIso8601String(),
    'no3': no3.toIso8601String(),
    'no4': no4.toIso8601String(),
    'no5': no5.toIso8601String(),
    'no6': no6.toIso8601String(),
    'no7': no7.toIso8601String(),
    'no8': no8.toIso8601String(),
    'no9': no9.toIso8601String(),
    'no10': no10.toIso8601String(),
    'no11': no11.toIso8601String(),
    'no12': no12.toIso8601String(),

    //early ovulation
    'early_ovulation': earlyOvulation.toIso8601String(),
    'eo2': eo2.toIso8601String(),
    'eo3': eo3.toIso8601String(),
    'eo4': eo4.toIso8601String(),
    'eo5': eo5.toIso8601String(),
    'eo6': eo6.toIso8601String(),
    'eo7': eo7.toIso8601String(),
    'eo8': eo8.toIso8601String(),
    'eo9': eo9.toIso8601String(),
    'eo10': eo10.toIso8601String(),
    'eo11': eo11.toIso8601String(),
    'eo12': eo12.toIso8601String(),

    //late ovulation
    'late_ovulation': lateOvulation.toIso8601String(),
    'lo2': lo2.toIso8601String(),
    'lo3': lo3.toIso8601String(),
    'lo4': lo4.toIso8601String(),
    'lo5': lo5.toIso8601String(),
    'lo6': lo6.toIso8601String(),
    'lo7': lo7.toIso8601String(),
    'lo8': lo8.toIso8601String(),
    'lo9': lo9.toIso8601String(),
    'lo10': lo10.toIso8601String(),
    'lo11': lo11.toIso8601String(),
    'lo12': lo12.toIso8601String(),

  });

  try{
    final response = await http.post(
        url,
      headers: headers,
      body: body
    );

    if(response.statusCode == 201){
      final data = jsonDecode(response.body);
      return CreateDates.fromJson(data);
    }else{
      throw Exception('An error has occurred');
    }
  }catch(e){
    throw Exception('$e');
  }
}