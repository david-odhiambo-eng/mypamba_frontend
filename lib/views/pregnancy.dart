import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mypamba/periodState/update_period_state.dart';
import 'package:mypamba/pregnancy/create_pregnancy.dart';
import 'package:mypamba/pregnancy/delete_pregnancy.dart';
import 'package:mypamba/pregnancy/retrieve_due_date.dart';
import 'package:mypamba/pregnancyState/create_preg_state.dart';
import 'package:mypamba/sharedPreference/pregnancy_prefs.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';

import '../constants/color_consts.dart';
import '../constants/image_paths.dart';
import '../provider/pregnancy_provider.dart';
import '../sharedPreference/shared_prefs.dart';

class Track extends StatefulWidget {
  const Track({super.key});

  @override
  State<Track> createState() => _TrackState();
}

class _TrackState extends State<Track> {
  @override
  void initState(){
    super.initState();
    _enablePregnancyMode();
    _loadPregnancyDates();
  }
  late DateTime _focusedDay = DateTime.now();
  final DateTime _firstDate = DateTime(2000, 01, 10);
  final DateTime _lastDate = DateTime(2100, 01, 01);
  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime? _selectedDay;
  bool _isConceptionDateMethod = false;
  bool _isIvfMethod = false;
  bool _isPeriodMethod = false;
  bool _isDatesSaving = false;
  bool _isPregnancyLoaded = false;
  late DateTime today;
  late bool isPregnancy = Provider.of<PregnancyProvider>(context).isPregnancy;
  final TextEditingController _periodController = TextEditingController();
  final TextEditingController _ivfController = TextEditingController();
  String defaultValue = 'First Day of your last period';
  List<String> dropDownValues = [
    'First Day of your last period',
    'Conception Date Method',
    'IVF Transfer Date Method'
  ];

  final Map<String, dynamic>_pregnancyUiElementsMap = {};
  final List<int> _futureDates = [0];

  //getting user id
  Future<String?> _getUserId() => getUserId();
  //getting pregnancy id
  Future<String?> _getPregId() => getUserPregId();
  Future<String?> _getStartDate() => getPregStartDate();
  Future<String?> _getDueDate() => getDueDate();

  //calculating due date using period date method
  DateTime _calculateDueDateWithPeriod({
    required DateTime firstDayOfLastPeriod
}){
    DateTime dueDate = firstDayOfLastPeriod.add(Duration(days: 280));
    return dueDate;
  }

  //calculating due date using conception date method
  DateTime _calculateDueDateWithConception({
    required DateTime firstDayOfLastPeriod
  }){
    DateTime dueDate = firstDayOfLastPeriod.add(Duration(days: 266));
    return dueDate;
  }

