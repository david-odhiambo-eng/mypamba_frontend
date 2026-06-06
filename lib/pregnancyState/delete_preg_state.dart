// import 'dart:convert';
//
// import 'package:flutter_dotenv/flutter_dotenv.dart';
// import 'package:http/http.dart' as http;
// class DeletePregState {
//   bool isSuccess;
//   DeletePregState({required this.isSuccess});
//   factory DeletePregState.fromJson(Map<String, dynamic>json){
//     return DeletePregState(isSuccess: json['success']);
//   }
// }
//
// Future<DeletePregState>deletePregState({
//   required String userId
// })async{
//   final baseUrl = dotenv.env['BASE_URL'];
//   final url = Uri.parse('$baseUrl/del-preg-state/$userId');
//   final headers = {'Content-Type': 'application/json'};
//   try{
//     final response = await http.delete(url, headers: headers);
//     if(response.statusCode == 200){
//       final data = jsonDecode(response.body);
//       return DeletePregState.fromJson(data);
//     }else{
//       throw Exception('An error has occurred');
//     }
//   }catch(e){
//     throw Exception('$e');
//   }
// }