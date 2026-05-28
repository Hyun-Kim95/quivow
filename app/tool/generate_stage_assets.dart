// ignore_for_file: avoid_print
import 'dart:io';
import 'dart:math' as math;

import 'package:image/image.dart' as img;

/// Procedural F2 stage frames for local fallback.
/// If Stitch-exported frames exist, prefer those as SSOT and keep this script
/// only as a deterministic fallback generator.
void main() {
  const w = 280;
  const h = 400;
  final dir = Directory('assets/stages');
  if (!dir.existsSync()) dir.createSync(recursive: true);

  for (var i = 0; i < 42; i++) {
    final progress = i / 41;
    final fill = (1 - progress).clamp(0.0, 1.0);
    final frame = _renderFrame(w, h, fill);
    final name = 'stage_${i.toString().padLeft(2, '0')}.png';
    File('${dir.path}/$name').writeAsBytesSync(img.encodePng(frame));
    print('Wrote $name (fill ${(fill * 100).toStringAsFixed(0)}%)');
  }
  final fallback = _renderFrame(w, h, 0.05);
  File('${dir.path}/stage_fallback.png')
      .writeAsBytesSync(img.encodePng(fallback));
  print('Done: 42 procedural PNG + fallback');
}

img.Image _renderFrame(int w, int h, double fillLevel) {
  final image = img.Image(width: w, height: h);
  img.fill(image, color: img.ColorRgb8(251, 249, 246));

  final cx = w ~/ 2;
  final bodyTop = (h * 0.14).round();
  final bodyBottom = (h * 0.86).round();
  final bodyW = (w * 0.32).round();
  final headR = (w * 0.09).round();

  _fillEllipse(
    image,
    cx,
    bodyTop - headR ~/ 2,
    headR,
    headR,
    img.ColorRgb8(180, 188, 184),
  );
  _fillRoundedRect(
    image,
    cx - bodyW ~/ 2,
    bodyTop,
    bodyW,
    bodyBottom - bodyTop,
    20,
    img.ColorRgb8(200, 206, 202),
  );

  final toxinTop = bodyTop + ((bodyBottom - bodyTop) * (1 - fillLevel)).round();
  for (var y = toxinTop; y < bodyBottom; y++) {
    final t = (y - toxinTop) / math.max(1, bodyBottom - toxinTop);
    final r = (90 + 30 * t).round().clamp(0, 255);
    final g = (110 + 20 * (1 - t)).round().clamp(0, 255);
    final b = (100 + 15 * t).round().clamp(0, 255);
    for (var x = cx - bodyW ~/ 2; x < cx + bodyW ~/ 2; x++) {
      if (x >= 0 && x < w) {
        image.setPixel(x, y, img.ColorRgb8(r, g, b));
      }
    }
  }

  if (fillLevel > 0.04) {
    _fillEllipse(
      image,
      cx,
      bodyBottom + 6,
      8,
      12,
      img.ColorRgb8(90, 120, 110),
    );
  }

  return image;
}

void _fillEllipse(
  img.Image image,
  int cx,
  int cy,
  int rx,
  int ry,
  img.Color color,
) {
  for (var y = cy - ry; y <= cy + ry; y++) {
    for (var x = cx - rx; x <= cx + rx; x++) {
      final dx = (x - cx) / math.max(1, rx);
      final dy = (y - cy) / math.max(1, ry);
      if (dx * dx + dy * dy <= 1 && x >= 0 && x < image.width && y >= 0 && y < image.height) {
        image.setPixel(x, y, color);
      }
    }
  }
}

void _fillRoundedRect(
  img.Image image,
  int left,
  int top,
  int width,
  int height,
  int radius,
  img.Color color,
) {
  for (var y = top; y < top + height; y++) {
    for (var x = left; x < left + width; x++) {
      if (x >= 0 && x < image.width && y >= 0 && y < image.height) {
        image.setPixel(x, y, color);
      }
    }
  }
}
