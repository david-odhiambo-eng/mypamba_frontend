import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mypamba/constants/color_consts.dart';
import 'package:mypamba/dates/check_user.dart';
import 'package:mypamba/periodState/get_period_state.dart';

import '../constants/image_paths.dart';
import '../dates/get_date_id.dart';
import '../dates/retrieve_dates.dart';
import '../pregnancy/retrieve_due_date.dart';
import '../sharedPreference/dates_prefs.dart';
import '../sharedPreference/pregnancy_prefs.dart';
import '../sharedPreference/shared_prefs.dart';
import 'insight_container.dart';
class PartnerView extends StatefulWidget {
  const PartnerView({super.key});

  @override
  State<PartnerView> createState() => _PartnerViewState();
}

class _PartnerViewState extends State<PartnerView> {
  final Map<String, dynamic> _storeDates = {};
  late final TextEditingController _userIdController = TextEditingController();
  bool _isDatesRetrieved = false;
  bool _isLoading = false;
  bool _isPregActive = false;
  bool _isPeriodActive = false;

  final Map<String, dynamic>_pregnancyUiElementsMap = {};
  final List<int> _futureDates = [0];
  late DateTime today;

  //getting user id
  Future<String?> _getUserId() => getUserId();
  Future<String?> _getPregId() => getUserPregId();
  Future<String?> _getStartDate() => getPregStartDate();
  Future<String?> _getDueDate() => getDueDate();

  //checking pregnancy/period state

  void _loadPeriodOrPregData()async{
    final state = await getPeriodState(userId: _userIdController.text);
    if(state.status == 'active'){
      _retrieveServerDates();
      setState(() {
        _isPeriodActive = true;
      });
    }else if(state.status == 'empty'){
      setState(() {
        _isPregActive = true;
      });
    }else{}

  }


