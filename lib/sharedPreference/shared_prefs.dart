import 'package:shared_preferences/shared_preferences.dart';

void saveUserId({required String id})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('userId', id);
}

void saveRecordId({required String id})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('recordId', id);
}

void saveRoleId({required String id})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('roleId', id);
}

Future<String?> getDateRoleId() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('roleId');
}


void saveAccessToken({required String accessToken})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('accessToken', accessToken);
}

void deleteAccessToken()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('accessToken');
}

void saveUsername({required String username})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('username', username);
}

void saveLogId({required String logId})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('logId', logId);
}

void saveDateRecordId({required String dateRecordId})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('dateRecord', dateRecordId);
}

Future<String?> getDateRecordId() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('dateRecord');
}

Future<String?> getLogId() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('logId');
}

Future<String?> getUserId() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('userId');
}

Future<String?> getRecordId() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('recordId');
}

Future<String?> getAccessToken()async{
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('accessToken');
}

Future<String?> getUsername() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('username');
}

