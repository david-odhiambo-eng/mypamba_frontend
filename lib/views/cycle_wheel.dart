
import 'dart:math';
import 'dart:math' as math;
import 'package:flutter/material.dart';

class CycleWheel extends CustomPainter {
  final int cycleLength;
  final DateTime firstDayOfLastPeriod;
  final int periodLength;
  final DateTime today;
  final int shiftFactor;

  CycleWheel({
    required this.cycleLength,
    required this.firstDayOfLastPeriod,
    required this.periodLength,
    required this.today,
    required this.shiftFactor,
  });

  late final int periodPhase = firstDayOfLastPeriod.day;
  late final DateTime _startOfPeriod = firstDayOfLastPeriod.add(Duration(days:cycleLength));
  late final DateTime _endOfPeriod =
  firstDayOfLastPeriod.add(Duration(days: periodLength));
  late final DateTime _ovulationDate =
  _startOfPeriod.add(Duration(days: 14));
  late final DateTime _startOfOvulationPhase =
  _ovulationDate.subtract(Duration(days: 5));
  late final DateTime _endOfOvulation = _ovulationDate.add(Duration(days: 5));

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final baseRadius = min(size.width, size.height) / 2;
    final outerRadius = baseRadius + 140;
    const strokeWidth = 30.0;
    final outerRect = Rect.fromCircle(center: center, radius: outerRadius);
    final segmentAngle = (2 * pi) / cycleLength;

    // DRAW SEGMENTS
    for (int i = 0; i < cycleLength; i++) {
      final dayNumber = i + 1;
      final paint = Paint()
        ..color = getColorForDay(dayNumber)
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.butt;
      final startAngle = -pi / 2 + (i * segmentAngle);
      canvas.drawArc(outerRect, startAngle, segmentAngle, false, paint);
    }

    // DIVIDERS
    final dividerPaint = Paint()
      ..color = Colors.black
      ..strokeWidth = 2;
    for (int i = 0; i < cycleLength; i++) {
      final angle = -pi / 2 + (i * segmentAngle);
      final p1 = Offset(
        center.dx + (outerRadius - strokeWidth / 2) * cos(angle),
        center.dy + (outerRadius - strokeWidth / 2) * sin(angle),
      );
      final p2 = Offset(
        center.dx + (outerRadius + strokeWidth / 2) * cos(angle),
        center.dy + (outerRadius + strokeWidth / 2) * sin(angle),
      );
      canvas.drawLine(p1, p2, dividerPaint);
    }

    // INNER WHITE CIRCLE
    canvas.drawCircle(
      center,
      outerRadius - strokeWidth,
      Paint()..color = Colors.white,
    );

    // DRAW MONTH DAYS (inner circle) – uses shiftFactor as before
    drawMonthDays(canvas, center, outerRadius - strokeWidth - 20);

    // DRAW CYCLE DAY NUMBERS (outer circle) – now independent of shiftFactor
    drawDayNumbers(canvas, center, outerRadius);

