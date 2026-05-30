import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mypamba/constants/color_consts.dart';
import 'package:mypamba/dates/create_dates.dart';
import 'package:mypamba/dates/delete_dates.dart';
import 'package:mypamba/dates/retrieve_dates.dart';
import 'package:mypamba/onboarding/user_type.dart';
import 'package:mypamba/periodState/create_period_state.dart';
import 'package:mypamba/views/landing_page.dart';
import 'package:table_calendar/table_calendar.dart';
import '../dates/months.dart';
import '../sharedPreference/dates_prefs.dart';
import '../sharedPreference/shared_prefs.dart';

class UserDates extends StatefulWidget {
  const UserDates({super.key});

  @override
  State<UserDates> createState() => _UserDatesState();
}

class _UserDatesState extends State<UserDates> {
  late final TextEditingController _periodLengthController = TextEditingController();
  late final TextEditingController _cycleLengthController = TextEditingController();
  late DateTime _focusedDay = DateTime.now();
  final DateTime _firstDate = DateTime(2000, 01, 10);
  final DateTime _lastData = DateTime(2100, 01, 01);
  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime? _selectedDay;
  bool _isLoading = false;
  //map for storing calculated date
  final Map<String, DateTime> _storeDates = {};
  final Map<String, DateTime> _loadedData = {};
  bool _isDataLoaded = false;

  Future<String?> _getAccessToken(){
    return getAccessToken();
  }

  // Preserved color lists – no changes
  final List<Color> _purpleGradient = const [
    Color(0xFF4A148C), // Darker purple
    Color(0xFF6A1B9A),
    Color(0xFF8E24AA),
    Color(0xFFBA68C8),
  ];

  final List<Color> _purpleGradientButtons = const [
    Color(0xFF6A1B9A), // Deep purple
    Color(0xFF8E24AA), // Lighter purple
    Color(0xFFBA68C8), // Soft purple
  ];



  Future<String?> _getUserId() => getUserId();

