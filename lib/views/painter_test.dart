import 'package:flutter/material.dart';
import 'package:mypamba/constants/color_consts.dart';
import 'dart:math' as math;
class PainterTest extends StatefulWidget {
  const PainterTest({super.key});

  @override
  State<PainterTest> createState() => _PainterTestState();
}

class _PainterTestState extends State<PainterTest> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: Center(
          child: Text('Custom Painter Test'),
        ),
      ),
      body: Center(
        child: CustomPaint(
          painter: PhaseDiagram(),
        ),
      ),
    );
  }
}

class PhaseDiagram extends CustomPainter{

  @override
  void paint(Canvas canvas, Size size){
    Paint innerCircle = Paint()
      ..color = Colors.white..style = PaintingStyle.fill;
    Offset center = Offset(size.width/2, size.height/2);
    canvas.drawCircle(center, 85, innerCircle);

    Paint outerCircle = Paint()
      ..color = Colors.pinkAccent..style = PaintingStyle.stroke
    ..strokeWidth = 16;
    canvas.drawCircle(center, 90, outerCircle);

    Paint periodStartArc = Paint()..color=Colors.red..strokeWidth=16..style=PaintingStyle.stroke;
    Rect pRect = Rect.fromCircle(center: center, radius: 90);
    canvas.drawArc(pRect, math.pi*1.5, math.pi*0.5, false, periodStartArc);

    Paint ovulationArc = Paint()..color=Colors.teal.shade900..strokeWidth=16..style=PaintingStyle.stroke;
    canvas.drawArc(pRect, math.pi*0.5, math.pi, false, ovulationArc);

    Paint ovulationEndArch = Paint()..color=Colors.teal..strokeWidth=16..style=PaintingStyle.stroke;
    canvas.drawArc(pRect, math.pi, math.pi*0.5, false, ovulationEndArch);

    //dot centres
    Offset pECenter = Offset((size.width/2)+64, (size.height/2)+64);
    Offset pSCenter = Offset((size.width)+64, (size.height)-64);
    Offset periodEndRectCenter = Offset((size.width/2)+132, (size.height/2)+132);
    Offset ovulationEndRectCenter = Offset((size.width/2)-132, (size.height/2)-132);
    Offset oECenter = Offset((size.width/2)-64, (size.height/2)-64);
    Offset periodStartCenter = Offset((size.width/2)+132, (size.height/2)-132);
    Offset ovulationStartCenter = Offset((size.width/2)-132, (size.height/2)+132);

    //ovulation dot circle
    Paint ovulationEndDot = Paint()..color = Colors.white..style=PaintingStyle.stroke
    ..strokeWidth=3;
    canvas.drawCircle(oECenter, 8, ovulationEndDot);

    //line for ovulation end
    Paint line = Paint()..color=Colors.white..strokeWidth=2;
    Paint periodEndRect = Paint()..color=Colors.pinkAccent..strokeWidth=2
    ..style=PaintingStyle.stroke;
    Paint ovulationEndRect = Paint()..color=Colors.teal..strokeWidth=2
      ..style=PaintingStyle.stroke;
    Paint periodStartRect = Paint()..color=Colors.red..strokeWidth=2
      ..style=PaintingStyle.stroke;
    Paint ovulationStartRect = Paint()..color=Colors.teal.shade900..strokeWidth=2
      ..style=PaintingStyle.stroke;
    Offset oECenterL = Offset((size.width/2)-64, (size.height/2)-64);
    canvas.drawLine(oECenter, oECenterL, line);
    Rect rect1 = Rect.fromCircle(center: periodEndRectCenter, radius: 40);
    Rect rect2 = Rect.fromCircle(center: ovulationEndRectCenter, radius: 40);
    Rect rect3 = Rect.fromCircle(center: periodStartCenter, radius: 40);
    Rect rect4 = Rect.fromCircle(center: ovulationStartCenter, radius: 40);
    Rect rect5 = Rect.fromCircle(center: Offset(-140, 0), radius: 40);
    canvas.drawRect(rect1, periodEndRect);
    canvas.drawRect(rect2, ovulationEndRect);
    canvas.drawRect(rect3, periodStartRect);
    canvas.drawRect(rect4, ovulationEndRect);
    canvas.drawRect(rect5, ovulationStartRect);

    //line for ovulation start
    Offset oSCenter = Offset((size.width)-64, (size.height)+64);
    Offset lineEndCenterL = Offset((size.width/2)-94, (size.height/2)+94);
    canvas.drawLine(oSCenter, lineEndCenterL, line);
    canvas.drawLine(oSCenter, -lineEndCenterL, line);

    //line for period end
    Offset periodLineEndCenter = Offset((size.width/2)+94, (size.height/2)+94);
    canvas.drawLine(pECenter, periodLineEndCenter, line);
    canvas.drawLine(pECenter, -periodLineEndCenter, line);

    //phaseDot
    Paint phaseDot = Paint()..color = Colors.white..style=PaintingStyle.stroke
      ..strokeWidth=3;
    //period end
    canvas.drawCircle(pECenter, 8, phaseDot);

    //ovulation start
    canvas.drawCircle(oSCenter, 8, phaseDot);

    //ovulation end
    canvas.drawCircle(pSCenter, 8, phaseDot);

    //peak ovulation
    Offset p1 = Offset(-90, (size.height));
    Offset poCenter = Offset((0)-90, (size.height));
    canvas.drawCircle(poCenter, 8, phaseDot);
    canvas.drawLine(p1, Offset(-100, 0), line);


    final textSpan = TextSpan(
      text: 'Your Cycle\n  Satellite',
      style: TextStyle(
        color: Colors.black,
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),
    );

    final textPainter = TextPainter(
      text: textSpan,
      textDirection: TextDirection.ltr,
    );

    textPainter.layout();

    final offset = Offset(
      (size.width - textPainter.width) / 2,
      (size.height - textPainter.height) / 2,
    );

    textPainter.paint(canvas, offset);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate){
    return false;
  }
}
