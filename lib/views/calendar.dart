import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

import '../constants/color_consts.dart';
import '../sharedPreference/dates_prefs.dart';
import '../sharedPreference/shared_prefs.dart';
import 'insight_container.dart';

class Calendar extends StatefulWidget {
  const Calendar({super.key});

  @override
  State<Calendar> createState() => _CalendarState();
}

class _CalendarState extends State<Calendar> {
  final DateTime _firstDay = DateTime.utc(2000, 01, 01);
  final DateTime _lastDay = DateTime.utc(2100, 01, 01);
  late ValueNotifier<DateTime> _focusedDay;
  final DateTime _today = DateTime.now();
  final List<DateTime> _periodList = [];
  final List<DateTime> _ovulationList = [];
  final List<DateTime> _endOfPeriodList = [];
  final List<DateTime> _earlyOvulationList = [];
  final List<DateTime> _lateOvulationList = [];

  @override
  void initState(){
    super.initState();
    _getLocalDates();
    _focusedDay = ValueNotifier(DateTime.now());
  }

  DateTime _parsedDate(String date){
    return DateTime.parse(date);
  }

  Future<void> _getLocalDates()async{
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
    _lateOvulationList.addAll([_parsedDate(lateOvulation!),_parsedDate(lo2!),_parsedDate(lo3!),
      _parsedDate(lo4!),_parsedDate(lo5!),_parsedDate(lo6!),_parsedDate(lo7!),_parsedDate(lo8!),
      _parsedDate(lo9!),_parsedDate(lo10!),_parsedDate(lo11!),_parsedDate(lo12!),
    ]);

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
    _earlyOvulationList.addAll([
      _parsedDate(earlyOvulation!),_parsedDate(eo2!),_parsedDate(eo3!),_parsedDate(eo4!),
      _parsedDate(eo5!),_parsedDate(eo6!),_parsedDate(eo7!),_parsedDate(eo8!),
      _parsedDate(eo9!),_parsedDate(eo10!),_parsedDate(eo11!),_parsedDate(eo12!),
    ]);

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
    _ovulationList.addAll([_parsedDate(peakOvulation!),_parsedDate(no2!),_parsedDate(no3!),
      _parsedDate(no4!),_parsedDate(no5!),_parsedDate(no6!),_parsedDate(no7!),_parsedDate(no8!),
      _parsedDate(no9!),_parsedDate(no10!),_parsedDate(no11!),_parsedDate(no12!),
    ]);
    setState(() {});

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

    _periodList.addAll([_parsedDate(startOfPeriod!),_parsedDate(npm2!),_parsedDate(npm3!),
      _parsedDate(npm4!),_parsedDate(npm5!),_parsedDate(npm6!),_parsedDate(npm7!),
      _parsedDate(npm8!),_parsedDate(npm9!),_parsedDate(npm10!),_parsedDate(npm11!),_parsedDate(npm12!),
    ]);
    setState(() {});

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

    _endOfPeriodList.addAll([_parsedDate(endOfPeriod!),_parsedDate(enp2!),_parsedDate(enp3!),
      _parsedDate(enp4!),_parsedDate(enp5!),_parsedDate(enp6!),_parsedDate(enp7!),_parsedDate(enp8!),
      _parsedDate(enp9!),_parsedDate(enp10!),_parsedDate(enp11!),_parsedDate(enp12!),
    ]);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              children: [
                const Text(
                  'Your Cycle Calendar',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 24),
                ValueListenableBuilder(
                    valueListenable: _focusedDay,
                    builder: (context, value, child){
                      return _calendarHeader(value: value);
                    }
                ),
                const SizedBox(height: 20),
                _whiteCard(
                  child: ValueListenableBuilder(
                      valueListenable: _focusedDay,
                      builder: (context, value, child){
                        return _calendar(value: value);
                      }
                  ),
                ),
                const SizedBox(height: 16),
                _whiteCard(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _legendItem(
                          icon: Icons.water_drop,
                          color: Colors.red,
                          label: 'Period',
                        ),
                        _legendItem(
                          icon: Icons.egg,
                          color: Colors.teal.shade800,
                          label: 'Ovulation',
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 50),
                Center(
                  child: Text('CYCLE INSIGHTS',style: TextStyle(color: Colors.white),),
                ),
                const SizedBox(height: 16),
                _whiteCard(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      child: Row(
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
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _whiteCard({required Widget child}) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white, width: 1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: child,
    );
  }

  Widget _legendItem({
    required IconData icon,
    required Color color,
    required String label,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: 8),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _calendar({required DateTime value}) {
    return TableCalendar(
      selectedDayPredicate: (day) => isSameDay(day, _today),
      focusedDay: _focusedDay.value,
      firstDay: _firstDay,
      lastDay: _lastDay,
      calendarFormat: CalendarFormat.month,
      rowHeight: 52,
      headerVisible: false,
      availableCalendarFormats: const {CalendarFormat.month: 'Month'},
      calendarBuilders: CalendarBuilders(
          prioritizedBuilder: (context, date, focusedDay){
            bool isPeriodDate = _periodList.any((periodDate) => isSameDay(periodDate, date));
            bool isOvulationDate = _ovulationList.any((periodDate) => isSameDay(periodDate, date));
            bool isEndOfPeriodDate = _endOfPeriodList.any((periodDate) => isSameDay(periodDate, date));
            bool isEarlyOvulation = _earlyOvulationList.any((periodDate) => isSameDay(periodDate, date));
            bool isLateOvulation = _lateOvulationList.any((periodDate) => isSameDay(periodDate, date));
            if(isPeriodDate){
              return _showCyclePhase(color: Colors.red, phase: 'Period\nStart', date: date);
            }else if(isOvulationDate){
              return _showCyclePhase(color: Colors.teal.shade800, phase: 'Ovulation\nDay', date: date);
            }else if(isEndOfPeriodDate){
              return _showCyclePhase(color: Colors.red, phase: 'Period\nEnd', date: date);
            }else if(isEarlyOvulation){
              return _showCyclePhase(color: Colors.teal.shade800, phase: 'Fertile\nWindow\nStart', date: date);
            }else if(isLateOvulation){
              return _showCyclePhase(color: Colors.teal.shade800, phase: 'Fertile\nWindow\nEnd', date: date);
            }
            return null;
          }
      ),
      calendarStyle: CalendarStyle(
        markersAlignment: Alignment.bottomCenter,
        cellMargin: const EdgeInsets.all(2.0),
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
        cellPadding: EdgeInsets.zero,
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

  Widget _calendarHeader({required DateTime value}){
    return Container(
        decoration: BoxDecoration(
            shape: BoxShape.rectangle,
            border: Border.all(color: Colors.white,width: 1),
            borderRadius: BorderRadius.circular(12)
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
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
                          _focusedDay.value.month - 1,
                          _focusedDay.value.day
                      );
                    });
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
              Text(
                DateFormat.yMMMM().format(value),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                ),
              ),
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
          ),
        )
    );
  }

  Widget _showCyclePhase({
    required Color color,
    required String phase,
    required DateTime date,
  }) {
    return Container(
      margin: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: 3,
            child: Text(
              '${date.day}',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ),
          //SizedBox(height: 2,),
          Positioned(
            bottom: 4,
            left: 2,
            right: 2,
            child: Text(
              phase,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 7.5,
                fontWeight: FontWeight.w500,
                height: 1.1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}