import 'package:shared_preferences/shared_preferences.dart';
//1. saving date
void saveDate({required String date})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('date', date);
}

void deleteDate()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('date');
}
//getting date
Future<String?> getDate() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('date');
}

Future<String?> getDateF()async{
  return getDate();
}

//saving partner id
Future<void> savePartnerId({required String partnerId})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('partnerId', partnerId);
}
//getting partnerId
Future<String?> getPartnerId() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('partnerId');
}

Future<String?> getPartnerIdF()async{
  return getPartnerId();
}



//2. saving cycle length
void saveCycleLength({required String cycleLength})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('cycleLength', cycleLength);
}
void deleteCycleLength()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('cycleLength');
}
//get CycleLength
Future<String?> getCycleLength() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('cycleLength');
}

Future<String?> getCycleLengthF()async{
  return getCycleLength();
}

//3. saving period length
void savePeriodLength({required String periodLength})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('periodLength', periodLength);
}

void deletePeriodLength()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('periodLength');
}

Future<String?> getPeriodLength() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('periodLength');
}

Future<String?> getPeriodLengthF()async{
  return getPeriodLength();
}

//4. saving id
void saveDateId({required String dateId})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('dateId', dateId);
}

void deleteDateId()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('dateId');
}

Future<String?> getDateId() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('dateId');
}

Future<String?> getDateIdF()async{
  return getDateId();
}

//5. saving period day
void savePeriodDate({required String periodDate})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('periodDate', periodDate);
}

void deletePeriodDate()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('periodDate');
}

Future<String?> getPeriodDate() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('periodDate');
}

Future<String?> getPeriodDateF()async{
  return getPeriodDate();
}

//6. npm2
void saveNpm2({required String npm2})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('npm2', npm2);
}

void deleteNpm2()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('npm2');
}
void deleteNpm3()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('npm3');
}
void deleteNpm4()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('npm4');
}
void deleteNpm5()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('npm5');
}
void deleteNpm6()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('npm6');
}
void deleteNpm7()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('npm7');
}
void deleteNpm8()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('npm8');
}
void deleteNpm9()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('npm9');
}
void deleteNpm10()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('npm10');
}
void deleteNpm11()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('npm11');
}
void deleteNpm12()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('npm12');
}

Future<String?> getNpm2() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('npm2');
}

Future<String?> getNpm2F()async{
  return getNpm2();
}

//7. npm3
void saveNpm3({required String npm3})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('npm3', npm3);
}

Future<String?> getNpm3() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('npm3');
}

Future<String?> getNpm3F()async{
  return getNpm3();
}

//8. npm4
void saveNpm4({required String npm4})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('npm4', npm4);
}

Future<String?> getNpm4() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('npm4');
}

Future<String?> getNpm4F()async{
  return getNpm4();
}

//9. npm5
void saveNpm5({required String npm5})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('npm5', npm5);
}

Future<String?> getNpm5() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('npm5');

}

Future<String?> getNpm5F()async{
  return getNpm5();
}

//10. npm6
void saveNpm6({required String npm6})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('npm6', npm6);
}

Future<String?> getNpm6() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('npm6');
}

Future<String?> getNpm6F()async{
  return getNpm6();
}

//11. npm7
void saveNpm7({required String npm7})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('npm7', npm7);
}

Future<String?> getNpm7() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('npm7');
}

Future<String?> getNpm7F()async{
  return getNpm7();
}

//12 npm8
void saveNpm8({required String npm8})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('npm8', npm8);
}

Future<String?> getNpm8() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('npm8');
}

Future<String?> getNpm8F()async{
  return getNpm8();
}

//13 npm9
void saveNpm9({required String npm9})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('npm9', npm9);
}

Future<String?> getNpm9() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('npm9');
}

Future<String?> getNpm9F()async{
  return getNpm9();
}

//14 npm10
void saveNpm10({required String npm10})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('npm10', npm10);
}

Future<String?> getNpm10() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('npm10');
}

Future<String?> getNpm10F()async{
  return getNpm10();
}

//15. npm11
void saveNpm11({required String npm11})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('npm11', npm11);
}

Future<String?> getNpm11() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('npm11');
}

Future<String?> getNpm11F()async{
  return getNpm11();
}

