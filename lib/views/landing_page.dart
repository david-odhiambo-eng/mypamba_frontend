import 'dart:async';
import 'package:flutter/material.dart';
import 'package:mypamba/auth/user_profile.dart';
import 'package:mypamba/dates/retrieve_dates.dart';
import 'package:mypamba/views/calculator.dart';
import 'package:mypamba/views/calendar.dart';
import 'package:mypamba/views/partner.dart';
import 'package:mypamba/views/pregnancy.dart';
import 'package:mypamba/views/user_profile.dart';
import 'package:provider/provider.dart';
import '../constants/color_consts.dart';
import '../onboarding/user_dates.dart';
import '../provider/pregnancy_provider.dart';
import '../sharedPreference/dates_prefs.dart';
import '../sharedPreference/pregnancy_prefs.dart';
import '../sharedPreference/shared_prefs.dart';
import 'home.dart';

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _HomeState();
}

class _HomeState extends State<LandingPage> {

  late int _selectedIndex;
  final Map<String, dynamic> _storeDates = {};

  // Cache for user profile to avoid repeated async calls
  UserProfile? _userProfile;
  late bool isPregnancy = Provider.of<PregnancyProvider>(context).isPregnancy;
  late bool isPregId = Provider.of<PregnancyProvider>(context).isPregId;
  late bool _localPreg = false;

