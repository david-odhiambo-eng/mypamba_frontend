import 'dart:async';
import 'package:flutter/material.dart';
import 'package:mypamba/conjugal/log_sex.dart';
import 'package:mypamba/conjugal/retrive_monthly_activities.dart';
import 'package:mypamba/dates/date_shift.dart';
import 'package:mypamba/onboarding/user_dates.dart';
import 'package:mypamba/pregnancy/delete_pregnancy.dart';
import 'package:mypamba/pregnancyState/delete_preg_state.dart';
import 'package:mypamba/sharedPreference/filtered_prefs.dart';
import 'package:mypamba/views/selected_date.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';
import '../dates/phase_dates.dart';
import '../dates/retrieve_dates.dart';
import '../periodState/update_period_state.dart';
import '../provider/pregnancy_provider.dart';
import '../sharedPreference/dates_prefs.dart';
import '../sharedPreference/pregnancy_prefs.dart';
import '../sharedPreference/shared_prefs.dart';
import 'color_pellets.dart';
import 'cycle_wheel.dart';
import 'package:intl/intl.dart';

import 'insight_container.dart';
import 'month_activity_display.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  DateTime _today = DateTime.now();
  bool _isNextMonth = false;
  bool _isPreviousMonth = false;
  bool _isUsingLocalDates = false;
  bool _isUsingServerDates = false;

  late bool isPregId = Provider.of<PregnancyProvider>(context).isPregId;
  late bool isPregnancyActive = Provider.of<PregnancyProvider>(context).isPregnancy;
  final DateTime _firstDay = DateTime.utc(2000, 01, 01);
  final DateTime _lastDay = DateTime.utc(2100, 01, 01);
  late DateTime simulatedNow;
  late Timer timer;
  late ValueNotifier<DateTime> _focusedDay;
  //List for storing number of sex/month
  final List<int> _sexCount = [];
  final Map<String, dynamic> _loadedData = {};
  final Map<String, dynamic> _storeDates = {};
  // In your State class
  DateTime? _earlyOvulation;
  DateTime? _ovulationDay;
  DateTime? _lateOvulation;
  DateTime? _startOfPeriod;
  DateTime? _endOfPeriod;


  @override
  void initState() {
    super.initState();
    _checkPregnancyTable();
    //loading count
    _fetchMonthlySex();
    //load dates
    _loadDates();
    _loadPhaseDates();
    _focusedDay = ValueNotifier(DateTime.now());
    simulatedNow = DateTime.now();
  }
//user id
  Future<String?> _getUserId() => getUserId();
  Future<String?> _getPregId()=> getUserPregId();
  
  //checking if pregnancy table exists
  void _checkPregnancyTable()async{
    final userId = await _getUserId();
    final pregId = await _getPregId();
    if(pregId != null){
      setState(() {
        isPregId = true;
      });
    }
  }
