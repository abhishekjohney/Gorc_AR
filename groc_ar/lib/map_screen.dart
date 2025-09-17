import 'package:flutter/material.dart';
import 'dart:math' as math;

class MapScreen extends StatefulWidget {
  @override
  State<MapScreen> createState() => _MapScreenState();
}


class _MapScreenState extends State<MapScreen> {
  int? selectedAisle;

  // Define aisles and sections as rectangles and polygons
  final List<Rect> bakeryRects = [
    Rect.fromLTWH(20, 20, 60, 40),
    Rect.fromLTWH(20, 70, 60, 40),
    Rect.fromLTWH(20, 120, 60, 40),
  ];
  final List<Rect> checkoutRects = [
    Rect.fromLTWH(110, 260, 180, 30),
  ];
  final Rect officeRect = Rect.fromLTWH(110, 300, 180, 30);
  final Rect cartsRect = Rect.fromLTWH(320, 260, 40, 30);
  final Rect entranceRect = Rect.fromLTWH(320, 300, 40, 30);
  final List<Rect> clothingRects = [
    Rect.fromLTWH(270, 120, 90, 60), // Moved right and reduced width
  ];
  final List<Rect> electronicRects = [
    Rect.fromLTWH(270, 20, 90, 40),
    Rect.fromLTWH(270, 70, 90, 40),
  ];
  final List<Rect> aisles = [
    Rect.fromLTWH(100, 120, 20, 100), // A1
    Rect.fromLTWH(130, 120, 20, 100), // A2
    Rect.fromLTWH(160, 120, 20, 100), // A3
    Rect.fromLTWH(190, 120, 20, 100), // A4
    Rect.fromLTWH(220, 120, 20, 100), // A5
    Rect.fromLTWH(250, 120, 20, 100), // A6, spaced from clothing
  ];

  void _handleTapDown(TapDownDetails details) {
    final localPosition = details.localPosition;
    for (int i = 0; i < aisles.length; i++) {
      if (aisles[i].contains(localPosition)) {
        setState(() {
          selectedAisle = i;
        });
        return;
      }
    }
    setState(() {
      selectedAisle = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: Text(selectedAisle != null ? 'Aisle ${selectedAisle! + 1} Selected' : 'Supermarket Map', style: TextStyle(color: Colors.blue)),
        centerTitle: true,
      ),
      body: Center(
        child: GestureDetector(
          onTapDown: _handleTapDown,
          child: CustomPaint(
            size: Size(400, 350),
            painter: DetailedSupermarketMapPainter(
              bakeryRects: bakeryRects,
              checkoutRects: checkoutRects,
              officeRect: officeRect,
              cartsRect: cartsRect,
              entranceRect: entranceRect,
              clothingRects: clothingRects,
              electronicRects: electronicRects,
              aisles: aisles,
              selectedAisle: selectedAisle,
            ),
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(Icons.navigation, color: Colors.blue),
            SizedBox(width: 12),
            Expanded(
              child: Text(selectedAisle != null ? 'Navigate to Aisle ${selectedAisle! + 1}' : 'Tap an aisle to select', style: TextStyle(fontSize: 16)),
            ),
            TextButton(
              onPressed: selectedAisle != null ? () {} : null,
              child: Text('Go', style: TextStyle(color: selectedAisle != null ? Colors.blue : Colors.grey)),
            ),
          ],
        ),
      ),
    );
  }
}

class DetailedSupermarketMapPainter extends CustomPainter {
  final List<Rect> bakeryRects;
  final List<Rect> checkoutRects;
  final Rect officeRect;
  final Rect cartsRect;
  final Rect entranceRect;
  final List<Rect> clothingRects;
  final List<Rect> electronicRects;
  final List<Rect> aisles;
  final int? selectedAisle;

