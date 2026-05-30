import 'package:mypamba/dates/retrieve_dates.dart';

import '../sharedPreference/dates_prefs.dart';
import '../sharedPreference/shared_prefs.dart';
final DateTime today = DateTime.now().add(Duration(days: 0));
//processing dates already retrieved and stored locally
Future<List<DateTime?>> processPhaseLocalDates() async {
  final String? cycleLength = await getCycleLength();
  final int cycleDays = int.parse(cycleLength!);
  List<DateTime?> filteredDates = [];

  // Group dates by phase type (12 per group)
  final List<List<String?>> phaseGroups = [
    // Early Ovulation (12)
    [
      await getEarlyOvulationF(), await getEo2F(), await getEo3F(),
      await getEo4F(), await getEo5F(), await getEo6F(), await getEo7F(),
      await getEo8F(), await getEo9F(), await getEo10F(), await getEo11F(),
      await getEo12F(),
    ],
    // Peak Ovulation (12)
    [
      await getOvulationDateF(), await getNo2F(), await getNo3F(),
      await getNo4F(), await getNo5F(), await getNo6F(), await getNo7F(),
      await getNo8F(), await getNo9F(), await getNo10F(), await getNo11F(),
      await getNo12F(),
    ],
    // Late Ovulation (12)
    [
      await getLateOvulationF(), await getLo2F(), await getLo3F(),
      await getLo4F(), await getLo5F(), await getLo6F(), await getLo7F(),
      await getLo8F(), await getLo9F(), await getLo10F(), await getLo11F(),
      await getLo12F(),
    ],
    // Start of Period (12)
    [
      await getPeriodDateF(), await getNpm2F(), await getNpm3F(),
      await getNpm4F(), await getNpm5F(), await getNpm6F(), await getNpm7F(),
      await getNpm8F(), await getNpm9F(), await getNpm10F(), await getNpm11F(),
      await getNpm12F(),
    ],
    // End of Period (12)
    [
      await getEndOfNextPeriodF(), await getEp2F(), await getEp3F(),
      await getEp4F(), await getEp5F(), await getEp6F(), await getEp7F(),
      await getEp8F(), await getEp9F(), await getEp10F(), await getEp11F(),
      await getEp12F(),
    ],
  ];

  for (List<String?> group in phaseGroups) {
    DateTime? bestMatch;
    int bestDiff = cycleDays + 1;

    for (String? dateStr in group) {
      if (dateStr == null) continue;
      final DateTime date = DateTime.parse(dateStr);
      final int diff = (today.difference(date).inDays).abs();
      if (diff <= cycleDays && diff < bestDiff) {
        bestDiff = diff;
        bestMatch = date;
      }
    }

    filteredDates.add(bestMatch); // add even if null to preserve index order
  }

  return filteredDates; // [earlyOvulation, peakOvulation, lateOvulation, startOfPeriod, endOfPeriod]
}

//processing dates that are being retrieved from server
Future<List<DateTime?>> processPhaseServerDates(
    List<List<String?>> serverDates,
    String cycleLength
    ) async {
  final int cycleDays = int.parse(cycleLength);
  List<DateTime?> filteredDates = [];


  for (List<String?> group in serverDates) {
    DateTime? bestMatch;
    int bestDiff = cycleDays + 1;

    for (String? dateStr in group) {
      if (dateStr == null) continue;
      final DateTime date = DateTime.parse(dateStr);
      final int diff = (today.difference(date).inDays).abs();
      if (diff <= cycleDays && diff < bestDiff) {
        bestDiff = diff;
        bestMatch = date;
      }
    }

    filteredDates.add(bestMatch); // add even if null to preserve index order
  }

  return filteredDates; // [earlyOvulation, peakOvulation, lateOvulation, startOfPeriod, endOfPeriod]
}