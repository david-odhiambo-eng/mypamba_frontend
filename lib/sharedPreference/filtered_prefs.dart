import 'package:shared_preferences/shared_preferences.dart';

void saveFilteredPeriodStart({required String periodStart})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('filtered', periodStart);
}

Future<String?> getFilteredPeriodStart() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('filtered');
}

void deleteFilteredPeriodStart()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('filtered');
}