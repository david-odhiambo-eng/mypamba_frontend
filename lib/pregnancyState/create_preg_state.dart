// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:flutter_dotenv/flutter_dotenv.dart';
//
// class CreatePregState {
//   bool isSuccess;
//   CreatePregState({required this.isSuccess});
//   factory CreatePregState.fromJson(Map<String, dynamic>json){
//     return CreatePregState(isSuccess: json['success']);
//   }
// }
//
// Future<CreatePregState>createPregState({
//   required String userId,
//   required String status
// })async{
//   final baseUrl = dotenv.env['BASE_URL'];
//   final url = Uri.parse('$baseUrl/pregnancy-state/$userId');
//   final headers = {'Content-Type': 'application/json'};
//   final body = jsonEncode({
//     'user_id': userId,
//     'status': status
//   });
//
//   try{
//     final response = await http.post(
//         url,
//         headers: headers,
//         body: body
//     );
//     if(response.statusCode == 201){
//       final data = jsonDecode(response.body);
//       return CreatePregState.fromJson(data);
//     }else{
//       throw Exception('An error has occurred');
//     }
//   }catch(e){
//     throw Exception('$e');
//   }
// }