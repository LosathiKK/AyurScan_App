import 'package:flutter/material.dart';

class CameraOverlay extends StatelessWidget {
  final bool isScanning;
  final Animation<double> scanAnimation;
  final Animation<double> pulseAnimation;

  const CameraOverlay({
    super.key,
    required this.isScanning,
    required this.scanAnimation,
    required this.pulseAnimation,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([scanAnimation, pulseAnimation]),
      builder: (context, child) {
        return LayoutBuilder(
          builder: (context, constraints) {
            return CustomPaint(
              painter: CameraOverlayPainter(
                isScanning: isScanning,
                scanProgress: scanAnimation.value,
                pulseScale: pulseAnimation.value,
              ),
              size: Size(constraints.maxWidth, constraints.maxHeight),
            );
          },
        );
      },
    );
  }
}

class CameraOverlayPainter extends CustomPainter {
  final bool isScanning;
  final double scanProgress;
  final double pulseScale;

  CameraOverlayPainter({
    required this.isScanning,
    required this.scanProgress,
    required this.pulseScale,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.8)
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;

    final centerX = size.width / 2;
    final centerY = size.height / 2;
    final scanSize = size.width * 0.6;
    final halfSize = scanSize / 2;

    // Draw scanning frame
    if (isScanning) {
      // Corner brackets
      final bracketLength = 30.0;
      final bracketThickness = 4.0;
      
      // Top-left corner
      canvas.drawLine(
        Offset(centerX - halfSize, centerY - halfSize),
        Offset(centerX - halfSize + bracketLength, centerY - halfSize),
        paint..strokeWidth = bracketThickness,
      );
      canvas.drawLine(
        Offset(centerX - halfSize, centerY - halfSize),
        Offset(centerX - halfSize, centerY - halfSize + bracketLength),
        paint..strokeWidth = bracketThickness,
      );

      // Top-right corner
      canvas.drawLine(
        Offset(centerX + halfSize, centerY - halfSize),
        Offset(centerX + halfSize - bracketLength, centerY - halfSize),
        paint..strokeWidth = bracketThickness,
      );
      canvas.drawLine(
        Offset(centerX + halfSize, centerY - halfSize),
        Offset(centerX + halfSize, centerY - halfSize + bracketLength),
        paint..strokeWidth = bracketThickness,
      );

      // Bottom-left corner
      canvas.drawLine(
        Offset(centerX - halfSize, centerY + halfSize),
        Offset(centerX - halfSize + bracketLength, centerY + halfSize),
        paint..strokeWidth = bracketThickness,
      );
      canvas.drawLine(
        Offset(centerX - halfSize, centerY + halfSize),
        Offset(centerX - halfSize, centerY + halfSize - bracketLength),
        paint..strokeWidth = bracketThickness,
      );

      // Bottom-right corner
      canvas.drawLine(
        Offset(centerX + halfSize, centerY + halfSize),
        Offset(centerX + halfSize - bracketLength, centerY + halfSize),
        paint..strokeWidth = bracketThickness,
      );
      canvas.drawLine(
        Offset(centerX + halfSize, centerY + halfSize),
        Offset(centerX + halfSize, centerY + halfSize - bracketLength),
        paint..strokeWidth = bracketThickness,
      );

      // Scanning line
      final scanLineY = centerY - halfSize + (scanSize * scanProgress);
      canvas.drawLine(
        Offset(centerX - halfSize, scanLineY),
        Offset(centerX + halfSize, scanLineY),
        paint
          ..color = Colors.green
          ..strokeWidth = 3.0,
      );

      // Center crosshair
      final crosshairSize = 20.0 * pulseScale;
      canvas.drawLine(
        Offset(centerX - crosshairSize, centerY),
        Offset(centerX + crosshairSize, centerY),
        paint
          ..color = Colors.green
          ..strokeWidth = 2.0,
      );
      canvas.drawLine(
        Offset(centerX, centerY - crosshairSize),
        Offset(centerX, centerY + crosshairSize),
        paint
          ..color = Colors.green
          ..strokeWidth = 2.0,
      );
    }

    // Draw instruction text
    final textPainter = TextPainter(
      text: TextSpan(
        text: isScanning 
            ? 'Point camera at a plant and hold steady'
            : 'Tap the play button to start scanning',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w500,
          shadows: [
            Shadow(
              color: Colors.black,
              blurRadius: 4,
              offset: Offset(1, 1),
            ),
          ],
        ),
      ),
      textAlign: TextAlign.center,
      textDirection: TextDirection.ltr,
    );
    
    textPainter.layout(maxWidth: size.width - 40);
    textPainter.paint(
      canvas,
      Offset(
        (size.width - textPainter.width) / 2,
        size.height * 0.15,
      ),
    );
  }

  @override
  bool shouldRepaint(CameraOverlayPainter oldDelegate) {
    return oldDelegate.isScanning != isScanning ||
           oldDelegate.scanProgress != scanProgress ||
           oldDelegate.pulseScale != pulseScale;
  }
}