    // DRAW CURRENT MONTH IN CENTER(eg January)
    drawCurrentMonth(canvas, center);
  }

  int getDaysInMonth(DateTime date) {
    final firstDayNextMonth = (date.month == 12)
        ? DateTime(date.year + 1, 1, 1)
        : DateTime(date.year, date.month + 1, 1);
    return firstDayNextMonth.subtract(const Duration(days: 1)).day;
  }

  void drawMonthDays(Canvas canvas, Offset center, double radius) {
    final daysInMonth = getDaysInMonth(today);
    final angleStep = (2 * pi) / cycleLength;
    final circlePaint = Paint()
      ..color = Colors.black
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;
    canvas.drawCircle(center, radius, circlePaint);

    for (int i = 0; i < daysInMonth; i++) {
      // shiftFactor is used here exactly as before
      final angle = -pi / 2 + ((i + shiftFactor) * angleStep) + angleStep / 2;
      double radialOffset = 0;
      if (daysInMonth > cycleLength) {
        radialOffset = (i ~/ cycleLength) * 8.0;
      }
      final r = radius + radialOffset;
      final position = Offset(
        center.dx + r * cos(angle),
        center.dy + r * sin(angle),
      );
      final textPainter = TextPainter(
        text: TextSpan(
          text: "${i + 1}",
          style: const TextStyle(fontSize: 10, color: Colors.black),
        ),
        textDirection: TextDirection.ltr,
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(
          position.dx - textPainter.width / 2,
          position.dy - textPainter.height / 2,
        ),
      );

      if (i + 1 == today.day) {
        final dotPaint = Paint()..color = Colors.red..style = PaintingStyle.fill;
        const dotRadius = 3.0;
        const dotOffset = 8.0;
        final dotPosition = Offset(
          center.dx + (r + dotOffset) * cos(angle),
          center.dy + (r + dotOffset) * sin(angle),
        );
        canvas.drawCircle(dotPosition, dotRadius, dotPaint);
      }
    }
  }

  Color getColorForDay(int day) {
    final periodStart = periodPhase;
    final periodEnd = periodStart + periodLength - 1;
    int ovulationDay = (periodStart + 13) % cycleLength;
    if (ovulationDay == 0) ovulationDay = cycleLength;

    bool isPeriod;
    if (periodEnd <= cycleLength) {
      isPeriod = day >= periodStart && day <= periodEnd;
    } else {
      final firstPartEnd = cycleLength;
      final secondPartStart = 1;
      final secondPartEnd = periodEnd - cycleLength;
      isPeriod = (day >= periodStart && day <= firstPartEnd) ||
          (day >= secondPartStart && day <= secondPartEnd);
    }
    if (isPeriod) {
      return day == today.day ? Colors.pink.shade900 : Colors.pink;
    }

    final fertileStart = ovulationDay - 5;
    final fertileEnd = ovulationDay + 5;
    bool isFertile = false;
    if (fertileStart > 0) {
      isFertile = day >= fertileStart && day <= fertileEnd;
    } else {
      final wrappedStart = fertileStart + cycleLength;
      isFertile = (day >= 1 && day <= fertileEnd) ||
          (day >= wrappedStart && day <= cycleLength);
    }
    if (isFertile) {
      if (day == ovulationDay) {
        return day == today.day ? Colors.teal.shade900 : Colors.teal.shade800;
      }
      return day == today.day ? Colors.teal.shade700 : Colors.teal;
    }

    final pmsStart = cycleLength - 2;
    if (day >= pmsStart) {
      return day == today.day ? Colors.white : Colors.white;
    }

    if (day > (periodEnd % cycleLength) && day < fertileStart) {
      return day == today.day ? Colors.white : Colors.white;
    }

    if (day > ovulationDay && day < pmsStart) {
      return day == today.day ? Colors.white : Colors.white;
    }

    return day == today.day ? Colors.grey.shade700 : Colors.grey;
  }

  // NEW METHOD: Draw the current month in the center
  void drawCurrentMonth(Canvas canvas, Offset center) {
    final monthName = _getMonthName(today.month);

    final textPainter = TextPainter(
      text: TextSpan(
        text: monthName,
        style: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
      textDirection: TextDirection.ltr,
    );

    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(
        center.dx - textPainter.width / 2,
        center.dy - textPainter.height / 2,
      ),
    );
  }

  // Helper method to get month name
  String _getMonthName(int month) {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return months[month - 1];
  }

  // DRAW DAY NUMBERS – now ignores shiftFactor
  void drawDayNumbers(Canvas canvas, Offset center, double outerRadius) {
    final segmentAngle = (2 * pi) / cycleLength;

    // Position outer day 1 exactly where the inner circle would show
    // the date of firstDayOfLastPeriod if shiftFactor were 0.
    final targetAngle = -pi / 2 +
        ((firstDayOfLastPeriod.day - 1) * segmentAngle) +
        segmentAngle / 2;

    for (int i = 0; i < cycleLength; i++) {
      final angle = targetAngle + i * segmentAngle;
      final position = Offset(
        center.dx + outerRadius * cos(angle),
        center.dy + outerRadius * sin(angle),
      );
      final textPainter = TextPainter(
        text: TextSpan(
          text: "${i + 1}",
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        textDirection: TextDirection.ltr,
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(
          position.dx - textPainter.width / 2,
          position.dy - textPainter.height / 2,
        ),
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}



class CycleDiagram extends StatelessWidget {
  const CycleDiagram({
    super.key,
    required this.earlyOvulation,
    required this.ovulationDay,
    required this.lateOvulation,
    required this.startOfPeriod,
    required this.endOfPeriod,
    this.size = 150,
    this.onRefresh,
  });

  final DateTime earlyOvulation;
  final DateTime ovulationDay;
  final DateTime lateOvulation;
  final DateTime startOfPeriod;
  final DateTime endOfPeriod;
  final double size;
  final VoidCallback? onRefresh;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: Size(size, size),
            painter: _CyclePainter(
              earlyOvulation: earlyOvulation,
              ovulationDay: ovulationDay,
              lateOvulation: lateOvulation,
              startOfPeriod: startOfPeriod,
              endOfPeriod: endOfPeriod,
            ),
          ),
          _RefreshButton(
            size: size,
            onRefresh: onRefresh,
          ),
        ],
      ),
    );
  }
}