  DetailedSupermarketMapPainter({
    required this.bakeryRects,
    required this.checkoutRects,
    required this.officeRect,
    required this.cartsRect,
    required this.entranceRect,
    required this.clothingRects,
    required this.electronicRects,
    required this.aisles,
    required this.selectedAisle,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final sectionPaint = Paint()..color = Colors.blue.shade300;
    final aislePaint = Paint()..color = Colors.green.shade400;
    final selectedPaint = Paint()..color = Colors.blue.withOpacity(0.5);
    final borderPaint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    final checkoutPaint = Paint()..color = Colors.green.shade200;
    final officePaint = Paint()..color = Colors.grey.shade600;
    final cartsPaint = Paint()..color = Colors.blue.shade100;
    final entrancePaint = Paint()..color = Colors.blue.shade100;

    // Draw bakery
    for (var rect in bakeryRects) {
      canvas.drawRect(rect, sectionPaint);
      canvas.drawRect(rect, borderPaint);
      _drawLabel(canvas, rect, 'Bakery');
    }
    // Draw electronics
    for (var rect in electronicRects) {
      canvas.drawRect(rect, sectionPaint);
      canvas.drawRect(rect, borderPaint);
      _drawLabel(canvas, rect, 'Electronic');
    }
    // Draw clothing
    for (var rect in clothingRects) {
      canvas.drawRect(rect, sectionPaint);
      canvas.drawRect(rect, borderPaint);
      _drawLabel(canvas, rect, 'Clothing');
    }
    // Draw checkout
    for (var rect in checkoutRects) {
      canvas.drawRect(rect, checkoutPaint);
      canvas.drawRect(rect, borderPaint);
      _drawLabel(canvas, rect, 'CheckOut', color: Colors.green.shade900);
    }
    // Draw office
    canvas.drawRect(officeRect, officePaint);
    canvas.drawRect(officeRect, borderPaint);
    _drawLabel(canvas, officeRect, 'Office', color: Colors.white);
    // Draw carts
    canvas.drawRect(cartsRect, cartsPaint);
    canvas.drawRect(cartsRect, borderPaint);
    _drawLabel(canvas, cartsRect, 'Carts', fontSize: 10);
    // Draw entrance
    canvas.drawRect(entranceRect, entrancePaint);
    canvas.drawRect(entranceRect, borderPaint);
    _drawLabel(canvas, entranceRect, 'Exit / Entrance', fontSize: 10);

    // Draw aisles
    for (int i = 0; i < aisles.length; i++) {
      canvas.drawRect(aisles[i], i == selectedAisle ? selectedPaint : aislePaint);
      canvas.drawRect(aisles[i], borderPaint);
      _drawLabel(canvas, aisles[i], 'A${i + 1}', fontSize: 12);
    }

    // Draw customer flow (dashed line)
    _drawDashedLine(canvas, Offset(340, 315), Offset(340, 275)); // Entrance to carts
    _drawDashedLine(canvas, Offset(340, 275), Offset(310, 275)); // Carts to checkout
    _drawDashedLine(canvas, Offset(310, 275), Offset(210, 275)); // Checkout to aisles
    _drawDashedLine(canvas, Offset(210, 275), Offset(210, 170)); // Up to aisles
    _drawDashedLine(canvas, Offset(210, 170), Offset(180, 170)); // Loop in aisles
    _drawDashedLine(canvas, Offset(180, 170), Offset(180, 220)); // Down in aisles
    _drawDashedLine(canvas, Offset(180, 220), Offset(210, 220)); // Back to checkout

    // Draw navigation arrow to selected aisle
    if (selectedAisle != null) {
      final arrowStart = Offset(size.width / 2, size.height - 20);
      final arrowEnd = aisles[selectedAisle!].center;
      final arrowPaint = Paint()
        ..color = Colors.blue
        ..strokeWidth = 4;
      canvas.drawLine(arrowStart, arrowEnd, arrowPaint);
      // Draw arrow head
      final angle = (arrowEnd - arrowStart).direction;
      final arrowHeadLength = 16.0;
      final arrowHeadAngle = 0.5;
      final p1 = arrowEnd + Offset.fromDirection(angle - arrowHeadAngle, arrowHeadLength);
      final p2 = arrowEnd + Offset.fromDirection(angle + arrowHeadAngle, arrowHeadLength);
      canvas.drawLine(arrowEnd, p1, arrowPaint);
      canvas.drawLine(arrowEnd, p2, arrowPaint);
    }
  }

  void _drawLabel(Canvas canvas, Rect rect, String text, {Color color = Colors.black, double fontSize = 14}) {
    final textSpan = TextSpan(
      text: text,
      style: TextStyle(color: color, fontSize: fontSize, fontWeight: FontWeight.bold),
    );
    final tp = TextPainter(text: textSpan, textDirection: TextDirection.ltr);
    tp.layout(maxWidth: rect.width - 4);
    tp.paint(canvas, rect.topLeft + Offset(4, 4));
  }

  void _drawDashedLine(Canvas canvas, Offset start, Offset end, {double dashWidth = 6, double dashSpace = 4}) {
    final paint = Paint()
      ..color = Colors.black
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
    double dx = end.dx - start.dx;
    double dy = end.dy - start.dy;
    double distance = math.sqrt(dx * dx + dy * dy);
    double dashCount = distance / (dashWidth + dashSpace);
    double xStep = dx / dashCount;
    double yStep = dy / dashCount;
    double x = start.dx, y = start.dy;
    for (int i = 0; i < dashCount; i++) {
      final p1 = Offset(x, y);
      final p2 = Offset(x + xStep * (dashWidth / (dashWidth + dashSpace)), y + yStep * (dashWidth / (dashWidth + dashSpace)));
      canvas.drawLine(p1, p2, paint);
      x += xStep;
      y += yStep;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
