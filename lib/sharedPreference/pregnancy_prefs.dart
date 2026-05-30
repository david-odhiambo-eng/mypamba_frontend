import 'package:shared_preferences/shared_preferences.dart';

void savePregStartDate({required String pregStart})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('pregStart', pregStart);
}

void deletePregStartDate()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('pregStart');
}

Future<String?> getPregStartDate() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('pregStart');
}

void saveDueDate({required String dueDate})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('dueDate', dueDate);
}

void deleteDueDate()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('dueDate');
}

Future<String?> getDueDate() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('dueDate');
}

//saving pregnancy id
void savePregId({required String pregId})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('pregId', pregId);
}
void deletePregId()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('pregId');
}

Future<String?> getPregId() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('pregId');
}

//saving user id from pregnancy table
void saveUserPregId({required String userPregId})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('userPregId', userPregId);
}

void deleteUserPregId()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('userPregId');
}

Future<String?> getUserPregId() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('userPregId');
}

//delete all local pregnancy data
void deleteAllPregnancyData(){
  deletePregStartDate();
  deleteDueDate();
  deleteUserPregId();
}