class _RefreshButton extends StatelessWidget {
  const _RefreshButton({
    required this.size,
    this.onRefresh,
  });

  final double size;
  final VoidCallback? onRefresh;

  @override
  Widget build(BuildContext context) {
    // Button fits inside the inner ring (innerR = size * 0.22),
    // so button diameter = size * 0.38 keeps it comfortably within that space.
    final buttonSize = size * 0.38;

    return SizedBox(
      width: buttonSize,
      height: buttonSize,
      child: Material(
        color: Colors.white,
        shape: const CircleBorder(),
        elevation: 2,
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onRefresh,
          child: Icon(
            Icons.refresh_rounded,
            color: Colors.teal,
            size: buttonSize * 0.5,
          ),
        ),
      ),
    );
  }
}

class _Segment {
  const _Segment({
    required this.label,
    required this.color,
    required this.startDeg,
    required this.sweepDeg,
    required this.labelAngleDeg,
    required this.date,
    this.pillOffset,
    this.badgeOffset,
  });

  final String label;
  final Color color;
  final double startDeg;
  final double sweepDeg;
  final double labelAngleDeg;
  final DateTime date;
  final Offset? pillOffset;
  final Offset? badgeOffset;
}

class _CyclePainter extends CustomPainter {
  _CyclePainter({
    required this.earlyOvulation,
    required this.ovulationDay,
    required this.lateOvulation,
    required this.startOfPeriod,
    required this.endOfPeriod,
  });

  final DateTime earlyOvulation;
  final DateTime ovulationDay;
  final DateTime lateOvulation;
  final DateTime startOfPeriod;
  final DateTime endOfPeriod;

  static final Color _pink = Colors.pink;
  static const Color _teal = Colors.teal;
  static final Color _teal900 = Colors.teal.shade900;

  List<_Segment> get _segments => [
    _Segment(
      label: 'Start of\nYour Period',
      color: _pink,
      startDeg: -90,
      sweepDeg: 90,
      labelAngleDeg: -45,
      date: startOfPeriod,
    ),
    _Segment(
      label: 'End of\nYour Period',
      color: _pink,
      startDeg: 0,
      sweepDeg: 90,
      labelAngleDeg: 45,
      date: endOfPeriod,
    ),
    _Segment(
      label: 'Early\nOvulation',
      color: _teal,
      startDeg: 90,
      sweepDeg: 60,
      labelAngleDeg: 120,
      date: earlyOvulation,
    ),
    _Segment(
      label: 'Approximate\nOvulation Date',
      color: _teal900,
      startDeg: 150,
      sweepDeg: 60,
      labelAngleDeg: 180,
      date: ovulationDay,
      pillOffset: const Offset(30, -18),
      badgeOffset: const Offset(30, 18),
    ),
    _Segment(
      label: 'Late\nOvulation',
      color: _teal,
      startDeg: 210,
      sweepDeg: 60,
      labelAngleDeg: 240,
      date: lateOvulation,
    ),
  ];

  static double _rad(double deg) => deg * math.pi / 180.0;

  Offset _onCircle(Offset c, double r, double deg) {
    final rad = _rad(deg);
    return Offset(c.dx + r * math.cos(rad), c.dy + r * math.sin(rad));
  }

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final outerR = size.width * 0.38;
    final innerR = size.width * 0.22;
    final arcR = (outerR + innerR) / 2;
    final strokeW = outerR - innerR;

    _drawBackgroundRing(canvas, center, arcR, strokeW);

    for (final seg in _segments) {
      _drawArc(canvas, center, arcR, strokeW, seg);
    }

