import 'package:flutter/material.dart';

int shiftDate({required DateTime firstDayOfLastPeriod}) {
  final today = DateTime.now();

  // If the dates are exactly the same, no shift
  if (firstDayOfLastPeriod.year == today.year &&
      firstDayOfLastPeriod.month == today.month &&
      firstDayOfLastPeriod.day == today.day) {
    return 0;
  }

  int totalShift = 0;
  int currentYear = firstDayOfLastPeriod.year;
  int currentMonth = firstDayOfLastPeriod.month;

  // Loop through months from the start month until the month before the current month
  while (currentYear < today.year || (currentYear == today.year && currentMonth < today.month)) {
    // Get days in this specific month/year
    final daysInMonth = DateUtils.getDaysInMonth(currentYear, currentMonth);

    // Determine shift factor for this month
    int shiftForMonth;
    if (daysInMonth == 28) {
      shiftForMonth = 0;
    } else if (daysInMonth == 29) {
      shiftForMonth = 1;
    } else if (daysInMonth == 30) {
      shiftForMonth = 2;
    } else { // 31 days
      shiftForMonth = 3;
    }

    totalShift += shiftForMonth;

    // Move to next month
    if (currentMonth == 12) {
      currentMonth = 1;
      currentYear++;
    } else {
      currentMonth++;
    }
  }

  return totalShift;
}