  @override
  void initState(){
    super.initState();
    _loadPeriodOrPregData();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// HEADER
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Welcome Back',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'Track her cycle insights easily',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                  //SizedBox(width: 30,),
                  profileAvatar(context)
                ],
              ),

              const SizedBox(height: 25),

              /// INPUT CARD
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: TextField(
                  controller: _userIdController,
                  style: const TextStyle(fontSize: 14),
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: 'Paste partner code here',
                    suffixIcon: Container(
                      margin: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.purple,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.send, color: Colors.white),
                        onPressed: () async {
                          _loadPeriodOrPregData();
                        },
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              ///CYCLE DISPLAY
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 400),
                child: _isPeriodActive
                    ? _showCycleInfo() : _isPregActive ? _showPregnancyInfo()
                    : Container(
                  height: 180,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'Her cycle will show here',
                    style: TextStyle(color: Colors.white70),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              ///INSIGHTS TITLE
              const Text(
                'INSIGHTS',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),

              const SizedBox(height: 15),

              ///INSIGHTS LIST
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  border: Border.all(color: Colors.white,width: 1),
                  borderRadius: BorderRadius.circular(12)
                ),
                child: Padding(padding: EdgeInsets.all(12),
                  child: SizedBox(
                    height: 130,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        insightContainers(
                          color1: Colors.blue,
                          color2: Colors.pink,
                          icon: Icons.favorite_border,
                          text: 'Sex',
                        ),
                        const SizedBox(width: 12),
                        insightContainers(
                          color1: Colors.purple,
                          color2: Colors.orange,
                          icon: Icons.medical_services,
                          text: 'Reproductive Health',
                        ),
                        const SizedBox(width: 12),
                        insightContainers(
                          color1: Colors.white,
                          color2: Colors.green,
                          icon: Icons.local_hospital,
                          text: 'Orgasm & Pleasure',
                        ),
                        const SizedBox(width: 12),
                        insightContainers(
                          color1: Colors.white,
                          color2: Colors.green,
                          icon: Icons.message,
                          text: 'Sex Worries',
                        ),
                      ],
                    ),
                  ),
                )
              ),

              const SizedBox(height: 30),

              ///SETTINGS BUTTON
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                    elevation: 4,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.settings, color: Colors.white),
                      SizedBox(width: 10),
                      Text(
                        'Settings',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _showCycleInfo() {
    // _storeDates.forEach((key, value) {
    //   print('Map Data: $key: $value : Map Data');
    // });

    final today = DateTime.now().add(Duration(days: 0));

    if (_storeDates.isEmpty) {
      return _showPhaseMessage(
          count: 'Access not enabled yet...',
          info: '', backGroundColor: Colors.white, textColor: Colors.black,
          imagePath:''
      );
    }

    final startOfPeriod = _storeDates['startOfPeriod'];
    final periodEnd = _storeDates['endOfPeriod'];
    final periodLength = _storeDates['periodLength'];



    if (startOfPeriod == null || periodEnd == null || periodLength == null) {
      return _showPhaseMessage(
          count: 'Loading cycle...',
          info: '', backGroundColor: Colors.white, textColor: Colors.black,
          imagePath:''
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

      return _showPhaseMessage(
          count: 'Day $dayNumber of her period',
          info: 'Be gentle with her',
          backGroundColor: Colors.pink, textColor: Colors.white,
          imagePath:'assets/images/pad.png'
      );

    }else if (isBetweenPeriodEndAndEo) {
      final daysToNextPeriod = calculateDaysToDate([
        startOfPeriod, npm2, npm3, npm4, npm5, npm6,
        npm7, npm8, npm9, npm10, npm11, npm12
      ], today);
      return _showPhaseMessage(
          count: 'Her Period is in $daysToNextPeriod days',
          info: 'Low chance of getting pregnant',
          backGroundColor: Colors.white,
          textColor: Colors.black, imagePath:'assets/images/ovulation.png');
    }else if(isOvulationApproaching){
      final int daysToOvulation = calculateDaysToDate(
          [ovulationDay,no2,no3,no4,no5,no6,no7,no8,no9,no10,no11,no12],
          today);
      return _showPhaseMessage(
          count: 'Her ovulation is in $daysToOvulation Days',
          info: 'High chance of getting pregnant',
          backGroundColor: Colors.teal.shade800,
          textColor: Colors.white, imagePath:'assets/images/ovulation.png');
    }else if(isPeakOvulation){
      return _showPhaseMessage(count: 'She might be Ovulating today', info: 'High chance of getting pregnant',
          backGroundColor: Colors.teal.shade900,
          textColor: Colors.white, imagePath:'assets/images/ovulation.png');
    }else if(isTwoDaysAfterOvulation){
      final daysToNextPeriod = calculateDaysToDate(
          [startOfPeriod,npm2,npm3,npm4,npm5,npm6,npm7,npm8,npm9,npm10,npm11,npm12],
          today);
      return _showPhaseMessage(
          count: 'Her Period is in $daysToNextPeriod days',
          info: 'High chance of getting pregnant',
          backGroundColor: Colors.teal.shade800,
          textColor: Colors.white, imagePath:'assets/images/pad.png');
    }else if(beyondTwoDaysAfterOvulation){
      final daysToPeriod = calculateDaysToDate([
        startOfPeriod,npm2,npm3,npm4,npm5,npm6,npm7,npm8,npm9,npm10,npm11,npm12
      ], today);
      return _showPhaseMessage(
          count: 'Her Period is in $daysToPeriod days',
          info: 'Low chance of getting pregnant',
          backGroundColor: Colors.white,
          textColor: Colors.black,
          imagePath:'assets/images/pad.png'
      );
    }
    else{
      final daysToNextPeriod = calculateDaysToDate([
        startOfPeriod, npm2, npm3, npm4, npm5, npm6,
        npm7, npm8, npm9, npm10, npm11, npm12
      ], today);
      return _showPhaseMessage(
          count: 'Her Period is in $daysToNextPeriod days',
          info: 'Low chance of getting pregnant',
          backGroundColor: Colors.white, textColor: Colors.black,
          imagePath: 'assets/images/pad.png'
      );
    }
  }

  //showing text for various phases:
  Widget _showPhaseMessage({
    required String count,
    required String info,
    required Color backGroundColor,
    required Color textColor,
    required String imagePath,
  }) {
    if(_isLoading){
      return Container(
        height: 420,
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: backGroundColor,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.12),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// TOP IMAGE
            Center(
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.purple.withOpacity(0.15),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.purple,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.25),
                        blurRadius: 12,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: CircleAvatar(
                    radius: 65,
                    backgroundColor: Colors.transparent,
                    child: ClipOval(
                        child: imagePath.isNotEmpty ?
                        Image.asset(
                          imagePath,
                          fit: BoxFit.cover,
                        ):
                        Text('...', style: TextStyle(fontSize: 30, color: Colors.black),)
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),

            /// MAIN TEXT
            Text(
              count,
              style: TextStyle(
                color: textColor,
                fontSize: 20,
                fontWeight: FontWeight.bold,
                height: 1.3,
              ),
            ),

            const SizedBox(height: 10),

            /// INFO TEXT
            if (info.isNotEmpty)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.info_outline,
                    size: 18,
                    color: textColor.withOpacity(0.7),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      info,
                      style: TextStyle(
                        color: textColor.withOpacity(0.9),
                        fontSize: 14,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),

            const Spacer(),
            /// SUBTLE FOOTER
            Row(
              children: [
                Icon(
                  Icons.favorite,
                  size: 14,
                  color: textColor.withOpacity(0.4),
                ),
                const SizedBox(width: 6),
                Text(
                  'Cycle Insight',
                  style: TextStyle(
                    color: textColor.withOpacity(0.5),
                    fontSize: 12,
                  ),
                ),
              ],
            )
          ],
        ),
      );
    }else{
      return CircularProgressIndicator();
    }


  }

  //pregnancy UI elements
  List<dynamic> _pregnancyUiElements({
    required DateTime firstDayOfLastPeriod,
    required DateTime dueDate,
  }){
    setState(() {
      today = DateTime.now().add(Duration(days: _futureDates.last));
    });
    final int currentPregnancyDay = today.difference(firstDayOfLastPeriod).inDays;
    final int daysToGo = dueDate.difference(today).inDays;
    final int currentWeek = (today.difference(firstDayOfLastPeriod).inDays) ~/ 7;
    final double percentageCovered = (currentPregnancyDay / 280) * 100;
    final double percentageRemaining = (100 - percentageCovered);
    return [
      currentPregnancyDay,
      daysToGo,
      currentWeek,
      percentageCovered,
      percentageRemaining,
      dueDate
    ];
  }

  //retrieve due dates
  void _retrieveDueDate()async{
    final pregId = await _getPregId();
    final userId = await _getUserId();
    if(pregId == null){
      try{
        final response = await retrieveDueDate(userId: userId!);
        deleteAllDateRecords();
        if(response.success){
          final List<dynamic> pregnancyDates = _pregnancyUiElements(
              firstDayOfLastPeriod: DateTime.parse(response.startDate),
              dueDate: DateTime.parse(response.dueDate)
          );
          setState(() {
            _pregnancyUiElementsMap['currentPregnancyDate'] = pregnancyDates[0];
            _pregnancyUiElementsMap['daysToGo'] = pregnancyDates[1];
            _pregnancyUiElementsMap['currentWeek'] = pregnancyDates[2];
            _pregnancyUiElementsMap['percentageCovered'] = pregnancyDates[3];
            _pregnancyUiElementsMap['percentageRemaining'] = pregnancyDates[4];
            _pregnancyUiElementsMap['dueDate'] = pregnancyDates[5];
          });
        }else{
          _showMessage(
              message: 'An error has occurred', color: Colors.red);
        }
      }catch(e){
        _showMessage(
            message: 'loading...', color: Colors.green);
      }
    }else{
      final startDate = await _getStartDate();
      final dueDate = await _getDueDate();
      final List<dynamic> pregnancyDates = _pregnancyUiElements(
          firstDayOfLastPeriod: DateTime.parse(startDate!),
          dueDate: DateTime.parse(dueDate!)
      );
      setState(() {
        _pregnancyUiElementsMap['currentPregnancyDate'] = pregnancyDates[0];
        _pregnancyUiElementsMap['daysToGo'] = pregnancyDates[1];
        _pregnancyUiElementsMap['currentWeek'] = pregnancyDates[2];
        _pregnancyUiElementsMap['percentageCovered'] = pregnancyDates[3];
        _pregnancyUiElementsMap['percentageRemaining'] = pregnancyDates[4];
        _pregnancyUiElementsMap['dueDate'] = pregnancyDates[5];
      });
    }
  }


  //retrieving dates:
  Future<void> _retrieveServerDates() async {

    String userId = _userIdController.text;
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


  }

  //image path function
  String? _returnWeeklyImagePath({required int currentWeek}) {
    if (currentWeek < 1 || currentWeek > 40) {
      return imagePaths[0];
    }
    return imagePaths[currentWeek - 1];
  }


  void _showMessage({required String message, required Color color}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: color),
    );
  }

  //pregnancy UI elements
  Widget _showPregnancyInfo() {
    final double percentageCovered =
    (_pregnancyUiElementsMap['percentageCovered'] as double);
    final int currentWeek = _pregnancyUiElementsMap['currentWeek'] as int;
    final int currentDay = _pregnancyUiElementsMap['currentPregnancyDate'] as int;
    final int daysToGo = _pregnancyUiElementsMap['daysToGo'] as int;
    final DateTime dueDate = _pregnancyUiElementsMap['dueDate'] as DateTime;

    const textColor = Colors.white;
    const subtleColor = Color(0xFFD4B8F0);

    return SingleChildScrollView(
        child: Padding(padding: EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Current date
              Text(
                DateFormat.yMMMEd().format(today),
                style: const TextStyle(
                  fontSize: 13,
                  color: subtleColor,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 6),

              // Due date label
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.white.withOpacity(0.1),
                    child: IconButton(
                      onPressed: () async {
                        final int last = _futureDates.last;
                        final startDate = await _getStartDate();
                        final simulatedToday = DateTime.now().add(Duration(days: last));
                        final wouldBe = simulatedToday.subtract(Duration(days: 7));
                        if (wouldBe.isAfter(DateTime.parse(startDate!))) {
                          setState(() {
                            _futureDates.add(last - 7);
                          });
                          _retrieveDueDate();
                        }
                      },
                      icon: Icon(Icons.arrow_back_ios_new_outlined, color: Colors.white, size: 16),
                    ),
                  ),
                  const Expanded(
                    child: Text(
                      'YOUR BABY IS DUE ON',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 11, color: subtleColor, letterSpacing: 1.5),
                    ),
                  ),
                  CircleAvatar(
                    backgroundColor: Colors.white.withOpacity(0.1),
                    child: IconButton(
                      onPressed: () async {
                        final int last = _futureDates.last;
                        final dueDate = await _getDueDate();
                        final simulatedToday = DateTime.now().add(Duration(days: last));
                        final wouldBe = simulatedToday.add(Duration(days: 7));
                        if (wouldBe.isBefore(DateTime.parse(dueDate!))) {
                          setState(() {
                            _futureDates.add(last + 7);
                          });
                          _retrieveDueDate();
                        }
                      },
                      icon: Icon(Icons.arrow_forward_ios_rounded, color: Colors.white, size: 16),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),

              // Due date value
              Text(
                DateFormat.yMMMEd().format(dueDate),
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w500,
                  color: textColor,
                ),
              ),
              const SizedBox(height: 20),

              // Weekly image
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: AspectRatio(
                  aspectRatio: 4 / 3,
                  child: Image.asset(
                    _returnWeeklyImagePath(currentWeek: currentWeek)!,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Day / week summary
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: const TextStyle(fontSize: 15, color: subtleColor, height: 1.6),
                  children: [
                    const TextSpan(text: 'Day '),
                    TextSpan(
                      text: '$currentDay',
                      style: const TextStyle(
                          color: textColor,
                          fontWeight: FontWeight.w500,
                          fontSize: 16),
                    ),
                    const TextSpan(text: '  ·  Week '),
                    TextSpan(
                      text: '$currentWeek',
                      style: const TextStyle(
                          color: textColor,
                          fontWeight: FontWeight.w500,
                          fontSize: 16),
                    ),
                    const TextSpan(text: ' of your pregnancy journey'),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Progress section
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.25),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text('Journey progress',
                            style: TextStyle(fontSize: 12, color: subtleColor)),
                        Text('Days remaining',
                            style: TextStyle(fontSize: 12, color: subtleColor)),
                      ],
                    ),
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(99),
                      child: LinearProgressIndicator(
                        value: percentageCovered / 100.0,
                        minHeight: 10,
                        backgroundColor: Colors.white.withOpacity(0.15),
                        valueColor: const AlwaysStoppedAnimation<Color>(
                            Color(0xFF4CAF50)),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${percentageCovered.toStringAsFixed(1)}%',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF8BE08B),
                          ),
                        ),
                        Text(
                          '$daysToGo days to go',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: textColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        )
    );
  }
}