    for (final seg in _segments) {
      _drawLabel(canvas, center, outerR, seg);
    }
  }

  void _drawBackgroundRing(Canvas canvas, Offset c, double r, double sw) {
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..color = const Color(0xFFF2C9D0).withOpacity(0.3)
        ..style = PaintingStyle.stroke
        ..strokeWidth = sw,
    );
  }

  void _drawArc(
      Canvas canvas,
      Offset center,
      double arcR,
      double strokeW,
      _Segment seg,
      ) {
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: arcR),
      _rad(seg.startDeg),
      _rad(seg.sweepDeg),
      false,
      Paint()
        ..color = seg.color
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeW
        ..strokeCap = StrokeCap.round,
    );

    _drawArrowHead(canvas, center, arcR, seg.startDeg + seg.sweepDeg, seg.color);
  }

  void _drawArrowHead(
      Canvas canvas,
      Offset center,
      double radius,
      double endDeg,
      Color color,
      ) {
    final rad = _rad(endDeg);
    final tip = Offset(
      center.dx + radius * math.cos(rad),
      center.dy + radius * math.sin(rad),
    );

    final tx = -math.sin(rad);
    final ty = math.cos(rad);
    const s = 7.0;

    canvas.drawPath(
      Path()
        ..moveTo(tip.dx + tx * s, tip.dy + ty * s)
        ..lineTo(
          tip.dx - tx * s * 0.4 - ty * s * 0.7,
          tip.dy - ty * s * 0.4 + tx * s * 0.7,
        )
        ..lineTo(
          tip.dx - tx * s * 0.4 + ty * s * 0.7,
          tip.dy - ty * s * 0.4 - tx * s * 0.7,
        )
        ..close(),
      Paint()
        ..color = color
        ..style = PaintingStyle.fill,
    );
  }

  void _drawLabel(
      Canvas canvas,
      Offset center,
      double outerR,
      _Segment seg,
      ) {
    final angle = seg.labelAngleDeg;

    final leaderStart = _onCircle(center, outerR + 4, angle);
    final leaderEnd = _onCircle(center, outerR + 42, angle);

    canvas.drawLine(
      leaderStart,
      leaderEnd,
      Paint()
        ..color = seg.color.withOpacity(0.8)
        ..strokeWidth = 1.2
        ..style = PaintingStyle.stroke,
    );

    canvas.drawCircle(leaderStart, 2.5, Paint()..color = seg.color);

    final basePill = _onCircle(center, outerR + 74, angle);
    final baseBadge = _onCircle(center, outerR + 112, angle);

    final pillCenter =
    seg.pillOffset != null ? basePill + seg.pillOffset! : basePill;
    final badgeCenter =
    seg.badgeOffset != null ? baseBadge + seg.badgeOffset! : baseBadge;

    _drawPill(canvas, pillCenter, seg.label, seg.color);
    _drawDateBadge(canvas, badgeCenter, _formatDate(seg.date), seg.color);
  }

  void _drawPill(Canvas canvas, Offset center, String text, Color color) {
    const w = 92.0, h = 34.0, rx = 17.0;
    final rect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: center, width: w, height: h),
      const Radius.circular(rx),
    );

    canvas.drawRRect(rect, Paint()..color = color);

    final lines = text.split('\n');
    const lineHeight = 12.0;
    final totalHeight = lines.length * lineHeight;
    final startY = center.dy - totalHeight / 2 + lineHeight / 2 - 1;

    for (int i = 0; i < lines.length; i++) {
      final tp = TextPainter(
        text: TextSpan(
          text: lines[i],
          style: const TextStyle(
            color: Colors.white,
            fontSize: 9.5,
            fontWeight: FontWeight.w600,
            height: 1.2,
          ),
        ),
        textDirection: TextDirection.ltr,
        textAlign: TextAlign.center,
      )..layout(maxWidth: w - 8);

      tp.paint(
        canvas,
        Offset(center.dx - tp.width / 2, startY + i * lineHeight),
      );
    }
  }

  void _drawDateBadge(Canvas canvas, Offset center, String text, Color color) {
    const w = 84.0, h = 22.0;
    final rect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: center, width: w, height: h),
      const Radius.circular(11),
    );

    canvas.drawRRect(rect, Paint()..color = color.withOpacity(0.12));
    canvas.drawRRect(
      rect,
      Paint()
        ..color = color.withOpacity(0.45)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.8,
    );

    final tp = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          color: Colors.white,
          fontSize: 8.5,
          fontWeight: FontWeight.w600,
        ),
      ),
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.center,
    )..layout(maxWidth: w - 6);

    tp.paint(
      canvas,
      Offset(center.dx - tp.width / 2, center.dy - tp.height / 2),
    );
  }

  String _formatDate(DateTime d) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return '${months[d.month - 1]} ${d.day}, ${d.year}';
  }

  @override
  bool shouldRepaint(_CyclePainter old) =>
      old.earlyOvulation != earlyOvulation ||
          old.ovulationDay != ovulationDay ||
          old.lateOvulation != lateOvulation ||
          old.startOfPeriod != startOfPeriod ||
          old.endOfPeriod != endOfPeriod;
}