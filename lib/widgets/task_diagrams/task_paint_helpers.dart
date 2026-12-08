import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Палитра и стили для рисования векторных схем к задачам.
class TaskPaintTheme {
  final Color primary;
  final Color accent;
  final Color secondary;
  final Color text;
  final Color surface;
  final bool isDark;

  const TaskPaintTheme({
    required this.primary,
    required this.accent,
    required this.secondary,
    required this.text,
    required this.surface,
    required this.isDark,
  });

  Paint get stroke => Paint()
    ..color = primary
    ..style = PaintingStyle.stroke
    ..strokeWidth = 2.3
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round;

  Paint get fill => Paint()
    ..color = primary.withValues(alpha: isDark ? 0.16 : 0.10)
    ..style = PaintingStyle.fill;

  Paint get auxStroke => Paint()
    ..color = accent
    ..style = PaintingStyle.stroke
    ..strokeWidth = 1.9
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round;

  Paint get auxFill => Paint()
    ..color = accent.withValues(alpha: isDark ? 0.18 : 0.12)
    ..style = PaintingStyle.fill;

  Paint get secondaryStroke => Paint()
    ..color = secondary
    ..style = PaintingStyle.stroke
    ..strokeWidth = 2.0
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round;

  Paint get secondaryFill => Paint()
    ..color = secondary.withValues(alpha: isDark ? 0.18 : 0.12)
    ..style = PaintingStyle.fill;

  Paint get mutedStroke => Paint()
    ..color = text.withValues(alpha: 0.45)
    ..style = PaintingStyle.stroke
    ..strokeWidth = 1.4
    ..strokeCap = StrokeCap.round;
}

/// Подпись с контрастной плашкой (поддерживает компактные подписи на чертежах).
void drawPillLabel(
  Canvas canvas,
  String text,
  Offset centerOrTopLeft,
  TaskPaintTheme t, {
  Color? color,
  double fontSize = 11.5,
  bool centered = true,
  Color? bgColor,
}) {
  final labelColor = color ?? t.text;
  final tp = TextPainter(
    text: TextSpan(
      text: text,
      style: TextStyle(
        color: labelColor,
        fontSize: fontSize,
        fontWeight: FontWeight.w700,
        height: 1.15,
      ),
    ),
    textAlign: centered ? TextAlign.center : TextAlign.left,
    textDirection: TextDirection.ltr,
  )..layout();

  const padH = 5.5;
  const padV = 2.5;
  final topLeft = centered
      ? Offset(centerOrTopLeft.dx - tp.width / 2, centerOrTopLeft.dy - tp.height / 2)
      : centerOrTopLeft;

  final rect = RRect.fromRectAndRadius(
    Rect.fromLTWH(
      topLeft.dx - padH,
      topLeft.dy - padV,
      tp.width + padH * 2,
      tp.height + padV * 2,
    ),
    const Radius.circular(6),
  );

  final bg = bgColor ?? (t.isDark ? const Color(0xFF131726) : Colors.white).withValues(alpha: 0.94);
  canvas.drawRRect(rect, Paint()..color = bg);
  canvas.drawRRect(
    rect,
    Paint()
      ..color = (color ?? (t.isDark ? const Color(0xFF2D3652) : const Color(0xFFCBD5E1)))
          .withValues(alpha: color != null ? 0.45 : 0.7)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.9,
  );
  tp.paint(canvas, topLeft);
}

/// Обычный текст без рамки (для осей, заголовков блоков).
void drawPlainText(
  Canvas canvas,
  String text,
  Offset pos,
  TaskPaintTheme t, {
  Color? color,
  double fontSize = 11,
  FontWeight fontWeight = FontWeight.w700,
  bool centered = true,
}) {
  final tp = TextPainter(
    text: TextSpan(
      text: text,
      style: TextStyle(
        color: color ?? t.text.withValues(alpha: 0.85),
        fontSize: fontSize,
        fontWeight: fontWeight,
      ),
    ),
    textAlign: centered ? TextAlign.center : TextAlign.left,
    textDirection: TextDirection.ltr,
  )..layout();

  final drawPos = centered
      ? Offset(pos.dx - tp.width / 2, pos.dy - tp.height / 2)
      : pos;
  tp.paint(canvas, drawPos);
}

/// Пунктирная линия между двумя точками.
void drawDashedLine(
  Canvas canvas,
  Offset p1,
  Offset p2,
  Paint paint, {
  double dashLength = 6,
  double gapLength = 4,
}) {
  final delta = p2 - p1;
  final dist = delta.distance;
  if (dist < 1) return;
  final dir = delta / dist;
  double progress = 0;
  while (progress < dist) {
    final end = math.min(progress + dashLength, dist);
    canvas.drawLine(p1 + dir * progress, p1 + dir * end, paint);
    progress += dashLength + gapLength;
  }
}

