import 'package:flutter/material.dart';

Map<String, Map<String, DateTime>> calculateNextPeriodAndOvulation({
  required DateTime selectedDate,
  required int periodLength,
  required int cycleLength,
}) {
  // Initialize lists to store all dates
  List<DateTime> periodDates = [];
  List<DateTime> ovulationDates = [];
  List<DateTime> endOfPeriodDates = [];
  List<DateTime> earlyOvulationDates = [];
  List<DateTime> lateOvulationDates = [];

  // Start with the first cycle based on selected date
  DateTime currentCycleStart = selectedDate;

  // Generate 12 months of dates
  for (int i = 0; i < 12; i++) {
    final DateTime periodStart = currentCycleStart;
    final DateTime ovulation = periodStart.subtract(Duration(days: 14));
    final DateTime endOfPeriod = periodStart.add(Duration(days: periodLength - 1));
    final DateTime earlyOvulation = ovulation.subtract(Duration(days: 2));
    final DateTime lateOvulation = ovulation.add(Duration(days: 2));

    periodDates.add(periodStart);
    ovulationDates.add(ovulation);
    endOfPeriodDates.add(endOfPeriod);
    earlyOvulationDates.add(earlyOvulation);
    lateOvulationDates.add(lateOvulation);

    // Calculate next cycle start date
    currentCycleStart = periodStart.add(Duration(days: cycleLength));
  }

  // Return with exact same structure as your original code
  return {
    'period': {
      'nextPeriod': periodDates[0],
      'monthTwo': periodDates[1],
      'monthThree': periodDates[2],
      'monthFour': periodDates[3],
      'monthFive': periodDates[4],
      'monthSix': periodDates[5],
      'monthSeven': periodDates[6],
      'monthEight': periodDates[7],
      'monthNine': periodDates[8],
      'monthTen': periodDates[9],
      'monthEleven': periodDates[10],
      'monthTwelve': periodDates[11]
    },

    'ovulation': {
      'nextOvulation': ovulationDates[0],
      'monthTwo': ovulationDates[1],
      'monthThree': ovulationDates[2],
      'monthFour': ovulationDates[3],
      'monthFive': ovulationDates[4],
      'monthSix': ovulationDates[5],
      'monthSeven': ovulationDates[6],
      'monthEight': ovulationDates[7],
      'monthNine': ovulationDates[8],
      'monthTen': ovulationDates[9],
      'monthEleven': ovulationDates[10],
      'monthTwelve': ovulationDates[11]
    },

    'endOfNextPeriod': {
      'endOfNextPeriod': endOfPeriodDates[0],
      'monthTwo': endOfPeriodDates[1],
      'monthThree': endOfPeriodDates[2],
      'monthFour': endOfPeriodDates[3],
      'monthFive': endOfPeriodDates[4],
      'monthSix': endOfPeriodDates[5],
      'monthSeven': endOfPeriodDates[6],
      'monthEight': endOfPeriodDates[7],
      'monthNine': endOfPeriodDates[8],
      'monthTen': endOfPeriodDates[9],
      'monthEleven': endOfPeriodDates[10],
      'monthTwelve': endOfPeriodDates[11]
    },

    'earlyOvulation': {
      'earlyOvulation': earlyOvulationDates[0],
      'monthTwo': earlyOvulationDates[1],
      'monthThree': earlyOvulationDates[2],
      'monthFour': earlyOvulationDates[3],
      'monthFive': earlyOvulationDates[4],
      'monthSix': earlyOvulationDates[5],
      'monthSeven': earlyOvulationDates[6],
      'monthEight': earlyOvulationDates[7],
      'monthNine': earlyOvulationDates[8],
      'monthTen': earlyOvulationDates[9],
      'monthEleven': earlyOvulationDates[10],
      'monthTwelve': earlyOvulationDates[11]
    },

    'lateOvulation': {
      'lateOvulation': lateOvulationDates[0],
      'monthTwo': lateOvulationDates[1],
      'monthThree': lateOvulationDates[2],
      'monthFour': lateOvulationDates[3],
      'monthFive': lateOvulationDates[4],
      'monthSix': lateOvulationDates[5],
      'monthSeven': lateOvulationDates[6],
      'monthEight': lateOvulationDates[7],
      'monthNine': lateOvulationDates[8],
      'monthTen': lateOvulationDates[9],
      'monthEleven': lateOvulationDates[10],
      'monthTwelve': lateOvulationDates[11]
    },
  };
}