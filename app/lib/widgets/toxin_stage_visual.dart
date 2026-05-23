import 'package:flutter/material.dart';
import 'package:quivow_app/core/constants.dart';
import 'package:quivow_app/core/theme/app_theme.dart';
import 'package:quivow_app/domain/progress_calculator.dart';

/// F2 toxin drain visual — asset when present, [CustomPainter] fallback.
class ToxinStageVisual extends StatelessWidget {
  const ToxinStageVisual({
    required this.stageIndex,
    super.key,
    this.height = 220,
  });

  final int stageIndex;
  final double height;

  @override
  Widget build(BuildContext context) {
    final path = stageAssetPath(stageIndex);
    return SizedBox(
      height: height,
      width: double.infinity,
      child: Image.asset(
        path,
        fit: BoxFit.contain,
        errorBuilder: (_, __, ___) => CustomPaint(
          painter: _ToxinDrainPainter(
            progress: stageIndex / QuivowConstants.maxStage,
          ),
          size: Size.infinite,
        ),
      ),
    );
  }
}

class _ToxinDrainPainter extends CustomPainter {
  _ToxinDrainPainter({required this.progress});

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final fillLevel = (1 - progress).clamp(0.0, 1.0);
    final cx = size.width / 2;
    final bodyTop = size.height * 0.12;
    final bodyBottom = size.height * 0.88;
    final bodyH = bodyBottom - bodyTop;

    final silhouette = Paint()
      ..color = QuivowColors.muted.withValues(alpha: 0.35)
      ..style = PaintingStyle.fill;

    final headR = size.width * 0.1;
    canvas.drawCircle(Offset(cx, bodyTop - headR * 0.3), headR, silhouette);

    final body = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(cx, bodyTop + bodyH / 2),
        width: size.width * 0.28,
        height: bodyH,
      ),
      const Radius.circular(24),
    );
    canvas.drawRRect(body, silhouette);

    final toxinTop = bodyTop + bodyH * (1 - fillLevel);
    final toxinPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          QuivowColors.toxin.withValues(alpha: 0.85),
          QuivowColors.toxinLight.withValues(alpha: 0.6),
        ],
      ).createShader(
        Rect.fromLTWH(0, toxinTop, size.width, bodyBottom - toxinTop),
      );

    canvas.save();
    canvas.clipRRect(body);
    canvas.drawRect(
      Rect.fromLTRB(0, toxinTop, size.width, bodyBottom),
      toxinPaint,
    );
    canvas.restore();

    if (fillLevel > 0.05) {
      final drip = Paint()..color = QuivowColors.toxin.withValues(alpha: 0.5);
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(cx, bodyBottom + 8),
          width: 12,
          height: 18,
        ),
        drip,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _ToxinDrainPainter old) =>
      old.progress != progress;
}