/// Стрелка от p1 к p2.
void drawArrow(
  Canvas canvas,
  Offset p1,
  Offset p2,
  Paint paint, {
  double headLength = 9,
  double headAngle = 0.45,
}) {
  canvas.drawLine(p1, p2, paint);
  final angle = math.atan2(p2.dy - p1.dy, p2.dx - p1.dx);
  final left = Offset(
    p2.dx - headLength * math.cos(angle - headAngle),
    p2.dy - headLength * math.sin(angle - headAngle),
  );
  final right = Offset(
    p2.dx - headLength * math.cos(angle + headAngle),
    p2.dy - headLength * math.sin(angle + headAngle),
  );
  final head = Path()
    ..moveTo(left.dx, left.dy)
    ..lineTo(p2.dx, p2.dy)
    ..lineTo(right.dx, right.dy);
  canvas.drawPath(head, paint);
}

/// Знак прямого угла 90°.
void drawRightAngleMarker(
  Canvas canvas,
  Offset vertex,
  Offset dirA,
  Offset dirB,
  Paint paint, {
  double size = 11,
}) {
  final uA = dirA / (dirA.distance == 0 ? 1 : dirA.distance);
  final uB = dirB / (dirB.distance == 0 ? 1 : dirB.distance);
  final p1 = vertex + uA * size;
  final p2 = vertex + uA * size + uB * size;
  final p3 = vertex + uB * size;
  final path = Path()
    ..moveTo(p1.dx, p1.dy)
    ..lineTo(p2.dx, p2.dy)
    ..lineTo(p3.dx, p3.dy);
  canvas.drawPath(path, paint);
}

/// Дуга угла при вершине vertex между направлениями pA и pB.
void drawAngleArc(
  Canvas canvas,
  Offset vertex,
  Offset pA,
  Offset pB,
  Paint paint, {
  double radius = 22,
  int count = 1,
}) {
  var a1 = math.atan2(pA.dy - vertex.dy, pA.dx - vertex.dx);
  var a2 = math.atan2(pB.dy - vertex.dy, pB.dx - vertex.dx);
  var sweep = a2 - a1;
  while (sweep > math.pi) {
    sweep -= 2 * math.pi;
  }
  while (sweep < -math.pi) {
    sweep += 2 * math.pi;
  }
  for (int i = 0; i < count; i++) {
    canvas.drawArc(
      Rect.fromCircle(center: vertex, radius: radius + i * 4.5),
      a1,
      sweep,
      false,
      paint,
    );
  }
}

/// Точка с обводкой.
void drawPointDot(Canvas canvas, Offset p, Color color, TaskPaintTheme t, {double r = 4.2, bool hollow = false}) {
  if (hollow) {
    canvas.drawCircle(p, r, Paint()..color = t.isDark ? const Color(0xFF131B2E) : Colors.white);
    canvas.drawCircle(
      p,
      r,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2,
    );
  } else {
    canvas.drawCircle(p, r, Paint()..color = color);
    canvas.drawCircle(
      p,
      r,
      Paint()
        ..color = t.isDark ? const Color(0xFF131B2E) : Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4,
    );
  }
}

/// Оси координат (x, y) с сеткой.
Offset drawCoordinateAxes(
  Canvas canvas,
  Size size,
  TaskPaintTheme t, {
  double minX = -5,
  double maxX = 5,
  double minY = -4,
  double maxY = 4,
  String xLabel = 'x',
  String yLabel = 'y',
}) {
  const padL = 28.0;
  const padR = 24.0;
  const padT = 18.0;
  const padB = 20.0;
  final plotW = size.width - padL - padR;
  final plotH = size.height - padT - padB;

  Offset toPx(double x, double y) {
    final nx = (x - minX) / (maxX - minX);
    final ny = (maxY - y) / (maxY - minY);
    return Offset(padL + nx * plotW, padT + ny * plotH);
  }

  final gridPaint = Paint()
    ..color = t.text.withValues(alpha: 0.08)
    ..strokeWidth = 1;

  for (int gx = minX.ceil(); gx <= maxX.floor(); gx++) {
    final p1 = toPx(gx.toDouble(), minY);
    final p2 = toPx(gx.toDouble(), maxY);
    canvas.drawLine(p1, p2, gridPaint);
  }
  for (int gy = minY.ceil(); gy <= maxY.floor(); gy++) {
    final p1 = toPx(minX, gy.toDouble());
    final p2 = toPx(maxX, gy.toDouble());
    canvas.drawLine(p1, p2, gridPaint);
  }

  final origin = toPx(0, 0);
  final axisPaint = Paint()
    ..color = t.text.withValues(alpha: 0.55)
    ..strokeWidth = 1.6
    ..strokeCap = StrokeCap.round;

  // X axis
  final y0 = origin.dy.clamp(padT, size.height - padB);
  drawArrow(canvas, Offset(padL - 8, y0), Offset(size.width - padR + 10, y0), axisPaint, headLength: 7);
  drawPlainText(canvas, xLabel, Offset(size.width - padR + 14, y0 - 10), t, fontSize: 11);

  // Y axis
  final x0 = origin.dx.clamp(padL, size.width - padR);
  drawArrow(canvas, Offset(x0, size.height - padB + 8), Offset(x0, padT - 8), axisPaint, headLength: 7);
  drawPlainText(canvas, yLabel, Offset(x0 + 11, padT - 8), t, fontSize: 11);

  if (minX <= 0 && maxX >= 0 && minY <= 0 && maxY >= 0) {
    drawPlainText(canvas, '0', Offset(origin.dx - 9, origin.dy + 10), t, fontSize: 10);
  }

  return origin;
}

