import 'package:flutter/material.dart';

/////////* big table with for chair */////////

// determines the size of the shape
class CustomShape2Widget extends StatelessWidget {
  // final Color shapeColor2;
  // final Color circleColor2;
  const CustomShape2Widget({
    super.key,
    // required this.shapeColor2,
    // required this.circleColor2,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: SizedBox(
        width: 60,
        height: 90,
        child: CustomPaint(
          painter: DiamondShapePainter(
              // shapeColor: shapeColor2,
              // circleColor: circleColor2,
              ),
          child: const Center(
            child: Text(
              "6",
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// widget to draw custom shape
class DiamondShapePainter extends CustomPainter {
  // final Color shapeColor;
  // final Color circleColor;
  DiamondShapePainter({
    // required this.shapeColor,
    // required this.circleColor,
    super.repaint,
  });
  @override
  void paint(Canvas canvas, Size size) {
    // color of the main shape
    final Paint paint = Paint()..color = Colors.grey; //shapeColor

    // paint the main shape
    final Path path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(path, paint);

    // paint the circle around the shape
    final Paint circlePaint = Paint()

      // color of the circits
      ..color = Colors.blueGrey; //circleColor

    // size of the circle
    final double circleRadius = size.width * 0.20;

    final List<Offset> circlePositions = [
      const Offset(0, 0),
      Offset(size.width, 0),
      Offset(0, size.height / 2),
      Offset(size.width, size.height / 2),
      Offset(0, size.height),
      Offset(size.width, size.height),
    ];

    for (var position in circlePositions) {
      canvas.drawCircle(position, circleRadius, circlePaint);
    }
  }

  // value = flase => that mean we can't change or repaint on the shape
  @override
  bool shouldRepaint(DiamondShapePainter oldDelegate) => false;
}