  // Getting user Id from shared preferences
  Future<String?> _getUserId() => getUserId();
  Future<String?> _getPregId()=> getUserPregId();
  //checking if pregnancy table exists
  void _checkPregnancyTable()async{
    final pregnancyProvider = Provider.of<PregnancyProvider>(context, listen: false);
    final userId = await _getUserId();
    final pregId = await _getPregId();
    if(pregId != null){
      setState(() {
        pregnancyProvider.enablePregnancyMode(pregValue: true);
        _localPreg = true;
        _selectedIndex = 2;
      });
    }else{
      setState(() {
        pregnancyProvider.enablePregnancyMode(pregValue: false);
        _localPreg = false;
        _selectedIndex = 0;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _checkPregnancyTable();
    _retrieveServerDates();
    _loadUserProfile(); // Load user profile once
    // Refresh UI periodically (important for app bar updates)
    Timer.periodic(const Duration(minutes: 1), (_) {
      if (mounted) {
        setState(() {});
      }
    });
  }

  void _onTappedItem(int index){
    setState(() {
      _selectedIndex = index;
    });

    final pregnancyProvider = Provider.of<PregnancyProvider>(context, listen: false);

    if (index == 2) {
      pregnancyProvider.enablePregnancyMode(pregValue: true);
    } else{
      pregnancyProvider.enablePregnancyMode(pregValue: false);
    }
  }

  Future<void> _loadUserProfile() async {
    try {
      final profile = await getUserProfile(userId: _getUserId());
      if (mounted) {
        setState(() {
          _userProfile = profile;
        });
      }
    } catch (e) {
      // Handle error silently, profile remains null
    }

  }

  Future<void> _retrieveServerDates() async {
    final userId = await _getUserId();
    final dateId = await getDateIdF();
    if (userId == null) {
      _showMessage(message: 'User not logged in', color: Colors.red);
      return;
    } else if (dateId == null) {
      try {
        final dates = await retrievePeriodDates(userId: userId);
        if (dates.success) {
          setState(() {
            // Early ovulation
            _storeDates['earlyOvulation'] = DateTime.parse(dates.earlyOvulation);
            _storeDates['eo2'] = DateTime.parse(dates.eo2);
            _storeDates['eo3'] = DateTime.parse(dates.eo3);
            _storeDates['eo4'] = DateTime.parse(dates.eo4);
            _storeDates['eo5'] = DateTime.parse(dates.eo5);
            _storeDates['eo6'] = DateTime.parse(dates.eo6);
            _storeDates['eo7'] = DateTime.parse(dates.eo7);
            _storeDates['eo8'] = DateTime.parse(dates.eo8);
            _storeDates['eo9'] = DateTime.parse(dates.eo9);
            _storeDates['eo10'] = DateTime.parse(dates.eo10);
            _storeDates['eo11'] = DateTime.parse(dates.eo11);
            _storeDates['eo12'] = DateTime.parse(dates.eo12);

            // Peak ovulation
            _storeDates['peakOvulation'] = DateTime.parse(dates.ovulationDate);
            _storeDates['no2'] = DateTime.parse(dates.no2);
            _storeDates['no3'] = DateTime.parse(dates.no3);
            _storeDates['no4'] = DateTime.parse(dates.no4);
            _storeDates['no5'] = DateTime.parse(dates.no5);
            _storeDates['no6'] = DateTime.parse(dates.no6);
            _storeDates['no7'] = DateTime.parse(dates.no7);
            _storeDates['no8'] = DateTime.parse(dates.no8);
            _storeDates['no9'] = DateTime.parse(dates.no9);
            _storeDates['no10'] = DateTime.parse(dates.no10);
            _storeDates['no11'] = DateTime.parse(dates.no11);
            _storeDates['no12'] = DateTime.parse(dates.no12);

            // Late ovulation
            _storeDates['lateOvulation'] = DateTime.parse(dates.lateOvulation);
            _storeDates['lo2'] = DateTime.parse(dates.lo2);
            _storeDates['lo3'] = DateTime.parse(dates.lo3);
            _storeDates['lo4'] = DateTime.parse(dates.lo4);
            _storeDates['lo5'] = DateTime.parse(dates.lo5);
            _storeDates['lo6'] = DateTime.parse(dates.lo6);
            _storeDates['lo7'] = DateTime.parse(dates.lo7);
            _storeDates['lo8'] = DateTime.parse(dates.lo8);
            _storeDates['lo9'] = DateTime.parse(dates.lo9);
            _storeDates['lo10'] = DateTime.parse(dates.lo10);
            _storeDates['lo11'] = DateTime.parse(dates.lo11);
            _storeDates['lo12'] = DateTime.parse(dates.lo12);

            // Start of period
            _storeDates['startOfPeriod'] = DateTime.parse(dates.periodDate);
            _storeDates['npm2'] = DateTime.parse(dates.npm2);
            _storeDates['npm3'] = DateTime.parse(dates.npm3);
            _storeDates['npm4'] = DateTime.parse(dates.npm4);
            _storeDates['npm5'] = DateTime.parse(dates.npm5);
            _storeDates['npm6'] = DateTime.parse(dates.npm6);
            _storeDates['npm7'] = DateTime.parse(dates.npm7);
            _storeDates['npm8'] = DateTime.parse(dates.npm8);
            _storeDates['npm9'] = DateTime.parse(dates.npm9);
            _storeDates['npm10'] = DateTime.parse(dates.npm10);
            _storeDates['npm11'] = DateTime.parse(dates.npm11);
            _storeDates['npm12'] = DateTime.parse(dates.npm12);

            // End of period
            _storeDates['endOfPeriod'] = DateTime.parse(dates.endOfNextPeriod);
            _storeDates['enp2'] = DateTime.parse(dates.enp2);
            _storeDates['enp3'] = DateTime.parse(dates.enp3);
            _storeDates['enp4'] = DateTime.parse(dates.enp4);
            _storeDates['enp5'] = DateTime.parse(dates.enp5);
            _storeDates['enp6'] = DateTime.parse(dates.enp6);
            _storeDates['enp7'] = DateTime.parse(dates.enp7);
            _storeDates['enp8'] = DateTime.parse(dates.enp8);
            _storeDates['enp9'] = DateTime.parse(dates.enp9);
            _storeDates['enp10'] = DateTime.parse(dates.enp10);
            _storeDates['enp11'] = DateTime.parse(dates.enp11);
            _storeDates['enp12'] = DateTime.parse(dates.enp12);

            _storeDates['periodLength'] = int.tryParse(dates.periodLength);
          });
        } else {
          _showMessage(message: 'Could not retrieve dates', color: Colors.red);
        }
      } catch (e) {
        _showMessage(message: '$e', color: Colors.red);
      }
    } else {
      // Dates already exist in shared prefs
      final earlyOvulation = await getEarlyOvulationF();
      final eo2 = await getEo2F();
      final eo3 = await getEo3F();
      final eo4 = await getEo4F();
      final eo5 = await getEo5F();
      final eo6 = await getEo6F();
      final eo7 = await getEo7F();
      final eo8 = await getEo8F();
      final eo9 = await getEo9F();
      final eo10 = await getEo10F();
      final eo11 = await getEo11F();
      final eo12 = await getEo12F();

      final peakOvulation = await getOvulationDateF();
      final no2 = await getNo2F();
      final no3 = await getNo3F();
      final no4 = await getNo4F();
      final no5 = await getNo5F();
      final no6 = await getNo6F();
      final no7 = await getNo7F();
      final no8 = await getNo8F();
      final no9 = await getNo9F();
      final no10 = await getNo10F();
      final no11 = await getNo11F();
      final no12 = await getNo12F();

      final lateOvulation = await getLateOvulationF();
      final lo2 = await getLo2F();
      final lo3 = await getLo3F();
      final lo4 = await getLo4F();
      final lo5 = await getLo5F();
      final lo6 = await getLo6F();
      final lo7 = await getLo7F();
      final lo8 = await getLo8F();
      final lo9 = await getLo9F();
      final lo10 = await getLo10F();
      final lo11 = await getLo11F();
      final lo12 = await getLo12F();

      final startOfPeriod = await getPeriodDateF();
      final npm2 = await getNpm2F();
      final npm3 = await getNpm3F();
      final npm4 = await getNpm4F();
      final npm5 = await getNpm5F();
      final npm6 = await getNpm6F();
      final npm7 = await getNpm7F();
      final npm8 = await getNpm8F();
      final npm9 = await getNpm9F();
      final npm10 = await getNpm10F();
      final npm11 = await getNpm11F();
      final npm12 = await getNpm12F();

      final endOfPeriod = await getEndOfNextPeriodF();
      final enp2 = await getEp2F();
      final enp3 = await getEp3F();
      final enp4 = await getEp4F();
      final enp5 = await getEp5F();
      final enp6 = await getEp6F();
      final enp7 = await getEp7F();
      final enp8 = await getEp8F();
      final enp9 = await getEp9F();
      final enp10 = await getEp10F();
      final enp11 = await getEp11F();
      final enp12 = await getEp12F();

      final periodLength = await getPeriodLengthF();

      setState(() {
        // Early ovulation
        _storeDates['earlyOvulation'] = DateTime.parse(earlyOvulation!);
        _storeDates['eo2'] = DateTime.parse(eo2!);
        _storeDates['eo3'] = DateTime.parse(eo3!);
        _storeDates['eo4'] = DateTime.parse(eo4!);
        _storeDates['eo5'] = DateTime.parse(eo5!);
        _storeDates['eo6'] = DateTime.parse(eo6!);
        _storeDates['eo7'] = DateTime.parse(eo7!);
        _storeDates['eo8'] = DateTime.parse(eo8!);
        _storeDates['eo9'] = DateTime.parse(eo9!);
        _storeDates['eo10'] = DateTime.parse(eo10!);
        _storeDates['eo11'] = DateTime.parse(eo11!);
        _storeDates['eo12'] = DateTime.parse(eo12!);

        // Peak ovulation
        _storeDates['peakOvulation'] = DateTime.parse(peakOvulation!);
        _storeDates['no2'] = DateTime.parse(no2!);
        _storeDates['no3'] = DateTime.parse(no3!);
        _storeDates['no4'] = DateTime.parse(no4!);
        _storeDates['no5'] = DateTime.parse(no5!);
        _storeDates['no6'] = DateTime.parse(no6!);
        _storeDates['no7'] = DateTime.parse(no7!);
        _storeDates['no8'] = DateTime.parse(no8!);
        _storeDates['no9'] = DateTime.parse(no9!);
        _storeDates['no10'] = DateTime.parse(no10!);
        _storeDates['no11'] = DateTime.parse(no11!);
        _storeDates['no12'] = DateTime.parse(no12!);

        // Late ovulation
        _storeDates['lateOvulation'] = DateTime.parse(lateOvulation!);
        _storeDates['lo2'] = DateTime.parse(lo2!);
        _storeDates['lo3'] = DateTime.parse(lo3!);
        _storeDates['lo4'] = DateTime.parse(lo4!);
        _storeDates['lo5'] = DateTime.parse(lo5!);
        _storeDates['lo6'] = DateTime.parse(lo6!);
        _storeDates['lo7'] = DateTime.parse(lo7!);
        _storeDates['lo8'] = DateTime.parse(lo8!);
        _storeDates['lo9'] = DateTime.parse(lo9!);
        _storeDates['lo10'] = DateTime.parse(lo10!);
        _storeDates['lo11'] = DateTime.parse(lo11!);
        _storeDates['lo12'] = DateTime.parse(lo12!);

        // Start of period
        _storeDates['startOfPeriod'] = DateTime.parse(startOfPeriod!);
        _storeDates['npm2'] = DateTime.parse(npm2!);
        _storeDates['npm3'] = DateTime.parse(npm3!);
        _storeDates['npm4'] = DateTime.parse(npm4!);
        _storeDates['npm5'] = DateTime.parse(npm5!);
        _storeDates['npm6'] = DateTime.parse(npm6!);
        _storeDates['npm7'] = DateTime.parse(npm7!);
        _storeDates['npm8'] = DateTime.parse(npm8!);
        _storeDates['npm9'] = DateTime.parse(npm9!);
        _storeDates['npm10'] = DateTime.parse(npm10!);
        _storeDates['npm11'] = DateTime.parse(npm11!);
        _storeDates['npm12'] = DateTime.parse(npm12!);

        // End of period
        _storeDates['endOfPeriod'] = DateTime.parse(endOfPeriod!);
        _storeDates['enp2'] = DateTime.parse(enp2!);
        _storeDates['enp3'] = DateTime.parse(enp3!);
        _storeDates['enp4'] = DateTime.parse(enp4!);
        _storeDates['enp5'] = DateTime.parse(enp5!);
        _storeDates['enp6'] = DateTime.parse(enp6!);
        _storeDates['enp7'] = DateTime.parse(enp7!);
        _storeDates['enp8'] = DateTime.parse(enp8!);
        _storeDates['enp9'] = DateTime.parse(enp9!);
        _storeDates['enp10'] = DateTime.parse(enp10!);
        _storeDates['enp11'] = DateTime.parse(enp11!);
        _storeDates['enp12'] = DateTime.parse(enp12!);

        _storeDates['periodLength'] = int.parse(periodLength!);
      });
    }
  }

  bool isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }


  Widget _showCycleInfo() {
    final pregnancyProvider = Provider.of<PregnancyProvider>(context);
    bool isPregnancyActive = pregnancyProvider.isPregnancy;
    bool pregId = pregnancyProvider.isPregId;
    final today = DateTime.now().add(Duration(days: 0));

    if (_storeDates.isEmpty) {
      return _showPhaseTexts(
        count: 'Loading dates...',
        info: '', backGroundColor: Colors.white, textColor: Colors.black,
      );
    }

    if(isPregnancyActive){
      return _showPhaseTexts(
        count: 'Currently tracking pregnancy',
        info: '', backGroundColor: Colors.white, textColor: Colors.black,
      );
    }

    if(_localPreg){
      return _showPhaseTexts(
        count: 'Currently tracking pregnancy',
        info: '', backGroundColor: Colors.white, textColor: Colors.black,
      );
    }

    final startOfPeriod = _storeDates['startOfPeriod'];
    final periodEnd = _storeDates['endOfPeriod'];
    final periodLength = _storeDates['periodLength'];



    if (startOfPeriod == null || periodEnd == null || periodLength == null) {
      return _showPhaseTexts(
        count: 'Click Update Dates...',
        info: '', backGroundColor: Colors.white, textColor: Colors.black,
      );
    }

    bool isFirstPeriod =
        !today.isBefore(startOfPeriod) && !today.isAfter(periodEnd.add(Duration(days: 1)));

    final npm2 = _storeDates['npm2'];
    final enp2 = _storeDates['enp2'];
    bool isSecondPeriod =
        !today.isBefore(npm2) && !today.isAfter(enp2.add(Duration(days: 1)));

    final npm3 = _storeDates['npm3'];
    final enp3 = _storeDates['enp3'];
    bool isThirdPeriod =
        !today.isBefore(npm3) && !today.isAfter(enp3.add(Duration(days: 1)));

    final npm4 = _storeDates['npm4'];
    final enp4 = _storeDates['enp4'];
    bool isFourthPeriod =
        !today.isBefore(npm4) && !today.isAfter(enp4.add(Duration(days: 1)));

    final npm5 = _storeDates['npm5'];
    final enp5 = _storeDates['enp5'];
    bool isFifthPeriod =
        !today.isBefore(npm5) && !today.isAfter(enp5.add(Duration(days: 1)));

    final npm6 = _storeDates['npm6'];
    final enp6 = _storeDates['enp6'];
    bool isSixthPeriod =
        !today.isBefore(npm6) && !today.isAfter(enp6.add(Duration(days: 1)));

    final npm7 = _storeDates['npm7'];
    final enp7 = _storeDates['enp7'];
    bool isSeventhPeriod =
        !today.isBefore(npm7) && !today.isAfter(enp7.add(Duration(days: 1)));

    final npm8 = _storeDates['npm8'];
    final enp8 = _storeDates['enp8'];
    bool isEighthPeriod =
        !today.isBefore(npm8) && !today.isAfter(enp8.add(Duration(days: 1)));

    final npm9 = _storeDates['npm9'];
    final enp9 = _storeDates['enp9'];
    bool isNinthPeriod =
        !today.isBefore(npm9) && !today.isAfter(enp9.add(Duration(days: 1)));

    final npm10 = _storeDates['npm10'];
    final enp10 = _storeDates['enp10'];
    bool isTenthPeriod =
        !today.isBefore(npm10) && !today.isAfter(enp10.add(Duration(days: 1)));

    final npm11 = _storeDates['npm11'];
    final enp11 = _storeDates['enp11'];
    bool isEleventhPeriod =
        !today.isBefore(npm11) && !today.isAfter(enp11.add(Duration(days: 1)));

    final npm12 = _storeDates['npm12'];
    final enp12 = _storeDates['enp12'];
    bool isTwelfthPeriod =
        !today.isBefore(npm12) && !today.isAfter(enp12.add(Duration(days: 1)));

    bool isPeriodWindow =
        isFirstPeriod || isSecondPeriod || isThirdPeriod || isFourthPeriod ||
            isFifthPeriod || isSixthPeriod || isSeventhPeriod || isEighthPeriod ||
            isNinthPeriod || isTenthPeriod || isEleventhPeriod || isTwelfthPeriod;

    int daysBetween(List<DateTime> dates, DateTime today) {
      int? minDiff;

      // Normalize today (remove time)
      final normalizedToday = DateTime(today.year, today.month, today.day);

      for (final date in dates) {
        // Normalize date (remove time)
        final normalizedDate = DateTime(date.year, date.month, date.day);

        final diff = normalizedToday.difference(normalizedDate).inDays;

        if (diff >= 0) {
          if (minDiff == null || diff < minDiff) {
            minDiff = diff;
          }
        }
      }
      return minDiff ?? 0;
    }

    ///DAYS AFTER PERIOD AND BEFORE EARLY OVULATION
// Month 1 - After period ends, before early ovulation
    DateTime earlOvulation1 = _storeDates['earlyOvulation'];
    bool afterPeriodBeforeEo1 = false;
    if (periodEnd != null) {
      afterPeriodBeforeEo1 = !today.isBefore(periodEnd.add(Duration(days: 1))) &&
          !today.isAfter(earlOvulation1.subtract(Duration(days: 1)));
    }

// Month 2
    DateTime eo2 = _storeDates['eo2'];
    bool afterPeriodBeforeEo2 = false;
    if (enp2 != null) {
      afterPeriodBeforeEo2 = !today.isBefore(enp2.add(Duration(days: 1))) &&
          !today.isAfter(eo2.subtract(Duration(days: 1)));
    }

// Month 3
    DateTime eo3 = _storeDates['eo3'];
    bool afterPeriodBeforeEo3 = false;
    if (enp3 != null) {
      afterPeriodBeforeEo3 = !today.isBefore(enp3.add(Duration(days: 1))) &&
          !today.isAfter(eo3.subtract(Duration(days: 1)));
    }

// Month 4
    DateTime eo4 = _storeDates['eo4'];
    bool afterPeriodBeforeEo4 = false;
    if (enp4 != null) {
      afterPeriodBeforeEo4 = !today.isBefore(enp4.add(Duration(days: 1))) &&
          !today.isAfter(eo4.subtract(Duration(days: 1)));
    }

// Month 5
    DateTime eo5 = _storeDates['eo5'];
    bool afterPeriodBeforeEo5 = false;
    if (enp5 != null) {
      afterPeriodBeforeEo5 = !today.isBefore(enp5.add(Duration(days: 1))) &&
          !today.isAfter(eo5.subtract(Duration(days: 1)));
    }

// Month 6
    DateTime eo6 = _storeDates['eo6'];
    bool afterPeriodBeforeEo6 = false;
    if (enp6 != null) {
      afterPeriodBeforeEo6 = !today.isBefore(enp6.add(Duration(days: 1))) &&
          !today.isAfter(eo6.subtract(Duration(days: 1)));
    }

// Month 7
    DateTime eo7 = _storeDates['eo7'];
    bool afterPeriodBeforeEo7 = false;
    if (enp7 != null) {
      afterPeriodBeforeEo7 = !today.isBefore(enp7.add(Duration(days: 1))) &&
          !today.isAfter(eo7.subtract(Duration(days: 1)));
    }

// Month 8
    DateTime eo8 = _storeDates['eo8'];
    bool afterPeriodBeforeEo8 = false;
    if (enp8 != null) {
      afterPeriodBeforeEo8 = !today.isBefore(enp8.add(Duration(days: 1))) &&
          !today.isAfter(eo8.subtract(Duration(days: 1)));
    }

// Month 9
    DateTime eo9 = _storeDates['eo9'];
    bool afterPeriodBeforeEo9 = false;
    if (enp9 != null) {
      afterPeriodBeforeEo9 = !today.isBefore(enp9.add(Duration(days: 1))) &&
          !today.isAfter(eo9.subtract(Duration(days: 1)));
    }

// Month 10
    DateTime eo10 = _storeDates['eo10'];
    bool afterPeriodBeforeEo10 = false;
    if (enp10 != null) {
      afterPeriodBeforeEo10 = !today.isBefore(enp10.add(Duration(days: 1))) &&
          !today.isAfter(eo10.subtract(Duration(days: 1)));
    }

// Month 11
    DateTime eo11 = _storeDates['eo11'];
    bool afterPeriodBeforeEo11 = false;
    if (enp11 != null) {
      afterPeriodBeforeEo11 = !today.isBefore(enp11.add(Duration(days: 1))) &&
          !today.isAfter(eo11.subtract(Duration(days: 1)));
    }

// Month 12
    DateTime eo12 = _storeDates['eo12'];
    bool afterPeriodBeforeEo12 = false;
    if (enp12 != null) {
      afterPeriodBeforeEo12 = !today.isBefore(enp12.add(Duration(days: 1))) &&
          !today.isAfter(eo12.subtract(Duration(days: 1)));
    }

    bool isBetweenPeriodEndAndEo = afterPeriodBeforeEo1 || afterPeriodBeforeEo2 ||
        afterPeriodBeforeEo3 || afterPeriodBeforeEo4 ||
        afterPeriodBeforeEo5 || afterPeriodBeforeEo6 ||
        afterPeriodBeforeEo7 || afterPeriodBeforeEo8 ||
        afterPeriodBeforeEo9 || afterPeriodBeforeEo10 ||
        afterPeriodBeforeEo11 || afterPeriodBeforeEo12;

    ///START OF EARLY OVULATION
    DateTime ovulationDay = _storeDates['peakOvulation'];
    bool isOvulationApproaching1 = !today.isBefore(earlOvulation1.subtract(Duration(days: 2))) && !today.isAfter(ovulationDay);
    DateTime no2 = _storeDates['no2'];
    bool isOvulationApproaching2 = !today.isBefore(eo2.subtract(Duration(days: 2))) && !today.isAfter(no2);
    DateTime no3 = _storeDates['no3'];
    bool isOvulationApproaching3 = !today.isBefore(eo3.subtract(Duration(days: 2))) && !today.isAfter(no3);
    DateTime no4 = _storeDates['no4'];
    bool isOvulationApproaching4 = !today.isBefore(eo4) && !today.isAfter(no4);
    DateTime no5 = _storeDates['no5'];
    bool isOvulationApproaching5 = !today.isBefore(eo5.subtract(Duration(days: 2))) && !today.isAfter(no5);
    DateTime no6 = _storeDates['no6'];
    bool isOvulationApproaching6 = !today.isBefore(eo6.subtract(Duration(days: 2))) && !today.isAfter(no6);
    DateTime no7 = _storeDates['no7'];
    bool isOvulationApproaching7 = !today.isBefore(eo7.subtract(Duration(days: 2))) && !today.isAfter(no7);
    DateTime no8 = _storeDates['no8'];
    bool isOvulationApproaching8 = !today.isBefore(eo8.subtract(Duration(days: 2))) && !today.isAfter(no8);
    DateTime no9 = _storeDates['no9'];
    bool isOvulationApproaching9 = !today.isBefore(eo9.subtract(Duration(days: 2))) && !today.isAfter(no9);
    DateTime no10 = _storeDates['no10'];
    bool isOvulationApproaching10 = !today.isBefore(eo10.subtract(Duration(days: 2))) && !today.isAfter(no10);
    DateTime no11 = _storeDates['no11'];
    bool isOvulationApproaching11 = !today.isBefore(eo11.subtract(Duration(days: 2))) && !today.isAfter(no11);
    DateTime no12 = _storeDates['no12'];
    bool isOvulationApproaching12 = !today.isBefore(eo12.subtract(Duration(days: 2))) && !today.isAfter(no12);

    bool isOvulationApproaching = isOvulationApproaching1||isOvulationApproaching2||isOvulationApproaching3||
        isOvulationApproaching4||isOvulationApproaching5||isOvulationApproaching6||
        isOvulationApproaching7||isOvulationApproaching8||isOvulationApproaching9||
        isOvulationApproaching10||isOvulationApproaching11||isOvulationApproaching12;

    ///OVULATION DAY
    DateTime normalizeDate(DateTime date){
      final normalized = DateTime(date.year,date.month,date.day);
      return normalized;
    }
    DateTime normalizedToday = normalizeDate(today);
    bool isOvulationDay1 = normalizedToday == ovulationDay;
    bool isOvulationDay2 = normalizedToday == no2;
    bool isOvulationDay3 = normalizedToday == no3;
    bool isOvulationDay4 = normalizedToday == no4;
    bool isOvulationDay5 = normalizedToday == no5;
    bool isOvulationDay6 = normalizedToday == no6;
    bool isOvulationDay7 = normalizedToday == no7;
    bool isOvulationDay8 = normalizedToday == no8;
    bool isOvulationDay9 = normalizedToday == no9;
    bool isOvulationDay10 = normalizedToday == no10;
    bool isOvulationDay11 = normalizedToday == no11;
    bool isOvulationDay12 = normalizedToday == no12;
    bool isPeakOvulation = isOvulationDay1||isOvulationDay2||isOvulationDay3||
        isOvulationDay4||isOvulationDay5||isOvulationDay6||isOvulationDay7||isOvulationDay8||
        isOvulationDay9||isOvulationDay10||isOvulationDay11||isOvulationDay12;



    int calculateDaysToDate(List<DateTime>dates, DateTime today){
      int? minDiff;

      // Normalize today (remove time)
      final normalizedToday = DateTime(today.year, today.month, today.day);

      for (final date in dates) {
        // Normalize date (remove time)
        final normalizedDate = DateTime(date.year, date.month, date.day);

        final diff = normalizedDate.difference(normalizedToday).inDays;

        if (diff >= 0) {
          if (minDiff == null || diff < minDiff) {
            minDiff = diff;
          }
        }
      }
      return minDiff ?? 0;
    }

    ///TWO DAYS AFTER OVULATION //ALREADY WORKING
    bool twoDaysAfterOvulation1 = !today.isBefore(ovulationDay) &&
        !today.isAfter(ovulationDay.add(Duration(days: 3)));
    bool twoDaysAfterOvulation2 = !today.isBefore(no2) &&
        !today.isAfter(no2.add(Duration(days: 3)));
    bool twoDaysAfterOvulation3 = !today.isBefore(no3) &&
        !today.isAfter(no3.add(Duration(days: 3)));
    bool twoDaysAfterOvulation4 = !today.isBefore(no4) &&
        !today.isAfter(no4.add(Duration(days: 3)));
    bool twoDaysAfterOvulation5= !today.isBefore(no5) &&
        !today.isAfter(no5.add(Duration(days: 3)));
    bool twoDaysAfterOvulation6 = !today.isBefore(no6) &&
        !today.isAfter(no6.add(Duration(days: 3)));
    bool twoDaysAfterOvulation7 = !today.isBefore(no7) &&
        !today.isAfter(no7.add(Duration(days: 3)));
    bool twoDaysAfterOvulation8 = !today.isBefore(no8) &&
        !today.isAfter(no8.add(Duration(days: 3)));
    bool twoDaysAfterOvulation9 = !today.isBefore(no9) &&
        !today.isAfter(no9.add(Duration(days: 3)));
    bool twoDaysAfterOvulation10 = !today.isBefore(no10) &&
        !today.isAfter(no10.add(Duration(days: 3)));
    bool twoDaysAfterOvulation11 = !today.isBefore(no11) &&
        !today.isAfter(no11.add(Duration(days: 3)));
    bool twoDaysAfterOvulation12 = !today.isBefore(no12) &&
        !today.isAfter(no12.add(Duration(days: 3)));
    bool isTwoDaysAfterOvulation = twoDaysAfterOvulation1||twoDaysAfterOvulation2||
        twoDaysAfterOvulation3||twoDaysAfterOvulation4||twoDaysAfterOvulation5||
        twoDaysAfterOvulation6||twoDaysAfterOvulation7||twoDaysAfterOvulation8||
        twoDaysAfterOvulation9||twoDaysAfterOvulation10||twoDaysAfterOvulation11||
        twoDaysAfterOvulation12;
    ///BEYOND TWO DAYS AFTER OVULATION TO PERIOD DAY //ALREADY WORKING
    bool beyondTwoDaysAfterOvulation1 = !today.isBefore(ovulationDay.add(Duration(days: 2))) &&
    !today.isAfter(startOfPeriod);
    bool beyondTwoDaysAfterOvulation2 = !today.isBefore(no2.add(Duration(days: 2))) &&
        !today.isAfter(npm2);
    bool beyondTwoDaysAfterOvulation3 = !today.isBefore(no3.add(Duration(days: 2))) &&
        !today.isAfter(npm3);
    bool beyondTwoDaysAfterOvulation4 = !today.isBefore(no4.add(Duration(days: 2))) &&
        !today.isAfter(npm4);
    bool beyondTwoDaysAfterOvulation5 = !today.isBefore(no5.add(Duration(days: 2))) &&
        !today.isAfter(npm5);
    bool beyondTwoDaysAfterOvulation6 = !today.isBefore(no6.add(Duration(days: 2))) &&
        !today.isAfter(npm6);
    bool beyondTwoDaysAfterOvulation7 = !today.isBefore(no7.add(Duration(days: 2))) &&
        !today.isAfter(npm7);
    bool beyondTwoDaysAfterOvulation8 = !today.isBefore(no8.add(Duration(days: 2))) &&
        !today.isAfter(npm8);
    bool beyondTwoDaysAfterOvulation9 = !today.isBefore(no9.add(Duration(days: 2))) &&
        !today.isAfter(npm9);
    bool beyondTwoDaysAfterOvulation10 = !today.isBefore(no10.add(Duration(days: 2))) &&
        !today.isAfter(npm10);
    bool beyondTwoDaysAfterOvulation11 = !today.isBefore(no11.add(Duration(days: 2))) &&
        !today.isAfter(npm11);
    bool beyondTwoDaysAfterOvulation12 = !today.isBefore(no12.add(Duration(days: 2))) &&
        !today.isAfter(npm12);
    bool beyondTwoDaysAfterOvulation = beyondTwoDaysAfterOvulation1||beyondTwoDaysAfterOvulation2||
        beyondTwoDaysAfterOvulation3||beyondTwoDaysAfterOvulation4||beyondTwoDaysAfterOvulation5||
        beyondTwoDaysAfterOvulation6||beyondTwoDaysAfterOvulation7||beyondTwoDaysAfterOvulation8||
        beyondTwoDaysAfterOvulation9||beyondTwoDaysAfterOvulation10||beyondTwoDaysAfterOvulation11||
        beyondTwoDaysAfterOvulation12 ;

    if (isPeriodWindow) {
      final dayNumber = daysBetween(
        [
          startOfPeriod, npm2, npm3, npm4, npm5, npm6,
          npm7, npm8, npm9, npm10, npm11, npm12
        ].whereType<DateTime>().toList(),
        today,
      ) + 1;

      return _showPhaseTexts(
        count: 'Period Day $dayNumber of $periodLength',
        info: '', backGroundColor: Colors.pink, textColor: Colors.white,
      );

    }else if (isBetweenPeriodEndAndEo) {
      final daysToNextPeriod = calculateDaysToDate([
        startOfPeriod, npm2, npm3, npm4, npm5, npm6,
        npm7, npm8, npm9, npm10, npm11, npm12
      ], today);
      return _showPhaseTexts(
          count: 'Period is in $daysToNextPeriod days',
          info: 'Low chance of getting pregnant',
          backGroundColor: Colors.white, textColor: Colors.black);
    }else if(isOvulationApproaching){
      final int daysToOvulation = calculateDaysToDate(
          [ovulationDay,no2,no3,no4,no5,no6,no7,no8,no9,no10,no11,no12],
          today);
      return _showPhaseTexts(
          count: '$daysToOvulation Days to ovulation',
          info: 'High chance of getting pregnant',
          backGroundColor: Colors.teal.shade800,
          textColor: Colors.white);
    }else if(isPeakOvulation){
      return _showPhaseTexts(count: 'Ovulation Day', info: 'High chance of getting pregnant',
          backGroundColor: Colors.teal.shade900,
          textColor: Colors.white);
    }else if(isTwoDaysAfterOvulation){
      final daysToNextPeriod = calculateDaysToDate(
          [startOfPeriod,npm2,npm3,npm4,npm5,npm6,npm7,npm8,npm9,npm10,npm11,npm12],
          today);
      return _showPhaseTexts(
          count: 'Period is in $daysToNextPeriod days',
          info: 'High chance of getting pregnant',
          backGroundColor: Colors.teal.shade800, textColor: Colors.white);
    }else if(beyondTwoDaysAfterOvulation){
      final daysToPeriod = calculateDaysToDate([
        startOfPeriod,npm2,npm3,npm4,npm5,npm6,npm7,npm8,npm9,npm10,npm11,npm12
      ], today);
      return _showPhaseTexts(
          count: 'Period in $daysToPeriod days',
          info: 'Low chance of getting pregnant',
          backGroundColor: Colors.white, textColor: Colors.black);
    }
    else{
      final daysToNextPeriod = calculateDaysToDate([
        startOfPeriod, npm2, npm3, npm4, npm5, npm6,
        npm7, npm8, npm9, npm10, npm11, npm12
      ], today);
      return _showPhaseTexts(
          count: 'Period is in $daysToNextPeriod days',
          info: 'Low chance of getting pregnant',
          backGroundColor: Colors.white, textColor: Colors.black);
    }
  }


  Widget _showPhaseTexts({
    required String count,
    required String info,
    required Color backGroundColor,
    required Color textColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: backGroundColor,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _rowItem(
            icon: Icons.calendar_today,
            text: count,
            textColor: textColor,
          ),
          if (info.isNotEmpty) ...[
            const SizedBox(height: 4),
            _rowItem(
              icon: Icons.info_outline,
              text: info,
              textColor: textColor.withOpacity(0.9),
            ),
          ],
        ],
      ),
    );
  }

