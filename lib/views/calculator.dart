import 'package:flutter/material.dart';
import 'package:mypamba/calculator/calculator.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';

import '../constants/color_consts.dart';
import '../sharedPreference/shared_prefs.dart';

class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  late final TextEditingController _periodLengthController = TextEditingController();
  late final TextEditingController _cycleLengthController = TextEditingController();
  late DateTime _focusedDay = DateTime.now();
  final DateTime _firstDate = DateTime(2000, 01, 10);
  final DateTime _lastDate = DateTime(2100, 01, 01);
  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime? _selectedDay;
  late Map<String, DateTime> _results;
  late bool _isSavingDates = false;
  late bool _isDateRetrieved = false;

  final Map<String, String> _fetchedDates = {};
  Map<String, DateTime> _calculateNextPeriodAndOvulation({
    required DateTime selectedDate,
    required int periodLength,
    required int cycleLength
}){
    final DateTime nextPeriodStartDate = selectedDate.add(Duration(days: cycleLength));
    final DateTime nextOvulationDate = nextPeriodStartDate.subtract(Duration(days: 14));
    return {
      'nextPeriod' : nextPeriodStartDate,
      'ovulationDate' : nextOvulationDate,
    };
  }

  //getting user Id from shared preferences
  Future<String?> _getUserId(){
    return getUserId();
  }

  Future<String?> _getRecordId(){
    return getRecordId();
  }

  @override
  void initState(){
    super.initState();
    _results = {'today': DateTime.now()};
    _fetchDates();
  }


  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              backgroundColor,
              backgroundColor
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              children: [
                // Enhanced Header with decorative elements
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.local_florist,
                        color: Colors.white.withOpacity(0.9),
                        size: 28,
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'Calculate my cycle',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                          shadows: [
                            Shadow(
                              color: Colors.black26,
                              offset: Offset(2, 2),
                              blurRadius: 4,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Icon(
                        Icons.local_florist,
                        color: Colors.white.withOpacity(0.9),
                        size: 28,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Main Card with enhanced design
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      _showUserQuiz(
                        onTap: _firstDayOfLastPeriodCalendar,
                        quiz: 'When did your last period start?',
                        buttonInfo: 'Select Date',
                        icon: Icons.calendar_today,
                      ),
                      const SizedBox(height: 16),
                      _showUserQuiz(
                        onTap: () => _capturePeriodAndCycleLength(
                          controller: _periodLengthController,
                          dayDescription: 'Between 3 - 7 days',
                          hint: 'e.g 5',
                        ),
                        quiz: 'How long did your period last(days)?',
                        buttonInfo: 'Enter Days',
                        icon: Icons.timer,
                      ),
                      const SizedBox(height: 16),
                      _showUserQuiz(
                        onTap: () => _capturePeriodAndCycleLength(
                          controller: _cycleLengthController,
                          dayDescription: 'Between 20 - 35 days',
                          hint: 'e.g 28',
                        ),
                        quiz: 'Average cycle length',
                        buttonInfo: 'Enter Days',
                        icon: Icons.repeat,
                      ),
                      const SizedBox(height: 24),

                      // Enhanced Calculate button
                      Container(
                        width: double.infinity,
                        height: 55,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          gradient: LinearGradient(
                            colors: [
                              Color(0xFF6A0DAD),
                              Color(0xFF1A0A2E),
                            ],
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: purpleGradientButtons[0].withOpacity(0.4),
                              blurRadius: 12,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: ElevatedButton(
                          onPressed: (){
                            if(_selectedDay == null ||
                                _periodLengthController.text.isEmpty ||
                                _cycleLengthController.text.isEmpty){
                              _showMessage(
                                  message: 'Please Provide the dates first before calculating',
                                  color: Colors.red
                              );
                            }else{
                              _results = _calculateNextPeriodAndOvulation(
                                  selectedDate: _selectedDay!,
                                  periodLength: int.parse(_periodLengthController.text),
                                  cycleLength: int.parse(_cycleLengthController.text)
                              );
                              _showMessage(
                                  message: 'Amazing! Scroll to view your dates',
                                  color: Colors.green
                              );
                              setState(() {_isDateRetrieved=false;});
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                            elevation: 0,
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.calculate, color: Colors.white, size: 24),
                              SizedBox(width: 8),
                              Text(
                                'Calculate My Cycle',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1.1,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Enhanced Results header
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.analytics_outlined,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'Your Cycle Predictions',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1.1,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // Enhanced result calendars
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Column(
                    children: [
                      Center(
                        child: Text('Cycle Results', style: TextStyle(color: Colors.white),),
                      ),
                      _resultCalendar(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Enhanced user quiz widget with icons and better layout
  Widget _showUserQuiz({
    required VoidCallback onTap,
    required String quiz,
    required String buttonInfo,
    required IconData icon,
  }) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Row(
        children: [
          // Icon container
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF6A0DAD),
                  Color(0xFF1A0A2E),],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 12),

          // Question text
          Expanded(
            child: Text(
              quiz,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          // Action button
          GestureDetector(
            onTap: onTap,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF6A0DAD),
                    Color(0xFF1A0A2E),],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: purpleGradientButtons[0].withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    buttonInfo,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(
                    Icons.arrow_forward_ios,
                    color: Colors.white,
                    size: 12,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Enhanced AlertDialog for period and cycle length
  Future<dynamic> _capturePeriodAndCycleLength({
    required TextEditingController controller,

    required String dayDescription,
    required String hint
  }) {
    return showDialog(
      context: context,
      builder: (context) => Dialog(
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
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header with icon
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.edit_calendar,
                    color: Colors.white,
                    size: 32,
                  ),
                ),
                const SizedBox(height: 16),

                // Title
                const Text(
                  'Enter Number of Days',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),

                // Subtitle
                Text(
                  dayDescription,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.8),
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 20),

                // Input field
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: purpleGradient[0].withOpacity(0.2),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: TextField(
                    controller: controller,
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 18,
                      color: Color(0xFF4A148C),
                      fontWeight: FontWeight.bold,
                    ),
                    decoration: InputDecoration(
                      hintText: hint,
                      hintStyle: TextStyle(
                        color: Colors.grey.shade400,
                        fontSize: 16,
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Action buttons
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                            side: BorderSide(
                              color: Colors.white.withOpacity(0.5),
                              width: 2,
                            ),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: const Text('Cancel'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          final periodText = _periodLengthController.text;
                          final cycleText = _cycleLengthController.text;
                          if(periodText.isEmpty){
                            _showMessage(
                                message: 'Please provide number of days',
                                color: Colors.red
                            );
                          }else{
                            Navigator.pop(context);
                          }

                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.purple,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          elevation: 5,
                        ),
                        child: const Text('Confirm'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Enhanced calendar dialog
  Future<dynamic> _firstDayOfLastPeriodCalendar() {
    return showDialog(
      context: context,
      builder: (context) => Dialog(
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
                            'Select First Day',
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
                          colors: [Color(0xFF6A0DAD),
                            Color(0xFF1A0A2E),],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        ),
                      ),
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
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
  // Enhanced result calendar widget
  Widget _resultCalendar() {
    return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: _showResultWidget()
    );
  }
  //results widget
  Widget _showResults({
    required String text,
    required DateTime date,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          flex: 2,
          child: Text(
            text,
            style: TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w600,
              height: 1.3,
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          flex: 3,
          child: Container(
            padding: const EdgeInsets.symmetric(
              vertical: 14,
              horizontal: 16,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              gradient: LinearGradient(
                colors: [Color(0xFF6A0DAD),
                  Color(0xFF1A0A2E),],
              ),
            ),
            child: Text(
              DateFormat.yMMMEd().format(date),
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
        ),
      ],
    );
  }

  //Loading saved Dates from server
  Future<void> _fetchDates()async{
    final userId = await _getUserId();
    try{
      final results = await retrieveDates(userId: userId!);
      if(results.success){
        setState(() {
          _isDateRetrieved = true;
        });
        _fetchedDates['periodStart'] = results.periodStart;
        _fetchedDates['periodEnd'] = results.periodEnd;
        _fetchedDates['earlyOvulation'] = results.earlyOvulation;
        _fetchedDates['peakOvulation'] = results.peakOvulation;
        _fetchedDates['lateOvulation'] = results.lateOvulation;
      }else{
        setState(() {
          _isDateRetrieved = false;
        });
        _showMessage(
            message: 'An error occurred', color: Colors.red);
      }
    }catch(e){
      _showMessage(
          message: 'Loading...', color: Colors.green);
    }
  }

  //fetching serverRecordId
  Future<void> _fetchServerUserId()async{
    final userId = await _getUserId();
    final serverUserId = await getServerRecordId(userId: userId!);
  }

  //deleting a user date records from db
  Future<void> _deleteRecord()async{
    final recordId = await _getRecordId();
    try{
      final response = await deleteRecord(userId: recordId!);
      if(response.success){
        _showMessage(
            message: 'Last record has been deleted\nWe will be showing your latest record',
            color: Colors.green
        );
      }else{
        _showMessage(message: 'Could not delete records',
            color: Colors.red
        );
      }
    }catch(e){
      _showMessage(message: 'Loading...',
          color: Colors.green
      );
    }
  }
  //result widget
  Widget _showResultWidget(){
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _showResults(
            text: 'Start of\nNext Period',
            date: _isDateRetrieved ? DateTime.parse(_fetchedDates['periodStart']!) :
            _results['nextPeriod'] ?? DateTime.now()
        ),
        const SizedBox(height: 10),
        _showResults(
            text: 'End of Next\nPeriod',
            date: _isDateRetrieved ? DateTime.parse(_fetchedDates['periodEnd']!)
                :_results['nextPeriod']?.add(
                Duration(days: int.parse(_periodLengthController.text)-1))
                ?? DateTime.now()
        ),
        SizedBox(height: 10,),
        _showResults(
          text: 'Early\nOvulation',
          date: _isDateRetrieved ? DateTime.parse(_fetchedDates['earlyOvulation']!)
              :_results['ovulationDate']?.subtract(Duration(days: 2)) ?? DateTime.now(),
        ),
        const SizedBox(height: 10),
        _showResults(
          text: 'Approximate\nOvulation Date',
          date: _isDateRetrieved ? DateTime.parse(_fetchedDates['peakOvulation']!)
              :_results['ovulationDate'] ?? DateTime.now(),
        ),
        SizedBox(height: 10,),
        _showResults(
          text: 'Late\nOvulation',
          date: _isDateRetrieved ? DateTime.parse(_fetchedDates['lateOvulation']!)
              :_results['ovulationDate']?.add(Duration(days: 2)) ?? DateTime.now(),
        ),
        SizedBox(height: 20,),
        ElevatedButton(
            onPressed: ()async{
              try{
                setState(() {
                  _isSavingDates = true;
                });
                final String? userId = await _getUserId();
                final response = await postCalculation(
                    periodStart: _results['nextPeriod']!,
                    periodEnd: _results['nextPeriod']!.add(
                        Duration(days: int.parse(_periodLengthController.text)-1)),
                    earlyOvulation: _results['ovulationDate']!.subtract(Duration(days: 2)),
                    peakOvulation: _results['ovulationDate']!,
                    lateOvulation: _results['ovulationDate']!.add(Duration(days: 2)),
                    ownerId: userId!
                );
                if(response.success){
                  _showMessage(
                      message: 'Your dates have been saved successfully',
                      color: Colors.green
                  );
                  _deleteRecord();
                  _fetchServerUserId();
                }else{
                  _showMessage(
                      message: 'An error occurred while saving your dates\nPlease enter your details again',
                      color: Colors.red
                  );
                }
              }catch(e){
                _showMessage(
                    message: 'Provide the information required above to enable calculation\n$e',
                    color: Colors.red
                );
              }finally{
                setState(() {
                  _isSavingDates = false;
                });
              }
            },
            style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF3D0A7A),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)
                ),
                elevation: 4
            ),
            child: _isSavingDates ? CircularProgressIndicator() :
            Text('Save Dates To Access Later')
        )
      ],
    );
  }
  //scaffold messenger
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