import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:mypamba/sharedPreference/dates_prefs.dart';
import 'package:mypamba/sharedPreference/shared_prefs.dart';
import 'package:logger/logger.dart';

final logger = Logger();
class RetrieveDates {
  bool success;
  String date;
  String id;
  String cycleLength;
  String periodLength;

//next period
  String periodDate;
  String npm2;
  String npm3;
  String npm4;
  String npm5;
  String npm6;
  String npm7;
  String npm8;
  String npm9;
  String npm10;
  String npm11;
  String npm12;


//ovulation date
  String ovulationDate;
  String no2;
  String no3;
  String no4;
  String no5;
  String no6;
  String no7;
  String no8;
  String no9;
  String no10;
  String no11;
  String no12;

  //Early ovulation
  String earlyOvulation;
  String eo2;
  String eo3;
  String eo4;
  String eo5;
  String eo6;
  String eo7;
  String eo8;
  String eo9;
  String eo10;
  String eo11;
  String eo12;

  //late ovulation
  String lateOvulation;
  String lo2;
  String lo3;
  String lo4;
  String lo5;
  String lo6;
  String lo7;
  String lo8;
  String lo9;
  String lo10;
  String lo11;
  String lo12;

  //end of next period
  String endOfNextPeriod;
  String enp2;
  String enp3;
  String enp4;
  String enp5;
  String enp6;
  String enp7;
  String enp8;
  String enp9;
  String enp10;
  String enp11;
  String enp12;

  RetrieveDates({
    required this.success,
    required this.date,
    required this.id,
    required this.cycleLength,
    required this.periodLength,

    //next ovulation
    required this.ovulationDate,
    required this.no2,
    required this.no3,
    required this.no4,
    required this.no5,
    required this.no6,
    required this.no7,
    required this.no8,
    required this.no9,
    required this.no10,
    required this.no11,
    required this.no12,
    //next period
    required this.periodDate,
    required this.npm2,
    required this.npm3,
    required this.npm4,
    required this.npm5,
    required this.npm6,
    required this.npm7,
    required this.npm8,
    required this.npm9,
    required this.npm10,
    required this.npm11,
    required this.npm12,

//late ovulation
    required this.lateOvulation,
    required this.lo2,
    required this.lo3,
    required this.lo4,
    required this.lo5,
    required this.lo6,
    required this.lo7,
    required this.lo8,
    required this.lo9,
    required this.lo10,
    required this.lo11,
    required this.lo12,

    //early ovulation
    required this.earlyOvulation,
    required this.eo2,
    required this.eo3,
    required this.eo4,
    required this.eo5,
    required this.eo6,
    required this.eo7,
    required this.eo8,
    required this.eo9,
    required this.eo10,
    required this.eo11,
    required this.eo12,

    //end of next period
    required this.endOfNextPeriod,
    required this.enp2,
    required this.enp3,
    required this.enp4,
    required this.enp5,
    required this.enp6,
    required this.enp7,
    required this.enp8,
    required this.enp9,
    required this.enp10,
    required this.enp11,
    required this.enp12,
});

  factory RetrieveDates.fromJson(Map<String, dynamic>json){
    return RetrieveDates(
        success: json['success'],
        date: json['date'],//1
        id: json['id'],//2
        cycleLength: json['cycle_length'].toString(),//3
        periodLength: json['period_length'].toString(),//4

        //next period
        periodDate: json['period_date'],//5
        npm2: json['npm2'],//6
        npm3: json['npm3'],//7
        npm4: json['npm4'],//8
        npm5: json['npm5'],//9
        npm6: json['npm6'],//10
        npm7: json['npm7'],//11
        npm8: json['npm8'],//12
        npm9: json['npm9'],//13
        npm10: json['npm10'],//14
        npm11: json['npm11'],//15
        npm12: json['npm12'],//16

        //next ovulation
        ovulationDate: json['ovulation_date'],//1
        no2: json['no2'],//2
        no3: json['no3'],//3
        no4: json['no4'],//4
        no5: json['no5'],//5
        no6: json['no6'],//6
        no7: json['no7'],//7
        no8: json['no8'],//8
        no9: json['no9'],//9
        no10: json['no10'],//10
        no11: json['no11'],//11
        no12: json['no12'],//12

        //early ovulation
        earlyOvulation: json['early_ovulation'],//1
        eo2: json['eo2'],//2
        eo3: json['eo3'],//3
        eo4: json['eo4'],//4
        eo5: json['eo5'],//5
        eo6: json['eo6'],//6
        eo7: json['eo7'],//7
        eo8: json['eo8'],//8
        eo9: json['eo9'],//9
        eo10: json['eo10'],//10
        eo11: json['eo11'],//11
        eo12: json['eo12'],//12

        //late ovulation
        lateOvulation: json['late_ovulation'],//1
        lo2: json['lo2'],//2
        lo3: json['lo3'],//3
        lo4: json['lo4'],//4
        lo5: json['lo5'],//5
        lo6: json['lo6'],//6
        lo7: json['lo7'],//7
        lo8: json['lo8'],//8
        lo9: json['lo9'],//9
        lo10: json['lo10'],//10
        lo11: json['lo11'],//11
        lo12: json['lo12'],//12

        //end of next period
        endOfNextPeriod: json['end_of_period'],//1
        enp2: json['enp2'],
      enp3: json['enp3'],
      enp4: json['enp4'],
      enp5: json['enp5'],
      enp6: json['enp6'],
      enp7: json['enp7'],
      enp8: json['enp8'],
      enp9: json['enp9'],
      enp10: json['enp10'],
      enp11: json['enp11'],
      enp12: json['enp12'],
    );
  }
}

Future<RetrieveDates> retrievePeriodDates({
  required String userId
})async{
  final baseUrl = dotenv.env['BASE_URL'];
  final url = Uri.parse('$baseUrl/retrieve-dates/$userId');
  final headers = {'Content-Type': 'application/json'};

  try{
    final response = await http.get(
        url,
      headers: headers
    );

    if(response.statusCode == 200){
      final Map<String, dynamic>data = jsonDecode(response.body);
      saveAllToSharedPrefs(data: data);
      return RetrieveDates.fromJson(data);
    }else{
      throw Exception('An error has occurred');
    }
  }catch(e){
    throw Exception('$e');
  }
}