  @override
  void initState() {
    super.initState();
    _loadDates();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [

                const SizedBox(height: 10),
                if (_isDataLoaded)
                  Container(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF6A0DAD),
                          Color(0xFF1A0A2E),],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(28),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.25),
                          blurRadius: 25,
                          offset: const Offset(0, 12),
                        )
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.12),
                              shape: BoxShape.circle,
                            ),
                            child: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.calendar_today,
                                color: Colors.white,
                                size: 26,
                              ),
                            ),
                          ),

                          const SizedBox(height: 22),

                          const Text(
                            'Your last period was on:',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              height: 1.4,
                            ),
                          ),

                          const SizedBox(height: 16),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Text(
                              DateFormat.yMMMEd().format(_loadedData['date']!),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),

                          const SizedBox(height: 20),

                          Text(
                            'Would you like to update it?',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.9),
                              fontSize: 17,
                            ),
                          ),

                          const SizedBox(height: 26),
                          Row(
                            children: [

                              /// update
                              Expanded(
                                child: ElevatedButton(
                                  onPressed: () {
                                    setState(() {
                                      _isDataLoaded = false;
                                    });
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.white,
                                    foregroundColor: Colors.purple,
                                    elevation: 2,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                    padding: const EdgeInsets.symmetric(vertical: 15),
                                  ),
                                  child: const Text(
                                    'Update',
                                    style: TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ),

                              const SizedBox(width: 14),

                              /// keep
                              Expanded(
                                child: OutlinedButton(
                                  onPressed: () {
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => LandingPage(),
                                      ),
                                    );
                                  },
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: Colors.white,
                                    side: BorderSide(
                                      color: Colors.white.withOpacity(0.6),
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                    padding: const EdgeInsets.symmetric(vertical: 15),
                                  ),
                                  child: const Text(
                                    'Keep',
                                    style: TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                if (!_isDataLoaded)
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFF2A1B3D), Color(0xFF2A1B3D)],
                      ),
                      borderRadius: BorderRadius.all(Radius.circular(24)),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                      child: Column(
                        children: [
                          _buildHeader(),
                          const SizedBox(height: 28),
                          _buildMainCard(),
                        ],
                      ),
                    ),
                  ),

                const SizedBox(height: 24),

                ///image
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.18),
                        blurRadius: 18,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.asset(
                          'assets/images/girl.jpg',
                          height: 380,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),

                      Container(
                        height: 380,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          gradient: LinearGradient(
                            colors: [
                              Colors.black.withOpacity(0.05),
                              Colors.transparent,
                              Colors.black.withOpacity(0.1),
                            ],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }

  //loading date records
  Future<void> _loadDates() async {
    try {
      final String? userId = await _getUserId();

      final data = await retrievePeriodDates(userId: userId!);

      setState(() {
        _isDataLoaded = true;
        _loadedData['date'] = DateTime.parse(data.date);
        _loadedData['periodDate'] = DateTime.parse(data.periodDate);
        _loadedData['ovulationDate'] = DateTime.parse(data.ovulationDate);
      });

    } catch (e) {
      setState(() {
        _isDataLoaded = false;
      });
    }
  }

  Future<String?> _getDateRecordId() => getDateRecordId();

  //delete dates
  Future<void> _deleteDates()async{
    try{
      final userId = await _getUserId();
      final response = await deleteServerDates(
          userId: userId!,
      );
      if(response.success){
        _showMessage(
            message: 'Previous record deleted',
            color: Colors.green
        );
      }else{
        throw Exception('');
      }
    }catch(e){
      throw Exception('');
    }
  }

  // Extracted header for clarity
  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF6A0DAD),
            Color(0xFF1A0A2E),],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: _purpleGradient[0].withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.local_florist, color: Colors.white.withOpacity(0.9), size: 28),
            const SizedBox(width: 12),
            const Text(
              'Provide the details below',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
                shadows: [Shadow(color: Colors.black26, offset: Offset(2, 2), blurRadius: 4)],
              ),
            ),
            const SizedBox(width: 12),
            Icon(Icons.local_florist, color: Colors.white.withOpacity(0.9), size: 28),
          ],
        ),
      )
    );
  }

  // Main card with improved spacing
  Widget _buildMainCard() {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF6A0DAD),
            Color(0xFF1A0A2E),],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 20,
            offset: const Offset(0, 10),
            spreadRadius: 2,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            _buildQuizItem(
              onTap: _firstDayOfLastPeriodCalendar,
              quiz: 'When did your last period start?',
              buttonInfo: 'Select Date',
              icon: Icons.calendar_today,
            ),
            const SizedBox(height: 20),
            _buildQuizItem(
              onTap: () => _capturePeriodAndCycleLength(
                controller: _periodLengthController,
                dayDescription: 'Between 3 - 7 days',
                hint: 'e.g., 5',
              ),
              quiz: 'How long did the period last?',
              buttonInfo: 'Enter Days',
              icon: Icons.timer,
            ),
            const SizedBox(height: 20),
            _buildQuizItem(
              onTap: () => _capturePeriodAndCycleLength(
                controller: _cycleLengthController,
                dayDescription: 'Between 20 - 35 days',
                hint: 'e.g., 28',
              ),
              quiz: 'How long does your entire cycle last?',
              buttonInfo: 'Enter Days',
              icon: Icons.repeat,
            ),
            const SizedBox(height: 32),
            _buildSaveButton(),
          ],
        ),
      ),
    );
  }

  // Reusable quiz item with consistent layout
  Widget _buildQuizItem({
    required VoidCallback onTap,
    required String quiz,
    required String buttonInfo,
    required IconData icon,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [Colors.white.withOpacity(0.95), Colors.white.withOpacity(0.85)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: _purpleGradient[0].withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [Color(0xFF6A0DAD),
                  Color(0xFF1A0A2E),]),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: Colors.white, size: 22),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                quiz,
                style: const TextStyle(
                  color: Color(0xFF4A148C),
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            GestureDetector(
              onTap: onTap,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [Color(0xFF6A0DAD),
                    Color(0xFF1A0A2E),]),
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: _purpleGradientButtons[0].withOpacity(0.3),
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
                      style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(width: 6),
                    const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 12),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Save button with animated elevation feedback
  Widget _buildSaveButton() {
    return Container(
      width: double.infinity,
      height: 55,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: const LinearGradient(
          colors: [Color(0xFF6A0DAD),
            Color(0xFF1A0A2E),],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        boxShadow: [
          BoxShadow(
            color: _purpleGradientButtons[0].withOpacity(0.4),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: () async{
          if(_cycleLengthController.text.isEmpty || _periodLengthController.text.isEmpty){
            _showMessage(
                message: 'Make sure to fill the details above',
                color: Colors.red);
          }
          final result = calculateNextPeriodAndOvulation(
              selectedDate: _selectedDay ?? DateTime.now(),
              periodLength: int.parse(_periodLengthController.text),
              cycleLength: int.parse(_cycleLengthController.text)
          );

          _storeDates['nextPeriod'] = result['period']!['nextPeriod']!;
          _storeDates['monthTwoP'] = result['period']!['monthTwo']!;
          _storeDates['monthThreeP'] = result['period']!['monthThree']!;
          _storeDates['monthFourP'] = result['period']!['monthFour']!;
          _storeDates['monthFiveP'] = result['period']!['monthFive']!;
          _storeDates['monthSixP'] = result['period']!['monthSix']!;
          _storeDates['monthSevenP'] = result['period']!['monthSeven']!;
          _storeDates['monthEightP'] = result['period']!['monthEight']!;
          _storeDates['monthNineP'] = result['period']!['monthNine']!;
          _storeDates['monthTenP'] = result['period']!['monthTen']!;
          _storeDates['monthElevenP'] = result['period']!['monthEleven']!;
          _storeDates['monthTwelveP'] = result['period']!['monthTwelve']!;

          _storeDates['nextOvulation'] = result['ovulation']!['nextOvulation']!;
          _storeDates['monthTwoO'] = result['ovulation']!['monthTwo']!;
          _storeDates['monthThreeO'] = result['ovulation']!['monthThree']!;
          _storeDates['monthFourO'] = result['ovulation']!['monthFour']!;
          _storeDates['monthFiveO'] = result['ovulation']!['monthFive']!;
          _storeDates['monthSixO'] = result['ovulation']!['monthSix']!;
          _storeDates['monthSevenO'] = result['ovulation']!['monthSeven']!;
          _storeDates['monthEightO'] = result['ovulation']!['monthEight']!;
          _storeDates['monthNineO'] = result['ovulation']!['monthNine']!;
          _storeDates['monthTenO'] = result['ovulation']!['monthTen']!;
          _storeDates['monthElevenO'] = result['ovulation']!['monthEleven']!;
          _storeDates['monthTwelveO'] = result['ovulation']!['monthTwelve']!;


          _storeDates['earlyOvulation'] = result['earlyOvulation']!['earlyOvulation']!;
          _storeDates['monthTwoEL'] = result['earlyOvulation']!['monthTwo']!;
          _storeDates['monthThreeEL'] = result['earlyOvulation']!['monthThree']!;
          _storeDates['monthFourEL'] = result['earlyOvulation']!['monthFour']!;
          _storeDates['monthFiveEL'] = result['earlyOvulation']!['monthFive']!;
          _storeDates['monthSixEL'] = result['earlyOvulation']!['monthSix']!;
          _storeDates['monthSevenEL'] = result['earlyOvulation']!['monthSeven']!;
          _storeDates['monthEightEL'] = result['earlyOvulation']!['monthEight']!;
          _storeDates['monthNineEL'] = result['earlyOvulation']!['monthNine']!;
          _storeDates['monthTenEL'] = result['earlyOvulation']!['monthTen']!;
          _storeDates['monthElevenEL'] = result['earlyOvulation']!['monthEleven']!;
          _storeDates['monthTwelveEL'] = result['earlyOvulation']!['monthTwelve']!;

          _storeDates['lateOvulation'] = result['lateOvulation']!['lateOvulation']!;
          _storeDates['monthTwoLO'] = result['lateOvulation']!['monthTwo']!;
          _storeDates['monthThreeLO'] = result['lateOvulation']!['monthThree']!;
          _storeDates['monthFourLO'] = result['lateOvulation']!['monthFour']!;
          _storeDates['monthFiveLO'] = result['lateOvulation']!['monthFive']!;
          _storeDates['monthSixLO'] = result['lateOvulation']!['monthSix']!;
          _storeDates['monthSevenLO'] = result['lateOvulation']!['monthSeven']!;
          _storeDates['monthEightLO'] = result['lateOvulation']!['monthEight']!;
          _storeDates['monthNineLO'] = result['lateOvulation']!['monthNine']!;
          _storeDates['monthTenLO'] = result['lateOvulation']!['monthTen']!;
          _storeDates['monthElevenLO'] = result['lateOvulation']!['monthEleven']!;
          _storeDates['monthTwelveLO'] = result['lateOvulation']!['monthTwelve']!;

          _storeDates['endOfNextPeriod'] = result['endOfNextPeriod']!['endOfNextPeriod']!;
          _storeDates['monthTwoEP'] = result['endOfNextPeriod']!['monthTwo']!;
          _storeDates['monthThreeEP'] = result['endOfNextPeriod']!['monthThree']!;
          _storeDates['monthFourEP'] = result['endOfNextPeriod']!['monthFour']!;
          _storeDates['monthFiveEP'] = result['endOfNextPeriod']!['monthFive']!;
          _storeDates['monthSixEP'] = result['endOfNextPeriod']!['monthSix']!;
          _storeDates['monthSevenEP'] = result['endOfNextPeriod']!['monthSeven']!;
          _storeDates['monthEightEP'] = result['endOfNextPeriod']!['monthEight']!;
          _storeDates['monthNineEP'] = result['endOfNextPeriod']!['monthNine']!;
          _storeDates['monthTenEP'] = result['endOfNextPeriod']!['monthTen']!;
          _storeDates['monthElevenEP'] = result['endOfNextPeriod']!['monthEleven']!;
          _storeDates['monthTwelveEP'] = result['endOfNextPeriod']!['monthTwelve']!;

          final userId = await _getUserId();
          try{
            final record = await createDate(
                date: _selectedDay!,
                userId: userId!,
                cycleLength: int.parse(_cycleLengthController.text),
                periodLength: int.parse(_periodLengthController.text),

                //next periods
                periodDate: _storeDates['nextPeriod']!,
                npm2: _storeDates['monthTwoP']!,
                npm3: _storeDates['monthThreeP']!,
                npm4: _storeDates['monthFourP']!,
                npm5: _storeDates['monthFiveP']!,
                npm6: _storeDates['monthSixP']!,
                npm7: _storeDates['monthSevenP']!,
                npm8:  _storeDates['monthEightP']!,
                npm9: _storeDates['monthNineP']!,
                npm10: _storeDates['monthTenP']!,
                npm11: _storeDates['monthElevenP']!,
                npm12: _storeDates['monthTwelveP']!,

                //next ovulation
                ovulationDate: _storeDates['nextOvulation']!,
                no2: _storeDates['monthTwoO']!,
                no3: _storeDates['monthThreeO']!,
                no4: _storeDates['monthFourO']!,
                no5: _storeDates['monthFiveO']!,
                no6: _storeDates['monthSixO']!,
                no7: _storeDates['monthSevenO']!,
                no8: _storeDates['monthEightO']!,
                no9: _storeDates['monthNineO']!,
                no10: _storeDates['monthTenO']!,
                no11: _storeDates['monthElevenO']!,
                no12: _storeDates['monthTwelveO']!,

                //earl of ovulation
                earlyOvulation: _storeDates['earlyOvulation']!,
                eo2: _storeDates['monthTwoEL']!,
                eo3: _storeDates['monthThreeEL']!,
                eo4: _storeDates['monthFourEL']!,
                eo5: _storeDates['monthFiveEL']!,
                eo6: _storeDates['monthSixEL']!,
                eo7: _storeDates['monthSevenEL']!,
                eo8: _storeDates['monthEightEL']!,
                eo9: _storeDates['monthNineEL']!,
                eo10: _storeDates['monthTenEL']!,
                eo11: _storeDates['monthElevenEL']!,
                eo12: _storeDates['monthTwelveEL']!,

                //late ovulation
                lateOvulation: _storeDates['lateOvulation']!,
                lo2: _storeDates['monthTwoLO']!,
                lo3: _storeDates['monthThreeLO']!,
                lo4: _storeDates['monthFourLO']!,
                lo5: _storeDates['monthFiveLO']!,
                lo6: _storeDates['monthSixLO']!,
                lo7: _storeDates['monthSevenLO']!,
                lo8: _storeDates['monthEightLO']!,
                lo9: _storeDates['monthNineLO']!,
                lo10: _storeDates['monthTenLO']!,
                lo11: _storeDates['monthElevenLO']!,
                lo12: _storeDates['monthTwelveLO']!,

                //end of next period
                endOfPeriod: _storeDates['endOfNextPeriod']!,
                enp2: _storeDates['monthTwoEP']!,
                enp3: _storeDates['monthThreeEP']!,
                enp4: _storeDates['monthFourEP']!,
                enp5: _storeDates['monthFiveEP']!,
                enp6: _storeDates['monthSixEP']!,
                enp7: _storeDates['monthSevenEP']!,
                enp8: _storeDates['monthEightEP']!,
                enp9: _storeDates['monthNineEP']!,
                enp10: _storeDates['monthTenEP']!,
                enp11: _storeDates['monthElevenEP']!,
                enp12: _storeDates['monthTwelveEP']!
            );

            setState(() {
              _isLoading = true;
            });
            if(record.success){
              await _deleteDates();
              deleteAllDateRecords();
              _showMessage(
                  message: 'Details saved successfully',
                  color: Colors.green
              );
              Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (context) => LandingPage())
              );
            }else{
              _showMessage(
                  message: 'An error has occurred',
                  color: Colors.red
              );
            }
          }catch(e){
            _showMessage(
                message: 'Click SAVE DETAILS to proceed',
                color: Colors.red
            );
          }finally{
            setState(() {
              _isLoading = false;
            });
            final userId = await _getUserId();
            //create period state table
            try{
              //await createPeriodState(userId: userId!, status: 'active');
            }catch(e){}
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          elevation: 0,
        ).copyWith(
          overlayColor: MaterialStateProperty.resolveWith((states) {
            if (states.contains(MaterialState.pressed)) {
              return Colors.white.withOpacity(0.1);
            }
            return null;
          }),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.calculate, color: Colors.white, size: 24),
            SizedBox(width: 8),
            Text(
              'Save Details',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.1,
              ),
            )
          ],
        ),
      ),
    );
  }



  // Enhanced dialog with animations and proper controller usage
  Future<void> _capturePeriodAndCycleLength({
    required TextEditingController controller,
    required String dayDescription,
    required String hint,
  }) async {
    // Local controller to avoid interfering with the original while editing
    final localController = TextEditingController();
    String? errorText;

    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Dialog(
              backgroundColor: Colors.transparent,
              insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.0, end: 1.0),
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeOutBack,
                builder: (context, scale, child) {
                  return Transform.scale(scale: scale, child: child);
                },
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF6A0DAD),
                        Color(0xFF1A0A2E),],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: const [
                      BoxShadow(color: Colors.black26, blurRadius: 25, offset: Offset(0, 10)),
                    ],
                  ),
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.edit_calendar, color: Colors.white, size: 32),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Enter Number of Days',
                        style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        dayDescription,
                        style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 14),
                      ),
                      const SizedBox(height: 20),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: errorText != null ? Border.all(color: Colors.redAccent, width: 2) : null,
                          boxShadow: [
                            BoxShadow(
                              color: _purpleGradient[0].withOpacity(0.2),
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: TextField(
                          controller: localController,
                          keyboardType: TextInputType.number,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 18, color: Color(0xFF4A148C), fontWeight: FontWeight.bold),
                          decoration: InputDecoration(
                            hintText: hint,
                            hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 16),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                          ),
                          onChanged: (_) {
                            if (errorText != null) setState(() => errorText = null);
                          },
                        ),
                      ),
                      if (errorText != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            errorText!,
                            style: const TextStyle(color: Colors.redAccent, fontSize: 12),
                          ),
                        ),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => Navigator.pop(context),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.white,
                                side: BorderSide(color: Colors.white.withOpacity(0.5), width: 2),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                                padding: const EdgeInsets.symmetric(vertical: 14),
                              ),
                              child: const Text('Cancel'),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                final input = localController.text.trim();
                                if (input.isEmpty) {
                                  setState(() => errorText = 'Please enter a number');
                                  return;
                                }
                                final value = int.tryParse(input);
                                if (value == null || value <= 0) {
                                  setState(() => errorText = 'Enter a valid positive number');
                                  return;
                                }
                                // Validate range based on description (optional)
                                if (dayDescription.contains('3 - 7') && (value < 3 || value > 7)) {
                                  setState(() => errorText = 'Period length must be 3–7 days');
                                  return;
                                }
                                if (dayDescription.contains('20 - 35') && (value < 20 || value > 35)) {
                                  setState(() => errorText = 'Cycle length must be 20–35 days');
                                  return;
                                }
                                controller.text = input;
                                Navigator.pop(context);
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.purple,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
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
            );
          },
        );
      },
    );
  }

  // Enhanced calendar dialog with "Today" shortcut and larger calendar
  Future<void> _firstDayOfLastPeriodCalendar() async {
    return showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: 1.0),
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOutBack,
            builder: (context, scale, child) {
              return Transform.scale(scale: scale, child: child);
            },
            child: StatefulBuilder(
              builder: (context, setState) {
                return Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF6A0DAD),
                        Color(0xFF1A0A2E),],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: const [
                      BoxShadow(color: Colors.black26, blurRadius: 25, offset: Offset(0, 10)),
                    ],
                  ),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.calendar_month, color: Colors.white, size: 24),
                              SizedBox(width: 8),
                              Text(
                                'First Day of your last period',
                                style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        )
                      ),
                      const SizedBox(height: 16),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        padding: const EdgeInsets.all(8),
                        child: TableCalendar(
                          calendarStyle: CalendarStyle(
                            weekendTextStyle: const TextStyle(color: Colors.white70),
                            todayTextStyle: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
                            todayDecoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                            selectedDecoration: BoxDecoration(
                              gradient: LinearGradient(colors: _purpleGradientButtons),
                              shape: BoxShape.circle,
                            ),
                            selectedTextStyle: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                          ),
                          daysOfWeekStyle: DaysOfWeekStyle(
                            weekdayStyle: TextStyle(color: Colors.white.withOpacity(0.9), fontWeight: FontWeight.w600),
                            weekendStyle: TextStyle(color: Colors.white.withOpacity(0.9), fontWeight: FontWeight.w600),
                          ),
                          headerStyle: HeaderStyle(
                            titleTextStyle: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                            formatButtonVisible: false,
                            leftChevronIcon: const Icon(Icons.chevron_left, color: Colors.white),
                            rightChevronIcon: const Icon(Icons.chevron_right, color: Colors.white),
                          ),
                          focusedDay: _focusedDay,
                          firstDay: _firstDate,
                          lastDay: _lastData,
                          calendarFormat: _calendarFormat,
                          selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                          onFormatChanged: (format) => setState(() => _calendarFormat = format),
                          onPageChanged: (focusedDay) => setState(() => _focusedDay = focusedDay),
                          onDaySelected: (selectedDay, focusedDay) {
                            setState(() {
                              _selectedDay = selectedDay;
                              _focusedDay = focusedDay;
                            });
                          },
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () {
                                setState(() {
                                  _selectedDay = DateTime.now();
                                  _focusedDay = DateTime.now();
                                });
                              },
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.white,
                                side: BorderSide(color: Colors.white.withOpacity(0.5)),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                                padding: const EdgeInsets.symmetric(vertical: 12),
                              ),
                              child: const Text('Today'),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () => Navigator.pop(context),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.purple,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                                padding: const EdgeInsets.symmetric(vertical: 12),
                                elevation: 5,
                              ),
                              child: const Text('Confirm'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }

  void _showMessage({required String message, required Color color}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: color, behavior: SnackBarBehavior.floating),
    );
  }
}