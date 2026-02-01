import 'package:flutter/material.dart';

class Quadrilateral extends StatelessWidget {
  const Quadrilateral({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: RPSCustomPainter());
  }
}

//Copy this CustomPainter code to the Bottom of the File
class RPSCustomPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Path path_0 = Path();
    path_0.moveTo(0, 24);
    path_0.cubicTo(0, 10.7452, 10.7452, 0, 24, 0);
    path_0.lineTo(290, 0);
    path_0.cubicTo(303.255, 0, 314, 10.7452, 314, 24);
    path_0.lineTo(314, 197);
    path_0.lineTo(0, 143);
    path_0.lineTo(0, 24);
    path_0.close();

    Paint paint0Fill = Paint()..style = PaintingStyle.fill;
    paint0Fill.color = Color(0xff4FC4CB).withValues(alpha: 1.0);
    canvas.drawPath(path_0, paint0Fill);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