//16. npm12
void saveNpm12({required String npm12})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('npm12', npm12);
}

Future<String?> getNpm12() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('npm12');
}

Future<String?> getNpm12F()async{
  return getNpm12();
}

//1. ovulation date
void saveOvulationDate({required String ovulationDate})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('ovulationDate', ovulationDate);
}

void deleteOvulationDate()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('ovulationDate');
}

Future<String?> getOvulationDate() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('ovulationDate');
}

Future<String?> getOvulationDateF()async{
  return getOvulationDate();
}

//2. ovulation date
void saveNo2({required String no2})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('no2', no2);
}

void deleteNo2()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('no2');
}
void deleteNo3()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('no3');
}
void deleteNo4()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('no4');
}
void deleteNo5()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('no5');
}
void deleteNo6()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('no6');
}
void deleteNo7()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('no7');
}
void deleteNo8()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('no8');
}
void deleteNo9()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('no9');
}
void deleteNo10()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('no10');
}
void deleteNo11()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('no11');
}
void deleteNo12()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('no12');
}

Future<String?> getNo2() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('no2');
}

Future<String?> getNo2F()async{
  return getNo2();
}

//3. ovulation date
void saveNo3({required String no3})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('no3', no3);
}

Future<String?> getNo3() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('no3');
}

Future<String?> getNo3F()async{
  return getNo3();
}

//4. ovulation date
void saveNo4({required String no4})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('no4', no4);
}

Future<String?> getNo4() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('no4');
}

Future<String?> getNo4F()async{
  return getNo4();
}

//5. ovulation date
void saveNo5({required String no5})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('no5', no5);
}

Future<String?> getNo5() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('no5');
}

Future<String?> getNo5F()async{
  return getNo5();
}

//6. ovulation date
void saveNo6({required String no6})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('no6', no6);
}

Future<String?> getNo6() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('no6');
}


Future<String?> getNo6F()async{
  return getNo6();
}

//7. ovulation date
void saveNo7({required String no7})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('no7', no7);
}

Future<String?> getNo7() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('no7');
}

Future<String?> getNo7F()async{
  return getNo7();
}

//8. ovulation date
void saveNo8({required String no8})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('no8', no8);
}

Future<String?> getNo8() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('no8');
}

Future<String?> getNo8F()async{
  return getNo8();
}

//9. ovulation date
void saveNo9({required String no9})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('no9', no9);
}

Future<String?> getNo9() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('no9');
}

Future<String?> getNo9F()async{
  return getNo9();
}

//10. ovulation date
void saveNo10({required String no10})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('no10', no10);
}

Future<String?> getNo10() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('no10');
}

Future<String?> getNo10F()async{
  return getNo10();
}

//11. ovulation date
void saveNo11({required String no11})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('no11', no11);
}

Future<String?> getNo11() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('no11');
}

Future<String?> getNo11F()async{
  return getNo11();
}

//12. ovulation date
void saveNo12({required String no12})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('no12', no12);
}

Future<String?> getNo12() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('no12');
}

Future<String?> getNo12F()async{
  return getNo12();
}

//1. early ovulation
void saveEarlyOvulation({required String earlyOvulation})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('earlyOvulation', earlyOvulation);
}

void deleteEarlyOvulation()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('earlyOvulation');
}

Future<String?> getEarlyOvulation() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('earlyOvulation');
}

Future<String?> getEarlyOvulationF()async{
  return getEarlyOvulation();
}

//2. early ovulation
void saveEo2({required String eo2})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('eo2', eo2);
}

void deleteEo2()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('eo2');
}

Future<String?> getEo2() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('eo2');
}

Future<String?> getEo2F()async{
  return getEo2();
}

//3. early ovulation
void saveEo3({required String eo3})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('eo3', eo3);
}

void deleteEo3()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('eo3');
}

Future<String?> getEo3() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('eo3');
}

Future<String?> getEo3F()async{
  return getEo3();
}

//4. early ovulation
void saveEo4({required String eo4})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('eo4', eo4);
}

void deleteEo4()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('eo4');
}

Future<String?> getEo4() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('eo4');
}

Future<String?> getEo4F()async{
  return getEo4();
}

//5. early ovulation
void saveEo5({required String eo5})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('eo5', eo5);
}

void deleteEo5()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('eo5');
}

