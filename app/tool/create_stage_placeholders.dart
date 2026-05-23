// ignore_for_file: avoid_print
import 'dart:convert';
import 'dart:io';

/// Minimal 1x1 lossy WebP (valid RIFF container).
final _minimalWebp = base64Decode(
  'UklGRiQAAABXRUJQVlA4IBgAAAAwAQCdASoBAAEAAQAcJaQAA3AA/vuUAAA=',
);

void main() {
  final stagesDir = Directory('assets/stages');
  if (!stagesDir.existsSync()) {
    stagesDir.createSync(recursive: true);
  }
  for (var i = 0; i < 42; i++) {
    final name = 'stage_${i.toString().padLeft(2, '0')}.webp';
    File('${stagesDir.path}/$name').writeAsBytesSync(_minimalWebp);
    print('Wrote $name');
  }
  File('${stagesDir.path}/stage_fallback.webp')
      .writeAsBytesSync(_minimalWebp);
  print('Done: 42 stage files + stage_fallback.webp');
}