  //calculating due date using IVF date method
  DateTime _calculateDueDateWithIVF({
    required DateTime transferDate,
    required int embryoAge
  }){
    DateTime dueDate = transferDate.add(Duration(days: (266 - embryoAge)));
    return dueDate;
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

  //enable pregnancy mode
  void _enablePregnancyMode(){
    setState(() {
      isPregnancy = true;
    });
  }

  //loading pregnancy dates from server
  Future<void> _loadPregnancyDates()async{
    final userId = await _getUserId();
    final pregId = await _getPregId();
    if(pregId == null){
      try{
        final response = await retrieveDueDate(userId: userId!);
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
            _isPregnancyLoaded = true;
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
        _isPregnancyLoaded = true;
      });
    }
  }


  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'CALCULATE DATE BASED ON',
                      style: TextStyle(
                        color: Colors.white54,
                        fontSize: 11,
                        letterSpacing: 1.0,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.15),
                        ),
                      ),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 4),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: defaultValue,
                          isExpanded: true,
                          dropdownColor: const Color(0xFF2A1B3D),
                          icon: const Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: Colors.white60,
                          ),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                          ),
                          items: dropDownValues.map((String item) {
                            return DropdownMenuItem<String>(
                              value: item,
                              child: GestureDetector(
                                onTap: ()async{
                                  setState(() {
                                    _isPeriodMethod = true;
                                    _isIvfMethod = false;
                                    _isConceptionDateMethod = false;
                                  });
                                  if(item.contains('First Day of your last period')){
                                    _captureLastPeriodValues(
                                        controller: _periodController,
                                        dayDescription: 'How long does your period cycle last?',
                                        hint: 'Between 20 - 35',
                                        onTap: () async{
                                          setState(() {
                                            _isDatesSaving = true;
                                          });
                                          final userId = await _getUserId();
                                          late bool isPregId = Provider.of<PregnancyProvider>(context).isPregId;
                                          final dueDate = _calculateDueDateWithPeriod(
                                              firstDayOfLastPeriod: _selectedDay!
                                          );
                                          try{
                                            //await deletePregnancy(userId: userId!);
                                            final response = await createPregnancyRecord(
                                                userId: userId!,
                                                startDate: _selectedDay!,
                                                dueDate: dueDate
                                            );
                                            if(response.isSuccess){
                                              _showMessage(
                                                  message: 'Details added successfully',
                                                  color: Colors.green);
                                              Navigator.of(context).pop();
                                              deleteAllPregnancyData();
                                              _loadPregnancyDates();
                                              setState(() {
                                                isPregId = true;
                                              });
                                              //await createPregState(userId: userId, status: 'active');
                                              //await updatePeriodState(userId: userId, status: 'empty');
                                            }else{
                                              _showMessage(
                                                  message: 'An error has occurred',
                                                  color: Colors.red);
                                            }
                                          }catch(e){
                                            _showMessage(
                                                message: '$e',
                                                color: Colors.red);
                                          }finally{
                                            setState(() {
                                              _isDatesSaving = false;
                                            });
                                          }
                                        }
                                    );
                                  }else if(item.contains('Conception Date Method')){
                                    setState(() {
                                      _isConceptionDateMethod = true;
                                      _isPeriodMethod = false;
                                      _isIvfMethod = false;
                                    });
                                    _captureLastPeriodValues(
                                        dayDescription: '',
                                        hint: '', controller:null,
                                        onTap: () async{
                                          final userId = await _getUserId();
                                          final dueDate = _calculateDueDateWithConception(
                                              firstDayOfLastPeriod: _selectedDay!
                                          );
                                          try{
                                            //await deletePregnancy(userId: userId!);
                                            final response = await createPregnancyRecord(
                                                userId: userId!,
                                                startDate: _selectedDay!,
                                                dueDate: dueDate
                                            );
                                            if(response.isSuccess){
                                              _showMessage(
                                                  message: 'Details added successfully',
                                                  color: Colors.green);
                                              Navigator.of(context).pop();
                                              deleteAllPregnancyData();
                                              _loadPregnancyDates();
                                            }else{
                                              _showMessage(
                                                  message: 'An error has occurred',
                                                  color: Colors.red);
                                            }
                                          }catch(e){
                                            _showMessage(
                                                message: '$e',
                                                color: Colors.red);
                                          }finally{
                                            setState(() {
                                              _isDatesSaving = false;
                                            });
                                          }
                                        }
                                    );

                                  }else{
                                    setState(() {
                                      _isConceptionDateMethod = false;
                                      _isPeriodMethod = false;
                                      _isIvfMethod = false;
                                    });
                                    setState(() {
                                      _isIvfMethod = true;
                                    });
                                    _captureLastPeriodValues(
                                        controller: _ivfController,
                                        dayDescription: 'Enter embryo age',
                                        hint: 'eg 3,5, or 6 days',
                                        onTap: () async{
                                          final value = int.tryParse(_ivfController.text);

                                          if (value == null || (value != 3 && value != 5 && value != 6)) {
                                            _showMessage(message: 'Enter 3, 5 or 6', color: Colors.red);
                                          } else {
                                            final userId = await _getUserId();
                                            final dueDate = _calculateDueDateWithIVF(
                                              transferDate: _selectedDay!,
                                              embryoAge: value,
                                            );

                                            try {
                                              //await deletePregnancy(userId: userId!);
                                              final response = await createPregnancyRecord(
                                                userId: userId!,
                                                startDate: _selectedDay!,
                                                dueDate: dueDate,
                                              );

                                              if (response.isSuccess) {
                                                _showMessage(
                                                  message: 'Details added successfully',
                                                  color: Colors.green,
                                                );
                                                Navigator.of(context).pop();
                                                deleteAllPregnancyData();
                                                _loadPregnancyDates();
                                              } else {
                                                _showMessage(
                                                  message: 'An error has occurred',
                                                  color: Colors.red,
                                                );
                                              }
                                            } catch (e) {
                                              _showMessage(
                                                message: '$e',
                                                color: Colors.red,
                                              );
                                            } finally {
                                              setState(() {
                                                _isDatesSaving = false;
                                              });
                                            }
                                          }

                                        }
                                    );
                                  }
                                },
                                child: Text(item),
                              ),
                            );
                          }).toList(),
                          onChanged: (String? selectedValue) {
                            setState(() {
                              defaultValue = selectedValue!;
                            });
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10,),
              _isPregnancyLoaded ? _showPregnancyInfo() :
              Padding(padding: EdgeInsets.only(top: 150),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Stack(
                    children: [
                      // Decorative blurred circle top-right
                      Positioned(
                        top: -30,
                        right: -30,
                        child: Container(
                          width: 130,
                          height: 130,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withOpacity(0.05),
                          ),
                        ),
                      ),
                      // Decorative blurred circle bottom-left
                      Positioned(
                        bottom: -20,
                        left: -20,
                        child: Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withOpacity(0.04),
                          ),
                        ),
                      ),

                      // Main content
                      Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Icon container
                            Container(
                              width: 72,
                              height: 72,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white.withOpacity(0.1),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.2),
                                  width: 1.5,
                                ),
                              ),
                              child: const Icon(
                                Icons.child_friendly_outlined,
                                color: Colors.white70,
                                size: 34,
                              ),
                            ),
                            const SizedBox(height: 16),

                            // Title
                            const Text(
                              'No Pregnancy Data Yet',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 17,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.3,
                              ),
                            ),
                            const SizedBox(height: 8),

                            // Subtitle
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 32),
                              child: Text(
                                'Select a calculation method above\nto get started',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.55),
                                  fontSize: 13,
                                  height: 1.5,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  //image path function
  String? _returnWeeklyImagePath({required int currentWeek}) {
    if (currentWeek < 1 || currentWeek > 40) {
      return imagePaths[0];
    }
    return imagePaths[currentWeek - 1];
  }
  //displaying pregnancy elements in UI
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
                        await _loadPregnancyDates();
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
                        await _loadPregnancyDates();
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
  //calendar widget
  Future<dynamic> _firstDayOfLastPeriodCalendar() {
    return showDialog(
      context: context,
      builder: (BuildContext dialogContext) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFF6A0DAD),
                Color(0xFF1A0A2E),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 25,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: StatefulBuilder(
            builder: (context, setState) {
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Header
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.calendar_month, color: Colors.white, size: 24),
                          SizedBox(width: 8),
                          Text(
                            'Last period',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Calendar
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: TableCalendar(
                        calendarStyle: CalendarStyle(
                          weekendTextStyle: const TextStyle(color: Colors.white70),
                          todayTextStyle: const TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.bold,
                          ),
                          todayDecoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          selectedDecoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: purpleGradientButtons,
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            shape: BoxShape.circle,
                          ),
                          selectedTextStyle: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        daysOfWeekStyle: DaysOfWeekStyle(
                          weekdayStyle: TextStyle(
                            color: Colors.white.withOpacity(0.9),
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                          weekendStyle: TextStyle(
                            color: Colors.white.withOpacity(0.9),
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                        headerStyle: HeaderStyle(
                          titleTextStyle: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                          formatButtonVisible: false,
                          leftChevronIcon: const Icon(Icons.chevron_left, color: Colors.white),
                          rightChevronIcon: const Icon(Icons.chevron_right, color: Colors.white),
                        ),
                        focusedDay: _focusedDay,
                        firstDay: _firstDate,
                        lastDay: _lastDate,
                        calendarFormat: _calendarFormat,
                        selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                        onFormatChanged: (format) {
                          setState(() {
                            _calendarFormat = format;
                          });
                        },
                        onPageChanged: (focusedDay) {
                          setState(() {
                            _focusedDay = focusedDay;
                          });
                        },
                        onDaySelected: (selectedDay, focusedDay) {
                          setState(() {
                            _selectedDay = selectedDay;
                            _focusedDay = focusedDay;
                          });
                        },
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Confirm button
                    Container(
                      width: double.infinity,
                      height: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(25),
                        gradient: LinearGradient(
                          colors: purpleGradientButtons,
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        ),
                      ),
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(dialogContext).pop(_selectedDay);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                          elevation: 0,
                        ),
                        child: const Text(
                          'Confirm Selection',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
  //Last period
  Future<dynamic> _captureLastPeriodValues({
    required TextEditingController? controller,
    required String dayDescription,
    required String hint,
    required VoidCallback onTap
  }) {
    return showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [Color(0xFF6A0DAD),
              Color(0xFF1A0A2E),]),
            borderRadius: BorderRadius.circular(28),
            border: Border.all(
              color: Colors.white.withOpacity(0.08),
              width: 1,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                // Header icon
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.white.withOpacity(0.15),
                      width: 1,
                    ),
                  ),
                  child: const Icon(
                    Icons.edit_calendar_rounded,
                    color: Colors.white,
                    size: 28,
                  ),
                ),

                const SizedBox(height: 12),

                const Text(
                  'Provide the details below',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  dayDescription,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.6),
                    fontSize: 13,
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 20),

                // Input field
                _isConceptionDateMethod ?
                Text(
                  'Provide approximate conception date',
                  style: TextStyle(color: Colors.white),
                ) :
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.2),
                      width: 1,
                    ),
                  ),
                  child: TextField(
                    controller: controller,
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                    decoration: InputDecoration(
                      hintText: hint,
                      hintStyle: TextStyle(
                        color: Colors.white.withOpacity(0.35),
                        fontSize: 16,
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 16,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 14),
                // Action buttons
                _isConceptionDateMethod ? Text('') : Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            side: BorderSide(
                              color: Colors.white.withOpacity(0.2),
                              width: 1,
                            ),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: const Text(
                          'Cancel',
                          style: TextStyle(fontWeight: FontWeight.w500),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          if(
                          int.parse(_periodController.text) > 35 ||
                              int.parse(_periodController.text) < 20){
                            _showMessage(message: 'Values should be between 20 - 35', color: Colors.red);
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: purpleGradient[2],
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: const Text(
                          'Confirm',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                // Date row
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: _isConceptionDateMethod ? Text(
                        'When was your\nconception date',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.85),
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          height: 1.4,
                        ),
                      ) : _isIvfMethod ? Text(
          'IVF Transfer\nDate',
          style: TextStyle(
            color: Colors.white.withOpacity(0.85),
            fontSize: 14,
            fontWeight: FontWeight.w500,
            height: 1.4,
          ),
        ): _isPeriodMethod ?
                      Text('First day of your\nlast period',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.85),
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          height: 1.4,
                        ),
                      ) : Text('')
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton.icon(
                        onPressed: () async {
                          final selectedDate = await _firstDayOfLastPeriodCalendar();

                          if (selectedDate != null) {
                            setState(() {
                              _selectedDay = selectedDate;
                            });
                          }
                        },
                      icon: const Icon(Icons.calendar_today_rounded, size: 15),
                      label: const Text('Add Date'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white.withOpacity(0.12),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                          side: BorderSide(
                            color: Colors.white.withOpacity(0.2),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10,),
                ElevatedButton(
                    onPressed: onTap,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.purple,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)
                      )
                    ),
                    child: _isDatesSaving ? Text('Saving dates...') : Text('Calculate Due Date')
                )

              ],
            ),
          ),
        ),
      ),
    );
  }

  //message
  void _showMessage({
    required String message,
    required Color color
  }){
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(message),
      backgroundColor: color,
    ));
  }
}