Future<String?> getEo5() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('eo5');
}

Future<String?> getEo5F()async{
  return getEo5();
}

//6. early ovulation
void saveEo6({required String eo6})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('eo6', eo6);
}

void deleteEo6()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('eo6');
}

Future<String?> getEo6() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('eo6');
}

Future<String?> getEo6F()async{
  return getEo6();
}

//7. early ovulation
void saveEo7({required String eo7})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('eo7', eo7);
}

void deleteEo7()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('eo7');
}

Future<String?> getEo7() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('eo7');
}

Future<String?> getEo7F()async{
  return getEo7();
}

//8. early ovulation
void saveEo8({required String eo8})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('eo8', eo8);
}

void deleteEo8()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('eo8');
}

Future<String?> getEo8() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('eo8');
}

Future<String?> getEo8F()async{
  return getEo8();
}

//9. early ovulation
void saveEo9({required String eo9})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('eo9', eo9);
}

void deleteEo9()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('eo9');
}

Future<String?> getEo9() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('eo9');
}

Future<String?> getEo9F()async{
  return getEo9();
}

//10. early ovulation
void saveEo10({required String eo10})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('eo10', eo10);
}

void deleteEo10()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('eo10');
}

Future<String?> getEo10() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('eo10');
}

Future<String?> getEo10F()async{
  return getEo10();
}

//11. early ovulation
void saveEo11({required String eo11})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('eo11', eo11);
}

void deleteEo11()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('eo11');
}

Future<String?> getEo11() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('eo11');
}

Future<String?> getEo11F()async{
  return getEo11();
}

//12. early ovulation
void saveEo12({required String eo12})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('eo12', eo12);
}

void deleteEo12()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('eo12');
}

Future<String?> getEo12() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('eo12');
}

Future<String?> getEo12F()async{
  return getEo12();
}

//1. late ovulation
void saveLateOvulation({required String lateOvulation})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('lateOvulation', lateOvulation);
}

void deleteLateOvulation()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('lateOvulation');
}

Future<String?> getLateOvulation() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('lateOvulation');
}

Future<String?> getLateOvulationF()async{
  return getLateOvulation();
}

//2. late ovulation
void saveLo2({required String lo2})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('lo2', lo2);
}

void deleteLo2()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('lo2');
}
void deleteLo3()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('lo3');
}
void deleteLo4()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('lo4');
}
void deleteLo5()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('lo5');
}
void deleteLo6()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('lo6');
}
void deleteLo7()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('lo7');
}
void deleteLo8()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('lo8');
}
void deleteLo9()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('lo9');
}
void deleteLo10()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('lo10');
}
void deleteLo11()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('lo11');
}
void deleteLo12()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('lo12');
}


Future<String?> getLo2() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('lo2');
}


Future<String?> getLo2F()async{
  return getLo2();
}

//3. late ovulation
void saveLo3({required String lo3})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('lo3', lo3);
}

Future<String?> getLo3() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('lo3');
}

Future<String?> getLo3F()async{
  return getLo3();
}

//4. late ovulation
void saveLo4({required String lo4})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('lo4', lo4);
}

Future<String?> getLo4() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('lo4');
}

Future<String?> getLo4F()async{
  return getLo4();
}

//5. late ovulation
void saveLo5({required String lo5})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('lo5', lo5);
}

Future<String?> getLo5() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('lo5');
}

Future<String?> getLo5F()async{
  return getLo5();
}

//6. late ovulation
void saveLo6({required String lo6})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('lo6', lo6);
}

Future<String?> getLo6() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('lo6');
}

Future<String?> getLo6F()async{
  return getLo6();
}

//7. late ovulation
void saveLo7({required String lo7})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('lo7', lo7);
}

Future<String?> getLo7() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('lo7');
}

Future<String?> getLo7F()async{
  return getLo7();
}

//8. late ovulation
void saveLo8({required String lo8})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('lo8', lo8);
}

Future<String?> getLo8() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('lo8');
}

Future<String?> getLo8F()async{
  return getLo8();
}

//9. late ovulation
void saveLo9({required String lo9})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('lo9', lo9);
}

Future<String?> getLo9() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('lo9');
}

Future<String?> getLo9F()async{
  return getLo9();
}