//loading monthly filtered dates
  
  Future<void> _loadPhaseDates() async {
    //final dateId = await getDateIdF();
    final userId = await _getUserId();
      try {
        deleteAllDateRecords();
        final dates = await retrievePeriodDates(userId: userId!);
        deleteFilteredPeriodStart();
        if (dates.success) {
          final List<DateTime?> serverDates = await processPhaseServerDates(
            [
              // Early Ovulation (12)
              [dates.earlyOvulation, dates.eo2, dates.eo3, dates.eo4, dates.eo5, dates.eo6, dates.eo7, dates.eo8, dates.eo9, dates.eo10, dates.eo11, dates.eo12],
              // Peak Ovulation (12)
              [dates.ovulationDate, dates.no2, dates.no3, dates.no4, dates.no5, dates.no6, dates.no7, dates.no8, dates.no9, dates.no10, dates.no11, dates.no12],
              // Late Ovulation (12)
              [dates.lateOvulation, dates.lo2, dates.lo3, dates.lo4, dates.lo5, dates.lo6, dates.lo7, dates.lo8, dates.lo9, dates.lo10, dates.lo11, dates.lo12],
              // Start of Period (12)
              [dates.periodDate, dates.npm2, dates.npm3, dates.npm4, dates.npm5, dates.npm6, dates.npm7, dates.npm8, dates.npm9, dates.npm10, dates.npm11, dates.npm12],
              // End of Period (12)
              [dates.endOfNextPeriod, dates.enp2, dates.enp3, dates.enp4, dates.enp5, dates.enp6, dates.enp7, dates.enp8, dates.enp9, dates.enp10, dates.enp11, dates.enp12],
            ],
            dates.cycleLength,
          );

          setState(() {
            _earlyOvulation = serverDates.isNotEmpty     ? serverDates[0] : null;
            _ovulationDay   = serverDates.length > 1     ? serverDates[1] : null;
            _lateOvulation  = serverDates.length > 2     ? serverDates[2] : null;
            _startOfPeriod  = serverDates.length > 3     ? serverDates[3] : null;
            _endOfPeriod    = serverDates.length > 4     ? serverDates[4] : null;
            _isUsingServerDates = true;
          });
          saveFilteredPeriodStart(periodStart: _startOfPeriod.toString());
        } else {
          _showMessage(message: 'Could not retrieve dates', color: Colors.red);
        }
      } catch (e) {
        _showMessage(message: '$e', color: Colors.red);
      }
    //}
  }

  @override
  void dispose() {
    super.dispose();
    timer.cancel();
  }





  //fetching number of sex in a month
  Future<void> _fetchMonthlySex({DateTime? forDate})async{
    final userId = await _getUserId();
    final targetDate = forDate ?? _focusedDay.value;


    try{
      final response = await retrieveMonthlyActivities(
          userId: userId!,
          date: targetDate
      );
      if(response.success){
        _sexCount.clear();
        _sexCount.add(int.parse(response.count));
        setState(() {});
      }else{
        _showMessage(
            message: 'Could not load count',
            color: Colors.red
        );
      }
    }catch(e){
    }
  }

  //error or success message
  void _showMessage({
    required String message,
    required Color color
  }){
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(message),
      backgroundColor: color,
      behavior: SnackBarBehavior.floating,
      margin: EdgeInsets.only(
        bottom: MediaQuery.of(context).size.height - 430,
        left: 10,
        right: 10,
      ),
    ));
  }
  Widget _buildActivityCard({
    required Color color,
    required IconData icon,
    required String title,
    required List<Color> gradientColors,
    required VoidCallback onTap,
    required DateTime date,
    required int id
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: gradientColors,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: Colors.white,
                size: 32,
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _onDaySelected(DateTime date, DateTime focussedDay) async{
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      backgroundColor: Colors.transparent,
      builder: (context) =>
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header with date
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Log Sex Activity',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.purple[800],
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text('', //date to go here
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: Icon(Icons.close, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Activity grid
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 1.3,
                    children: [
                      _buildActivityCard(
                        color: const Color(0xFFFF6B6B),
                        icon: Icons.favorite,
                        title: 'Protected\nSex',
                        gradientColors: [
                          const Color(0xFFFF6B6B),
                          const Color(0xFFFF8E8E)
                        ],
                        date: date,
                        id: 0,
                        onTap: ()async{
                          final userId = await _getUserId();
                          try{
                            final response = await logSexActivities(
                                id: 0,
                                date: date,
                                activity: 'Protected Sex',
                                ownerId: userId!
                            );
                            if(response.success){
                              _showMessage(
                                  message: 'Activity added successfully',
                                  color: Colors.green
                              );
                            }else{
                              _showMessage(
                                  message: 'Could not save activity',
                                  color: Colors.red
                              );
                            }
                          }catch(e){
                            _showMessage(
                                message: 'This activity was already recorded',
                                color: Colors.red
                            );
                          }
                          setState(() {_fetchMonthlySex();});
                        },
                      ),
                      _buildActivityCard(
                        color: const Color(0xFF4ECDC4),
                        icon: Icons.favorite,
                        title: 'Unprotected\nSex',
                        gradientColors: [
                          const Color(0xFF4ECDC4),
                          const Color(0xFF6CD4CC)
                        ],
                        date: date,
                        id: 1,
                        onTap: ()async{
                          final userId = await _getUserId();
                          try{
                            final response = await logSexActivities(
                                id: 1,
                                date: date,
                                activity: 'Unprotected Sex',
                                ownerId: userId!
                            );
                            if(response.success){
                              _showMessage(
                                  message: 'Activity added successfully',
                                  color: Colors.green
                              );
                            }else{
                              _showMessage(
                                  message: 'Could not save activity',
                                  color: Colors.red
                              );
                            }
                          }catch(e){
                            _showMessage(
                                message: 'This activity was already recorded',
                                color: Colors.red
                            );
                          }
                          setState(() {_fetchMonthlySex();});
                        },
                      ),
                      _buildActivityCard(
                        color: const Color(0xFFFFD93D),
                        icon: Icons.pan_tool,
                        title: 'Masturbation',
                        gradientColors: [
                          const Color(0xFFFFD93D),
                          const Color(0xFFFFE170)
                        ],
                        date: date,
                        id: 2,
                        onTap: ()async{
                          final userId = await _getUserId();
                          try{
                            final response = await logSexActivities(
                                id: 2,
                                date: date,
                                activity: 'Masturbation',
                                ownerId: userId!
                            );
                            if(response.success){
                              _showMessage(
                                  message: 'Activity added successfully',
                                  color: Colors.green
                              );
                            }else{
                              _showMessage(
                                  message: 'Could not save activity',
                                  color: Colors.red
                              );
                            }
                          }catch(e){
                            _showMessage(
                                message: 'This activity was already recorded',
                                color: Colors.red
                            );
                          }
                          setState(() {_fetchMonthlySex();});
                        },
                      ),
                      _buildActivityCard(
                        color: const Color(0xFF6C5CE7),
                        icon: Icons.emoji_emotions,
                        title: 'Other',
                        gradientColors: [
                          const Color(0xFF6C5CE7),
                          const Color(0xFF8B7CF0)
                        ],
                        date: date,
                        id: 3,
                        onTap: ()async{
                          final userId = await _getUserId();
                          try{
                            setState(() {
                              _today = date;
                            });
                            final response = await logSexActivities(
                                id: 3,
                                date: date,
                                activity: 'Other',
                                ownerId: userId!
                            );
                            if(response.success){
                              _showMessage(
                                  message: 'Activity added successfully',
                                  color: Colors.green
                              );
                            }else{
                              _showMessage(
                                  message: 'Could not save activity',
                                  color: Colors.red
                              );
                            }
                          }catch(e){
                            _showMessage(
                                message: 'This activity was already recorded',
                                color: Colors.red
                            );
                          }
                          setState(() {_fetchMonthlySex();});
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Quick note option
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey[300]!),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TextButton.icon(
                      onPressed: () async{
                        setState(() {
                          _today = date;
                        });
                        final userId = await _getUserId();
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context) =>
                                SelectedDay(
                                  date: date,
                                  userId: userId!,

                                )));
                      },
                      icon: Icon(Icons.list_alt, color: Colors.red, size: 30,),
                      label: Text(
                        'View Records',
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
    );
  }

  //loading date records
  Future<void> _loadDates() async {
    final dateId = await getDateIdF();
      if (dateId == null) {
        try {
          final String? userId = await _getUserId();

          final data = await retrievePeriodDates(userId: userId!);

          setState(() {
            _loadedData['date'] = DateTime.parse(data.date);
            _loadedData['cycle_length'] = int.parse(data.cycleLength);
            // default cycle length
            _loadedData['period_length'] = int.parse(data.periodLength);
            // default period length
          });
          //logger.d('API Response Body: ${data.toString()}');

        } catch (e) {
          setState(() {});
        }
      } else {
        final date = await getDateF();
        final cycleLength = await getCycleLengthF();
        final periodLength = await getPeriodLengthF();
        _loadedData['date'] = DateTime.parse(date!);
        _loadedData['cycle_length'] = int.parse(cycleLength!);
        _loadedData['period_length'] = int.parse(periodLength!);
      }
  }

  //delete dialog
  void _switchToCycle() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Row(
          children: const [
            Icon(
              Icons.warning_amber_rounded,
              color: Colors.red,
              size: 28,
            ),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                'Switch to cycle',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        content: const Text(
          'This action will remove all your pregnancy data',
          style: TextStyle(fontSize: 15),
        ),
        actionsPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 10,
        ),
        actions: [
          OutlinedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text('Cancel'),
          ),
          ElevatedButton.icon(
            onPressed: () async {
              final userId = await _getUserId();
              await deletePregnancy(userId: userId!);
              deleteAllPregnancyData();
              setState(() => isPregId = false);
              //await deletePregState(userId: userId);
              //await updatePeriodState(userId: userId, status: 'active');
              Navigator.of(context).pop();
            },
            icon: const Icon(Icons.delete),
            label: const Text('Switch'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: SingleChildScrollView(
          child: isPregId ?  Padding(padding: EdgeInsets.only(top: 80),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Icon badge
                    Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(
                          colors: [Color(0xFF6A0DAD), Color(0xFF1A0A2E)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF6A0DAD).withOpacity(0.35),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: const Icon(Icons.favorite_rounded, color: Colors.white, size: 28),
                    ),

                    const SizedBox(height: 20),

                    // Title
                    const Text(
                      'Pregnancy Tracking Active',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: -0.3,
                      ),
                    ),

                    const SizedBox(height: 8),

                    // Subtitle
                    Text(
                      'You are currently tracking your pregnancy journey.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13.5,
                        color: Colors.grey[600],
                        height: 1.5,
                      ),
                    ),

                    const SizedBox(height: 28),

                    // Divider with label
                    Row(
                      children: [
                        Expanded(child: Divider(color: Colors.grey[300], thickness: 1)),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            'SWITCH MODE',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey[400],
                              letterSpacing: 1.4,
                            ),
                          ),
                        ),
                        Expanded(child: Divider(color: Colors.grey[300], thickness: 1)),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // Track Cycle button
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          gradient: const LinearGradient(
                            colors: [Color(0xFF6A0DAD), Color(0xFF1A0A2E)],
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF6A0DAD).withOpacity(0.4),
                              blurRadius: 16,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: ElevatedButton.icon(
                          onPressed: () async {
                            _switchToCycle();
                          },
                          icon: const Icon(Icons.loop_rounded, size: 18, color: Colors.white),
                          label: const Text(
                            'Switch to Cycle Tracking',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                              letterSpacing: 0.2,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 14),

                    // Hint text
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.arrow_forward_ios_rounded, size: 10, color: Colors.grey[400]),
                        const SizedBox(width: 6),
                        Text(
                          'Or continue in the Pregnancy tab',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ) ,
          ):
          Column(
            children: [
              ValueListenableBuilder(
                  valueListenable: _focusedDay,
                  builder: (context, value, child){
                    return _calendarHeader(value: value);
                  }
              ),
              SizedBox(height: 20,),
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white, width: 1)
                ),
                child: ValueListenableBuilder(
                    valueListenable: _focusedDay,
                    builder: (context, value, child){
                      return _calendar(value: value);
                    }
                ),
              ),
              SizedBox(height: 20,),
              Text('Your current cycle', style: TextStyle(
                  color: Colors.white,fontSize: 18, fontWeight: FontWeight.w300
              ),),
              const SizedBox(height: 120),
              SizedBox(
                  child: SizedBox(
                    child: CycleDiagram(
                      earlyOvulation: _earlyOvulation ?? DateTime.now(),
                      ovulationDay:   _ovulationDay   ?? DateTime.now(),
                      lateOvulation:  _lateOvulation  ?? DateTime.now(),
                      startOfPeriod:  _startOfPeriod  ?? DateTime.now(),
                      endOfPeriod:    _endOfPeriod    ?? DateTime.now(),
                      onRefresh: (){
                        _loadPhaseDates();
                        _fetchMonthlySex();
                        setState(() {
                          isPregId = false;
                        });
                        },
                    ),
                  ),
              ),

              const SizedBox(height: 120),
              Text('User Guide', style: TextStyle(
                  color: Colors.white,fontSize: 18, fontWeight: FontWeight.w300
              ),),
              SizedBox(height: 30,),
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  border: Border.all(color: Colors.white, width: 1),
                  borderRadius: BorderRadius.circular(12)
                ),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      // PERIOD PHASE - Pink
                      colorPellets(
                          color: Colors.pink,
                          text: 'Period\nDays',
                          onTap: () {
                            phaseColorInfo(
                                title: 'Menstrual Phase (Pink on the outer wheel)',
                                color: Colors.pink,
                                info: 'Your period has started. The uterine lining is shedding. This phase typically lasts 3-7 days. Fertility is at its lowest during this time.'
                            );
                          }
                      ),

                      const SizedBox(width: 20),

                      // SAFE DAYS (LOW FERTILITY) - Grey
                      colorPellets(
                          color: Colors.white,
                          text: 'Low fertility\nDays',
                          onTap: () {
                            phaseColorInfo(
                                title: 'Low Fertility Days (White on the outer wheel)',
                                color: Colors.brown,
                                info: 'These are days with very low probability of pregnancy. Conception is unlikely during this window. However, remember that no method is 100% effective if you\'re trying to avoid pregnancy.'
                            );
                          }
                      ),
                      const SizedBox(width: 20),

                      // OVULATION APPROACHING - Teal
                      colorPellets(
                          color: Colors.teal,
                          text: 'Ovulation\napproaching',
                          onTap: () {
                            phaseColorInfo(
                                title: 'Fertile Window Approaching',
                                color: Colors.teal,
                                info: 'You\'re entering your fertile window. Sperm can survive for up to 5 days in the reproductive tract, so having intercourse during these days could lead to pregnancy. Cervical mucus may become more abundant and egg-white like. Also, you might be still fertile one or two days after ovulation'
                            );
                          }
                      ),
                      const SizedBox(width: 20),

                      // OVULATION PEAK - Teal.shade900
                      colorPellets(
                          color: Colors.teal.shade900,
                          text: 'Ovulation\nPeak',
                          onTap: () {
                            phaseColorInfo(
                                title: 'Ovulation Peak',
                                color: Colors.teal.shade900,
                                info: 'Your most fertile day! An egg is released from the ovary and survives for 12-24 hours. If you\'re trying to conceive, today is optimal for intercourse. If avoiding pregnancy, use protection. You may notice increased libido, lighter cervical mucus, or mild cramping.'
                            );
                          }
                      ),
                      const SizedBox(width: 20),

                      // POST OVULATION - Teal
                      colorPellets(
                          color: Colors.blue,
                          text: 'Guide',
                          onTap: () {
                            phaseColorInfo(
                                title: 'How to use the wheel',
                                color: Colors.blue,
                                info: 'The inner circle displays the dates of the current month, while the outer circle represents the phases of your cycle. It(outer circle) shows each day from day 1 to the final day, adjusting to your cycle length whether 28 or 30 days etc. Every cycle day is aligned with the exact calendar date(inner circle) on which it occurs.'
                            );
                          }
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20,),
              Text('Cycle summary', style: TextStyle(
                  color: Colors.white,fontSize: 18, fontWeight: FontWeight.w300
              ),),
              SizedBox(height: 160,),
              SizedBox(
                child: CustomPaint(
                  painter: CycleWheel(
                      cycleLength: _loadedData['cycle_length'] ?? 28,
                      firstDayOfLastPeriod: _loadedData['date'] ?? DateTime.now(),
                      periodLength:_loadedData['period_length'] ?? 3,
                      today: simulatedNow,
                      shiftFactor: shiftDate(
                          firstDayOfLastPeriod:_loadedData['date'] ??DateTime.now()
                      ),
                    ),
                  ),
              ),
              SizedBox(height: 180,),
              Center(
                child: Text('Insights',
                  style: TextStyle(color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w700
                  ),
                ),
              ),
              const SizedBox(height: 10,),

              //INSIGHTS
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.white, width: 1)
                ),
                child: Padding(padding: EdgeInsets.all(12),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        insightContainers(
                          color1: Colors.blue,
                          color2: Colors.pink,
                          icon: Icons.favorite_border,
                          text: 'Sex',
                        ),
                        insightContainers(
                          color1: Colors.purple,
                          color2: Colors.orange,
                          icon: Icons.medical_services,
                          text: 'Reproductive Health',
                        ),
                        insightContainers(
                          color1: Colors.white,
                          color2: Colors.green,
                          icon: Icons.local_hospital,
                          text: 'Orgasm & Pleasure',
                        ),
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
              )

            ],
          ),
        ),
      ),
    );
  }

  //info on each color
  void phaseColorInfo({
    required String title,
    required Color color,
    required String info
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header with color accent
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: Row(
                children: [
                  // Color indicator
                  Container(
                    width: 8,
                    height: 40,
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Title
                  Expanded(
                    child: Text(
                      title,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: color,
                      ),
                    ),
                  ),
                  // Close button
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(
                      Icons.close,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),

            // Content
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Info text
                  Text(
                    info,
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.5,
                      color: Colors.grey[800],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Action buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        style: TextButton.styleFrom(
                          foregroundColor: color,
                        ),
                        child: const Text('Close'),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton(
                        onPressed: () {
                          // Add any additional action here
                          Navigator.pop(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: color,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text('Got it'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  // CALENDAR

  Widget _calendar({
    required DateTime value
}) {
    return TableCalendar<ValueNotifier>(
      selectedDayPredicate: (day) => isSameDay(day, _today),
      focusedDay: _focusedDay.value,
      firstDay: _firstDay,
      lastDay: _lastDay,
      onDaySelected: _onDaySelected,
      calendarFormat: CalendarFormat.week,
      //eventLoader: ,//takes the function that will be used to mark dates
      calendarBuilders: CalendarBuilders(
          markerBuilder: (context, date, events){
            if(events.isNotEmpty){
              return Positioned(
                right: 1,
                bottom: 1,
                child: Icon(Icons.star, size: 12, color: Colors.amber),
              );
            }
            return null;
          }
      ),
      calendarStyle: CalendarStyle(
        markersAlignment: Alignment.bottomCenter,
        cellMargin: const EdgeInsets.all(2.0), // Default is usually 4.0-6.0
        tablePadding: const EdgeInsets.all(4),
        defaultTextStyle: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w500,
        ),
        weekendTextStyle: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w500,
        ),
        selectedTextStyle: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
        selectedDecoration: BoxDecoration(
          color: Colors.white.withOpacity(0.3),
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.white,
            width: 2,
          ),
        ),
        todayTextStyle: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
        todayDecoration: BoxDecoration(
          color: Colors.transparent,
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.white,
            width: 2,
          ),
        ),
        outsideTextStyle: TextStyle(
          color: Colors.white.withOpacity(0.3),
        ),
        cellPadding: const EdgeInsets.all(8),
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
      headerVisible: false,
      headerStyle: HeaderStyle(
        titleTextStyle: const TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
        formatButtonVisible: false,
        titleCentered: false,

        leftChevronIcon: Icon(
          Icons.chevron_left,
          color: Colors.white.withOpacity(0.8),
          size: 24,
        ),
        rightChevronIcon: Icon(
          Icons.chevron_right,
          color: Colors.white.withOpacity(0.8),
          size: 24,
        ),
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          color: Colors.transparent,
        ),
      ),
      onPageChanged: (focusedDay){
        _focusedDay.value = focusedDay;
      },
    );
  }

  //calendar header
  Widget _calendarHeader({
    required DateTime value
  }){
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Left arrow with improved touch target
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(colors: [
              Color(0xFF6A0DAD),
              Color(0xFF1A0A2E),
            ])
          ),
          child: IconButton(
            onPressed: (){
              setState(() {
                _isPreviousMonth = true;

              });
              setState(() {
                _focusedDay.value = DateTime(
                    _focusedDay.value.year,
                    _focusedDay.value.month - 1,
                    _focusedDay.value.day
                );
              });
              _fetchMonthlySex(forDate: _focusedDay.value);

            },
            icon: const Icon(
              Icons.arrow_back_ios_new_rounded,
              color: Colors.white,
              size: 20,
            ),
            splashRadius: 20,
            constraints: const BoxConstraints(
              minWidth: 40,
              minHeight: 40,
            ),
          ),
        ),

        // Month and year with subtle styling
        Text(
          DateFormat.yMMMM().format(value),
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),

        //sex count indicator
        GestureDetector(
          onTap: ()async{
            final userId = await _getUserId();
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => MonthActivityDisplay(
                      date: value,
                      userId: userId!,
                    ))
            );
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF6A0DAD),
                  Color(0xFF1A0A2E),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Colors.purple.withOpacity(0.4),
                  blurRadius: 8,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Heart icon with animation potential
                TweenAnimationBuilder(
                  tween: Tween<double>(begin: 0.8, end: 1.0),
                  duration: const Duration(milliseconds: 800),
                  curve: Curves.elasticOut,
                  builder: (context, double scale, child) {
                    return Transform.scale(
                      scale: scale,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.favorite_rounded,
                          color: Colors.blue,
                          size: 14,
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(width: 6),

                // Count with custom styling
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    _sexCount.isEmpty ? '${_sexCount.length}' : _sexCount.last.toString(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      fontFeatures: [
                        FontFeature.tabularFigures(), // Makes numbers monospaced
                      ],
                    ),
                  ),
                ),

                const SizedBox(width: 4),

                // Subtle label
                Text(
                  'this month',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 11,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ),

        // Right arrow with improved touch target
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(colors: [
              Color(0xFF6A0DAD),
              Color(0xFF1A0A2E),
            ])
          ),
          child: IconButton(
            onPressed: (){
              setState(() {
                _focusedDay.value = DateTime(
                    _focusedDay.value.year,
                    _focusedDay.value.month + 1,
                    _focusedDay.value.day
                );
              });
              _fetchMonthlySex(forDate: _focusedDay.value);

            },
            icon: const Icon(
              Icons.arrow_forward_ios_rounded,
              color: Colors.white,
              size: 20,
            ),
            splashRadius: 20,
            constraints: const BoxConstraints(
              minWidth: 40,
              minHeight: 40,
            ),
          ),
        )
      ],
    );
  }
}