/// Числовая прямая со стрелкой вправо.
void drawNumberLineBase(Canvas canvas, Size size, TaskPaintTheme t, {double yFrac = 0.55}) {
  final y = size.height * yFrac;
  final axisPaint = Paint()
    ..color = t.text.withValues(alpha: 0.65)
    ..strokeWidth = 2.0
    ..strokeCap = StrokeCap.round;
  drawArrow(canvas, Offset(size.width * 0.08, y), Offset(size.width * 0.92, y), axisPaint, headLength: 8);
  drawPlainText(canvas, 'x', Offset(size.width * 0.94, y - 10), t, fontSize: 11.5);
}

/// Рисует ровную таблицу с сеткой линий и выделенной шапкой на Canvas.
void drawCanvasTable(
  Canvas canvas,
  Rect rect,
  List<List<String>> rows,
  TaskPaintTheme t, {
  double fontSize = 10.5,
  bool headerRow = true,
  List<double>? colFractions,
}) {
  if (rows.isEmpty) return;
  final rowCount = rows.length;
  final colCount = rows.first.length;
  if (colCount == 0) return;

  final rowH = rect.height / rowCount;
  final widths = colFractions != null && colFractions.length == colCount
      ? colFractions.map((f) => rect.width * f).toList()
      : List<double>.filled(colCount, rect.width / colCount);

  final outerRRect = RRect.fromRectAndRadius(rect, const Radius.circular(8));
  canvas.save();
  canvas.clipRRect(outerRRect);

  // Заливка фона строк
  for (int r = 0; r < rowCount; r++) {
    final top = rect.top + r * rowH;
    final rowRect = Rect.fromLTWH(rect.left, top, rect.width, rowH);
    final bg = (headerRow && r == 0)
        ? t.primary.withValues(alpha: t.isDark ? 0.28 : 0.16)
        : (r.isOdd
            ? t.surface.withValues(alpha: t.isDark ? 0.45 : 0.92)
            : t.primary.withValues(alpha: t.isDark ? 0.08 : 0.04));
    canvas.drawRect(rowRect, Paint()..color = bg);
  }

  // Внутренние разделители
  final gridPaint = Paint()
    ..color = t.primary.withValues(alpha: 0.35)
    ..strokeWidth = 1.0;

  for (int r = 1; r < rowCount; r++) {
    final y = rect.top + r * rowH;
    canvas.drawLine(Offset(rect.left, y), Offset(rect.right, y), gridPaint);
  }

  double xAcc = rect.left;
  for (int c = 0; c < colCount - 1; c++) {
    xAcc += widths[c];
    canvas.drawLine(Offset(xAcc, rect.top), Offset(xAcc, rect.bottom), gridPaint);
  }

  // Текст в ячейках
  for (int r = 0; r < rowCount; r++) {
    double curX = rect.left;
    final cy = rect.top + (r + 0.5) * rowH;
    for (int c = 0; c < colCount && c < rows[r].length; c++) {
      final cw = widths[c];
      final isHead = headerRow && r == 0;
      drawPlainText(
        canvas,
        rows[r][c],
        Offset(curX + cw / 2, cy),
        t,
        color: isHead ? t.accent : t.text,
        fontSize: fontSize,
      );
      curX += cw;
    }
  }

  canvas.restore();
  canvas.drawRRect(outerRRect, t.stroke..strokeWidth = 1.5);
}