//10. late ovulation
void saveLo10({required String lo10})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('lo10', lo10);
}

Future<String?> getLo10() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('lo10');
}

Future<String?> getLo10F()async{
  return getLo10();
}

//11. late ovulation
void saveLo11({required String lo11})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('lo11', lo11);
}

Future<String?> getLo11() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('lo11');
}

Future<String?> getLo11F()async{
  return getLo11();
}

//12. late ovulation
void saveLo12({required String lo12})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('lo12', lo12);
}

Future<String?> getLo12() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('lo12');
}

Future<String?> getLo12F()async{
  return getLo12();
}

//1. end of next period
void saveEndOfNextPeriod({required String endOfNextPeriod})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('endOfNextPeriod', endOfNextPeriod);
}

void deleteEndOfNextPeriod()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('endOfNextPeriod');
}

Future<String?> getEndOfNextPeriod() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('endOfNextPeriod');
}

Future<String?> getEndOfNextPeriodF()async{
  return getEndOfNextPeriod();
}

//2. end of next period
void saveEnp2({required String enp2})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('enp2', enp2);
}

void deleteEnp2()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('enp2');
}
void deleteEnp3()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('enp3');
}
void deleteEnp4()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('enp4');
}
void deleteEnp5()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('enp5');
}
void deleteEnp6()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('enp6');
}
void deleteEnp7()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('enp7');
}
void deleteEnp8()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('enp8');
}
void deleteEnp9()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('enp9');
}
void deleteEnp10()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('enp10');
}
void deleteEnp11()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('enp11');
}
void deleteEnp12()async{
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('enp12');
}

Future<String?> getEp2() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('enp2');
}

Future<String?> getEp2F()async{
  return getEp2();
}

//3. end of next period
void saveEnp3({required String enp3})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('enp3', enp3);
}

Future<String?> getEp3() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('enp3');
}

Future<String?> getEp3F()async{
  return getEp3();
}

//4. end of next period
void saveEnp4({required String enp4})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('enp4', enp4);
}

Future<String?> getEp4() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('enp4');
}

Future<String?> getEp4F()async{
  return getEp4();
}

//5. end of next period
void saveEnp5({required String enp5})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('enp5', enp5);
}

Future<String?> getEp5() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('enp5');
}

Future<String?> getEp5F()async{
  return getEp5();
}

//6. end of next period
void saveEnp6({required String enp6})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('enp6', enp6);
}

Future<String?> getEp6() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('enp6');
}

Future<String?> getEp6F()async{
  return getEp6();
}

//7. end of next period
void saveEnp7({required String enp7})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('enp7', enp7);
}

Future<String?> getEp7() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('enp7');
}

Future<String?> getEp7F()async{
  return getEp7();
}

//8. end of next period
void saveEnp8({required String enp8})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('enp8', enp8);
}

Future<String?> getEp8() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('enp8');
}

Future<String?> getEp8F()async{
  return getEp8();
}

//9. end of next period
void saveEnp9({required String enp9})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('enp9', enp9);
}

Future<String?> getEp9() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('enp9');
}

Future<String?> getEp9F()async{
  return getEp9();
}

//10. end of next period
void saveEnp10({required String enp10})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('enp10', enp10);
}

Future<String?> getEp10() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('enp10');
}

Future<String?> getEp10F()async{
  return getEp10();
}

//11. end of next period
void saveEnp11({required String enp11})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('enp11', enp11);
}

Future<String?> getEp11() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('enp11');
}

Future<String?> getEp11F()async{
  return getEp11();
}

//12. end of next period
void saveEnp12({required String enp12})async{
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('enp12', enp12);
}

Future<String?> getEp12() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('enp12');
}

Future<String?> getEp12F()async{
  return getEp12();
}


//deleting all date records


