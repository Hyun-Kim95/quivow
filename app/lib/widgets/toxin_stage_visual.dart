import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:quivow_app/core/constants.dart';
import 'package:quivow_app/core/theme/app_theme.dart';
import 'package:quivow_app/core/ui_baseline.dart';
import 'package:quivow_app/domain/progress_calculator.dart';

/// F2 toxin drain visual — asset when present, [CustomPainter] fallback.
class ToxinStageVisual extends StatefulWidget {
  const ToxinStageVisual({
    required this.stageIndex,
    super.key,
    this.height = 220,
  });

  final int stageIndex;
  final double height;

  @override
  State<ToxinStageVisual> createState() => _ToxinStageVisualState();
}

class _ToxinStageVisualState extends State<ToxinStageVisual>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final safeStage =
        widget.stageIndex.clamp(0, QuivowConstants.maxStage - 1).toInt();
    final path = stageAssetPath(safeStage);
    return Semantics(
      label: '독소 배출 스테이지 D+${safeStage + 1}',
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: widget.height,
            maxWidth: widget.height * UiBaseline.stageAspectRatio,
          ),
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              final pulse = 0.98 + (_controller.value * 0.04);
              final glowOpacity = 0.06 + (_controller.value * 0.08);
              return Transform.scale(
                scale: pulse,
                child: AspectRatio(
                  aspectRatio: UiBaseline.stageAspectRatio,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        path,
                        fit: BoxFit.contain,
                        errorBuilder: (_, __, ___) => CustomPaint(
                          painter: _ToxinDrainPainter(
                            progress: safeStage / QuivowConstants.maxStage,
                            phase: _controller.value,
                          ),
                          size: Size.infinite,
                        ),
                      ),
                      IgnorePointer(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                QuivowColors.secondaryMint
                                    .withValues(alpha: glowOpacity),
                                Colors.transparent,
                                QuivowColors.toxinLight
                                    .withValues(alpha: glowOpacity * 0.7),
                              ],
                              stops: const [0.0, 0.55, 1.0],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _ToxinDrainPainter extends CustomPainter {
  _ToxinDrainPainter({required this.progress, required this.phase});

  final double progress;
  final double phase;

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
    final wave = math.sin(phase * math.pi * 2) * 8;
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
      Rect.fromLTRB(0, toxinTop + wave, size.width, bodyBottom),
      toxinPaint,
    );
    canvas.restore();

    if (fillLevel > 0.05) {
      final drip = Paint()..color = QuivowColors.toxin.withValues(alpha: 0.5);
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(cx + wave * 0.25, bodyBottom + 8),
          width: 12,
          height: 18,
        ),
        drip,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _ToxinDrainPainter old) =>
      old.progress != progress || old.phase != phase;
}
