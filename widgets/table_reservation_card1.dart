import 'package:flutter/material.dart';

/////////* small table with for chair */////////

// determines the size of the shape
class CustomShapeWidget extends StatelessWidget {
  // final Color shapeColor1;
  // final Color circleColor1;
  const CustomShapeWidget({
    super.key,
    // required this.shapeColor1,
    // required this.circleColor1,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: SizedBox(
        width: 65,
        height: 65,
        child: CustomPaint(
          painter: DiamondShapePainter(
              // shapeColor: shapeColor1,
              // circleColor: circleColor1,
              ),
          child: const Center(
            child: Text(
              "4",
              style: TextStyle(
                color: Colors.white,
                fontSize: 25,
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
    super.repaint,
    // required this.shapeColor,
    // required this.circleColor,
  });
  @override
  void paint(Canvas canvas, Size size) {
    // color of the main shape
    final Paint paint = Paint()..color = Colors.grey; //shapeColor;

    // paint the main shape
    final Path path = Path()
      ..moveTo(size.width / 2, 0)
      ..lineTo(size.width, size.height / 2)
      ..lineTo(size.width / 2, size.height)
      ..lineTo(0, size.height / 2)
      ..close();
    canvas.drawPath(path, paint);

    // paint the circle around the shape
    final Paint circlePaint = Paint()

      // color of the circits
      ..color = Colors.blueGrey; //circleColor;

    // size of the circle
    final double circleRadius = size.width * 0.17;

    final List<Offset> circlePositions = [
      Offset(size.width / 2, 0),
      Offset(size.width, size.height / 2),
      Offset(size.width / 2, size.height),
      Offset(0, size.height / 2),
    ];

    for (var position in circlePositions) {
      canvas.drawCircle(position, circleRadius, circlePaint);
    }
  }

  // value = flase => that mean we can't change or repaint on the shape
  @override
  bool shouldRepaint(DiamondShapePainter oldDelegate) => false;
}