void deleteAllDateRecords(){
  deleteCycleLength();
  deleteDate();
  deleteDateId();
  deletePeriodLength();

  //deleting early ovulation dates
  deleteEarlyOvulation();
  deleteEo2();
  deleteEo3();
  deleteEo4();
  deleteEo5();
  deleteEo6();
  deleteEo7();
  deleteEo8();
  deleteEo9();
  deleteEo10();
  deleteEo11();
  deleteEo12();

  //deleting period end dates
  deleteEndOfNextPeriod();
  deleteEnp2();
  deleteEnp3();
  deleteEnp4();
  deleteEnp5();
  deleteEnp6();
  deleteEnp7();
  deleteEnp8();
  deleteEnp9();
  deleteEnp10();
  deleteEnp11();
  deleteEnp12();

  //deleting late ovulation dates
  deleteLateOvulation();
  deleteLo2();
  deleteLo3();
  deleteLo4();
  deleteLo5();
  deleteLo6();
  deleteLo7();
  deleteLo8();
  deleteLo9();
  deleteLo10();
  deleteLo11();
  deleteLo12();

  //deleting period dates
  deletePeriodDate();
  deleteNpm2();
  deleteNpm3();
  deleteNpm4();
  deleteNpm5();
  deleteNpm6();
  deleteNpm7();
  deleteNpm8();
  deleteNpm9();
  deleteNpm10();
  deleteNpm11();
  deleteNpm12();
}

void saveAllToSharedPrefs({required Map<String, dynamic> data}){
  saveCycleLength(cycleLength: data['cycle_length']);//1
  saveDate(date: data['date']);//2
  saveDateId(dateId: data['id']);//2
  savePeriodLength(periodLength: data['period_length']);

  //early ovulation
  saveEarlyOvulation(earlyOvulation: data['early_ovulation']);//4
  saveEo2(eo2: data['eo2']);
  saveEo3(eo3: data['eo3']);
  saveEo4(eo4: data['eo4']);
  saveEo5(eo5: data['eo5']);
  saveEo6(eo6: data['eo6']);
  saveEo7(eo7: data['eo7']);
  saveEo8(eo8: data['eo8']);
  saveEo9(eo9: data['eo9']);
  saveEo10(eo10: data['eo10']);
  saveEo11(eo11: data['eo11']);
  saveEo12(eo12: data['eo12']);

  //end of next period
  saveEndOfNextPeriod(endOfNextPeriod: data['end_of_period']);
  saveEnp2(enp2: data['enp2']);
  saveEnp3(enp3: data['enp3']);
  saveEnp4(enp4: data['enp4']);
  saveEnp5(enp5: data['enp5']);
  saveEnp6(enp6: data['enp6']);
  saveEnp7(enp7: data['enp7']);
  saveEnp8(enp8: data['enp8']);
  saveEnp9(enp9: data['enp9']);
  saveEnp10(enp10: data['enp10']);
  saveEnp11(enp11: data['enp11']);
  saveEnp12(enp12: data['enp12']);

  //late ovulation
  saveLateOvulation(lateOvulation: data['late_ovulation']);
  saveLo2(lo2: data['lo2']);
  saveLo3(lo3: data['lo3']);
  saveLo4(lo4: data['lo4']);
  saveLo5(lo5: data['lo5']);
  saveLo6(lo6: data['lo6']);
  saveLo7(lo7: data['lo7']);
  saveLo8(lo8: data['lo8']);
  saveLo9(lo9: data['lo9']);
  saveLo10(lo10: data['lo10']);
  saveLo11(lo11: data['lo11']);
  saveLo12(lo12: data['lo12']);

  //next period
  savePeriodDate(periodDate: data['period_date']);
  saveNpm2(npm2: data['npm2']);
  saveNpm3(npm3: data['npm3']);
  saveNpm4(npm4: data['npm4']);
  saveNpm5(npm5: data['npm5']);
  saveNpm6(npm6: data['npm6']);
  saveNpm7(npm7: data['npm7']);
  saveNpm8(npm8: data['npm8']);
  saveNpm9(npm9: data['npm9']);
  saveNpm10(npm10: data['npm10']);
  saveNpm11(npm11: data['npm11']);
  saveNpm12(npm12: data['npm12']);

  //ovulation
  saveOvulationDate(ovulationDate: data['ovulation_date']);
  saveNo2(no2: data['no2']);
  saveNo3(no3: data['no3']);
  saveNo4(no4: data['no4']);
  saveNo5(no5: data['no5']);
  saveNo6(no6: data['no6']);
  saveNo7(no7: data['no7']);
  saveNo8(no8: data['no8']);
  saveNo9(no9: data['no9']);
  saveNo10(no10: data['no10']);
  saveNo11(no11: data['no11']);
  saveNo12(no12: data['no12']);


}
















