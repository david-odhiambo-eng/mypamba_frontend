import 'package:flutter/material.dart';
import 'package:mypamba/constants/color_consts.dart';
import 'package:table_calendar/table_calendar.dart';
import '../sharedPreference/shared_prefs.dart';

class EditDates extends StatefulWidget {
  const EditDates({super.key});

  @override
  State<EditDates> createState() => _EditDatesState();
}

class _EditDatesState extends State<EditDates> {
  late final TextEditingController _periodLengthController = TextEditingController();
  late final TextEditingController _cycleLengthController = TextEditingController();
  late DateTime _focusedDay = DateTime.now();
  final DateTime _firstDate = DateTime(2000, 01, 10);
  final DateTime _lastDate = DateTime(2100, 01, 01);
  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime? _selectedDay;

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

  Map<String, DateTime> _calculateNextPeriodAndOvulation({
    required DateTime selectedDate,
    required int periodLength,
    required int cycleLength,
  }) {
    final DateTime nextPeriodStartDate = selectedDate.add(Duration(days: cycleLength));
    final DateTime nextOvulationDate = nextPeriodStartDate.subtract(Duration(days: 14));
    return {
      'nextPeriod': nextPeriodStartDate,
      'ovulationDate': nextOvulationDate,
    };
  }

  Future<String?> _getUserId() => getUserId();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Center(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF2A1B3D), Color(0xFF2A1B3D)], // solid
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      _buildHeader(),
                      const SizedBox(height: 24),
                      _buildMainCard(),
                    ],
                  ),
                ),
              ),
            ),
          )
      ),
      backgroundColor: backgroundColor,
    );
  }

  // Extracted header for clarity
  Widget _buildHeader() {
    return Container(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Colors.purple, Color(0xFF2A1B3D)],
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
                'Edit the details below',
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
          colors: [Colors.purple, Color(0xFF2A1B3D)],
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
              quiz: 'First Day of Last Period',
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
              quiz: 'Period Duration',
              buttonInfo: 'Enter Days',
              icon: Icons.timer,
            ),
            const SizedBox(height: 20),
            _buildQuizItem(
              onTap: () => _capturePeriodAndCycleLength(
                controller: _cycleLengthController,
                dayDescription: 'Between 28 - 35 days',
                hint: 'e.g., 28',
              ),
              quiz: 'Cycle Length',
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
                gradient: LinearGradient(colors: _purpleGradientButtons),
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
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            GestureDetector(
              onTap: onTap,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: _purpleGradientButtons),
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
          colors: [Colors.purple, Color(0xFF2A1B3D)],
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
        onPressed: () {
          // Placeholder action – shows a confirmation message
          _showMessage(message: 'Details saved (demo)', color: Colors.green);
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
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.calculate, color: Colors.white, size: 24),
            SizedBox(width: 8),
            Text(
              'Save Changes',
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
                      colors: [_purpleGradient[2], _purpleGradient[1]],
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
                                if (dayDescription.contains('28 - 35') && (value < 28 || value > 35)) {
                                  setState(() => errorText = 'Cycle length must be 28–35 days');
                                  return;
                                }
                                // Success: update original controller and close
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
                      colors: [_purpleGradient[2], _purpleGradient[1]],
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
                          lastDay: _lastDate,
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