  Widget _rowItem({
    required IconData icon,
    required String text,
    required Color textColor,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: 13,
          color: textColor.withOpacity(0.8),
        ),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            text,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: textColor,
              fontSize: 13,
              height: 1.2,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  void _showMessage({required String message, required Color color}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: color),
    );
  }

  final List<Widget> _pages = [
    Home(),
    Partner(),
    Track(),
    Calculator(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => UserDates()),
          );
        },
        backgroundColor: Colors.white,
        elevation: 0,
        child: Container(
          width: 65,
          height: 65,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [
                const Color(0xFF3A1C71), // lighter top
                backgroundColor
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              //bottom shadow (depth)
              BoxShadow(
                color: Colors.black.withOpacity(0.35),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),

              // top highlight (light hitting coin)
              BoxShadow(
                color: Colors.white.withOpacity(0.15),
                blurRadius: 6,
                offset: const Offset(-2, -2),
              ),
            ],
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              //inner shine (coin reflection)
              Positioned(
                top: 8,
                left: 10,
                right: 10,
                child: Container(
                  height: 12,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: LinearGradient(
                      colors: [
                        Colors.white.withOpacity(0.25),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),

              // content
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text(
                    'Update',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Dates',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      backgroundColor: backgroundColor,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(130),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(10, 12, 16, 8),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: [
                      Color(0xFF6A0DAD),
                      Color(0xFF1A0A2E),
                    ]),
                    shape: BoxShape.rectangle,
                      border: Border.all(
                        color: Colors.white,
                        width: 2,
                      ),
                    borderRadius: BorderRadius.circular(12)
                  ),
                  child: IconButton(
                      onPressed: (){
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context) => Calendar())
                        );
                      },
                      icon: Icon(Icons.calendar_month,
                        color: Colors.white,
                        size: 30,
                      )
                  ),
                ),
                SizedBox(width: 12,),
                Flexible(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.vertical,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            Text(
                              'Welcome back',
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.9),
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(width: 4),
                            _showUserName(),
                          ],
                        ),
                        SizedBox(height: 2,),
                        _showCycleInfo(),
                      ],
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      colors: [
                        Colors.white.withOpacity(0.3),
                        Colors.white.withOpacity(0.1),
                      ],
                    ),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.white,
                      width: 2,
                    ),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(colors: [
                        Color(0xFF6A0DAD),
                        Color(0xFF1A0A2E),
                      ])
                    ),
                    child: CircleAvatar(
                      radius: 24,
                      backgroundColor: Colors.transparent,
                      child: IconButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => Profile()),
                          );
                        },
                        icon: const Icon(
                          Icons.person,
                          color: Colors.white,
                          size: 24,
                        ),
                        padding: EdgeInsets.zero,
                      ),
                    ),
                  )
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [Color(0xFF6A0DAD),
            Color(0xFF1A0A2E),]),
          boxShadow: [
            BoxShadow(
              //color: Colors.purple.withOpacity(0.3),
              blurRadius: 20,
              offset: const Offset(0, -5),
              spreadRadius: 0,
            ),
          ],
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: const Color(0xFF3813C2).withOpacity(0.9),
          elevation: 0,
          items: [
            BottomNavigationBarItem(
              icon: Icon(
                Icons.calendar_month,
                size: _selectedIndex == 0 ? 28 : 24,
              ),
              label: 'Period',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                Icons.favorite,
                color: Colors.red,
                size: _selectedIndex == 1 ? 28 : 24,
              ),
              label: 'Partner',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                Icons.pregnant_woman_outlined,
                size: _selectedIndex == 2 ? 28 : 24,
              ),
              label: 'Pregnancy',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                Icons.calculate,
                size: _selectedIndex == 3 ? 28 : 24,
              ),
              label: 'Calculator',
            ),
          ],
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white.withOpacity(0.5),
          selectedFontSize: 12,
          unselectedFontSize: 11,
          currentIndex: _selectedIndex,
          onTap: _onTappedItem,
          showSelectedLabels: true,
          showUnselectedLabels: true,
        ),
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        transitionBuilder: (Widget child, Animation<double> animation) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
        child: _pages[_selectedIndex],
      ),
    );
  }

  // Corrected username display with proper Future handling
  Widget _showUserName() {
    if (_userProfile == null) {
      return const Text(
        'User',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w700,
          fontSize: 18,
        ),
      );
    }
    return Text(
      _userProfile!.userName.toLowerCase(),
      style: const TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.w700,
        fontSize: 18,
      ),
    );
  }
}
