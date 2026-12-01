import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'task_paint_helpers.dart';

/// Отрисовывает точные чертежи для примеров задач по геометрии 8 класса (п. 46–83).
bool paintGeometryTaskDiagram(Canvas canvas, Size size, String type, TaskPaintTheme t) {
  switch (type) {
    case 'geom_task_p46':
      _drawHeptagonDiagonals(canvas, size, t);
      return true;
    case 'geom_task_p47':
      _drawQuadAngles(canvas, size, t);
      return true;
    case 'geom_task_p48':
      _drawParallelogram50(canvas, size, t);
      return true;
    case 'geom_task_p49':
      _drawParallelogramSign7(canvas, size, t);
      return true;
    case 'geom_task_p50':
      _drawTrapezoidMidline6_14(canvas, size, t);
      return true;
    case 'geom_task_p51':
      _drawRectangleDiag6_8(canvas, size, t);
      return true;
    case 'geom_task_p52':
      _drawRhombusDiags12_16(canvas, size, t);
      return true;
    case 'geom_task_p53':
      _drawSquareSymmetryAxes(canvas, size, t);
      return true;
    case 'geom_task_p54':
      _drawPolygonAreas12_18_25(canvas, size, t);
      return true;
    case 'geom_task_p55':
      _drawSquareDiag8(canvas, size, t);
      return true;
    case 'geom_task_p56':
      _drawRectPerimeter28(canvas, size, t);
      return true;
    case 'geom_task_p57':
      _drawParallelogramArea10_6_30(canvas, size, t);
      return true;
    case 'geom_task_p58':
      _drawRightTriArea8_15(canvas, size, t);
      return true;
    case 'geom_task_p59':
      _drawTrapezoidArea7_13_5(canvas, size, t);
      return true;
    case 'geom_task_p60':
      _drawPythagoras13_12(canvas, size, t);
      return true;
    case 'geom_task_p61':
      _drawConversePythagoras9_40_41(canvas, size, t);
      return true;
    case 'geom_task_p62':
      _drawHeron5_5_6(canvas, size, t);
      return true;
    case 'geom_task_p63':
      _drawProportionalSegments(canvas, size, t);
      return true;
    case 'geom_task_p64':
      _drawSimilarPerimeter36(canvas, size, t);
      return true;
    case 'geom_task_p65':
      _drawSimilarAreas18_72(canvas, size, t);
      return true;
    case 'geom_task_p66':
      _drawSimilarTwoAngles(canvas, size, t);
      return true;
    case 'geom_task_p67':
      _drawSimilarSAS(canvas, size, t);
      return true;
    case 'geom_task_p68':
      _drawSimilarSSS(canvas, size, t);
      return true;
    case 'geom_task_p69':
      _drawMidline18(canvas, size, t);
      return true;
    case 'geom_task_p70':
      _drawMediansRatio15(canvas, size, t);
      return true;
    case 'geom_task_p71':
      _drawRightTriHeight4_9(canvas, size, t);
      return true;
    case 'geom_task_p74':
      _drawTrig3_5(canvas, size, t);
      return true;
    case 'geom_task_p75':
      _drawTrig30Deg16(canvas, size, t);
      return true;
    case 'geom_task_p76':
      _drawLineCircleSecant(canvas, size, t);
      return true;
    case 'geom_task_p77':
      _drawTwoCirclesTouch(canvas, size, t);
      return true;
    case 'geom_task_p78':
      _drawTangent6_10(canvas, size, t);
      return true;
    case 'geom_task_p79':
      _drawCentralAngle72(canvas, size, t);
      return true;
    case 'geom_task_p80':
      _drawInscribedCentral35(canvas, size, t);
      return true;
    case 'geom_task_p81':
      _drawIntersectingChords(canvas, size, t);
      return true;
    case 'geom_task_p82':
      _drawCircumscribedQuad5_8_9(canvas, size, t);
      return true;
    case 'geom_task_p83':
      _drawInscribedQuad74(canvas, size, t);
      return true;
    default:
      return false;
  }
}

void _drawHeptagonDiagonals(Canvas canvas, Size size, TaskPaintTheme t) {
  final c = Offset(size.width * 0.36, size.height * 0.52);
  final r = size.height * 0.38;
  final pts = List.generate(7, (i) {
    final a = -math.pi / 2 + i * 2 * math.pi / 7;
    return Offset(c.dx + r * math.cos(a), c.dy + r * math.sin(a));
  });
  final path = Path()..moveTo(pts[0].dx, pts[0].dy);
  for (int i = 1; i < 7; i++) {
    path.lineTo(pts[i].dx, pts[i].dy);
  }
  path.close();
  canvas.drawPath(path, t.fill);
  canvas.drawPath(path, t.stroke);
  for (int i = 2; i <= 5; i++) {
    drawDashedLine(canvas, pts[0], pts[i], t.auxStroke);
  }
  drawPointDot(canvas, pts[0], t.accent, t);
  drawPillLabel(canvas, 'n = 7 вершин\n5 треугольников', Offset(size.width * 0.77, size.height * 0.36), t, color: t.accent);
  drawPillLabel(canvas, 'S = (7−2)·180° = ?', Offset(size.width * 0.77, size.height * 0.66), t, color: t.primary);
}

void _drawQuadAngles(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final pA = Offset(w * 0.22, h * 0.80);
  final pB = Offset(w * 0.30, h * 0.24);
  final pC = Offset(w * 0.74, h * 0.20);
  final pD = Offset(w * 0.80, h * 0.78);
  final path = Path()..moveTo(pA.dx, pA.dy)..lineTo(pB.dx, pB.dy)..lineTo(pC.dx, pC.dy)..lineTo(pD.dx, pD.dy)..close();
  canvas.drawPath(path, t.fill);
  canvas.drawPath(path, t.stroke);
  drawAngleArc(canvas, pA, pD, pB, t.auxStroke, radius: 22);
  drawAngleArc(canvas, pB, pA, pC, t.auxStroke, radius: 22);
  drawAngleArc(canvas, pC, pB, pD, t.auxStroke, radius: 22);
  drawAngleArc(canvas, pD, pC, pA, t.secondaryStroke, radius: 22);
  drawPillLabel(canvas, '80°', Offset(pA.dx + 32, pA.dy - 18), t, color: t.primary);
  drawPillLabel(canvas, '110°', Offset(pB.dx + 30, pB.dy + 20), t, color: t.primary);
  drawPillLabel(canvas, '70°', Offset(pC.dx - 26, pC.dy + 22), t, color: t.primary);
  drawPillLabel(canvas, '?°', Offset(pD.dx - 28, pD.dy - 20), t, color: t.accent);
}

void _drawParallelogram50(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final pA = Offset(w * 0.20, h * 0.80);
  final pB = Offset(w * 0.34, h * 0.22);
  final pC = Offset(w * 0.82, h * 0.22);
  final pD = Offset(w * 0.68, h * 0.80);
  final path = Path()..moveTo(pA.dx, pA.dy)..lineTo(pB.dx, pB.dy)..lineTo(pC.dx, pC.dy)..lineTo(pD.dx, pD.dy)..close();
  canvas.drawPath(path, t.fill);
  canvas.drawPath(path, t.stroke);
  drawAngleArc(canvas, pA, pD, pB, t.auxStroke, radius: 26);
  drawAngleArc(canvas, pC, pB, pD, t.auxStroke, radius: 26);
  drawAngleArc(canvas, pB, pA, pC, t.secondaryStroke, radius: 22, count: 2);
  drawAngleArc(canvas, pD, pC, pA, t.secondaryStroke, radius: 22, count: 2);
  drawPillLabel(canvas, 'A', Offset(pA.dx - 16, pA.dy), t);
  drawPillLabel(canvas, 'B', Offset(pB.dx - 16, pB.dy - 10), t);
  drawPillLabel(canvas, 'C', Offset(pC.dx + 16, pC.dy - 10), t);
  drawPillLabel(canvas, 'D', Offset(pD.dx + 16, pD.dy), t);
  drawPillLabel(canvas, '50°', Offset(pA.dx + 38, pA.dy - 16), t, color: t.accent);
  drawPillLabel(canvas, '?', Offset(pB.dx + 28, pB.dy + 20), t, color: t.secondary);
  drawPillLabel(canvas, '?', Offset(pC.dx - 34, pC.dy + 18), t, color: t.accent);
  drawPillLabel(canvas, '?', Offset(pD.dx - 28, pD.dy - 20), t, color: t.secondary);
}

void _drawParallelogramSign7(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final pA = Offset(w * 0.22, h * 0.78);
  final pB = Offset(w * 0.34, h * 0.24);
  final pC = Offset(w * 0.78, h * 0.24);
  final pD = Offset(w * 0.66, h * 0.78);
  final path = Path()..moveTo(pA.dx, pA.dy)..lineTo(pB.dx, pB.dy)..lineTo(pC.dx, pC.dy)..lineTo(pD.dx, pD.dy)..close();
  canvas.drawPath(path, t.fill);
  canvas.drawPath(path, t.stroke);
  // Highlight AB and CD
  canvas.drawLine(pA, pB, t.auxStroke..strokeWidth = 3.2);
  canvas.drawLine(pC, pD, t.auxStroke..strokeWidth = 3.2);
  drawDashedLine(canvas, pA, pC, t.mutedStroke);
  drawPillLabel(canvas, 'A', Offset(pA.dx - 16, pA.dy), t);
  drawPillLabel(canvas, 'B', Offset(pB.dx - 16, pB.dy - 10), t);
  drawPillLabel(canvas, 'C', Offset(pC.dx + 16, pC.dy - 10), t);
  drawPillLabel(canvas, 'D', Offset(pD.dx + 16, pD.dy), t);
  drawPillLabel(canvas, '7 см', Offset((pA.dx + pB.dx) / 2 - 22, (pA.dy + pB.dy) / 2), t, color: t.accent);
  drawPillLabel(canvas, '7 см', Offset((pC.dx + pD.dx) / 2 + 22, (pC.dy + pD.dy) / 2), t, color: t.accent);
  drawPillLabel(canvas, 'AB ∥ CD и AB = CD', Offset(w * 0.50, h * 0.12), t, color: t.secondary);
}

void _drawTrapezoidMidline6_14(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final pA = Offset(w * 0.18, h * 0.78);
  final pB = Offset(w * 0.36, h * 0.24);
  final pC = Offset(w * 0.66, h * 0.24);
  final pD = Offset(w * 0.84, h * 0.78);
  final path = Path()..moveTo(pA.dx, pA.dy)..lineTo(pB.dx, pB.dy)..lineTo(pC.dx, pC.dy)..lineTo(pD.dx, pD.dy)..close();
  canvas.drawPath(path, t.fill);
  canvas.drawPath(path, t.stroke);
  final pM = Offset((pA.dx + pB.dx) / 2, (pA.dy + pB.dy) / 2);
  final pN = Offset((pC.dx + pD.dx) / 2, (pC.dy + pD.dy) / 2);
  canvas.drawLine(pM, pN, t.auxStroke..strokeWidth = 2.6);
  drawPointDot(canvas, pM, t.accent, t);
  drawPointDot(canvas, pN, t.accent, t);
  drawPillLabel(canvas, '6 см', Offset((pB.dx + pC.dx) / 2, pB.dy - 14), t, color: t.primary);
  drawPillLabel(canvas, '14 см', Offset((pA.dx + pD.dx) / 2, pA.dy + 14), t, color: t.primary);
  drawPillLabel(canvas, 'MN = ?', Offset((pM.dx + pN.dx) / 2, pM.dy - 14), t, color: t.accent);
}

void _drawRectangleDiag6_8(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final rect = Rect.fromCenter(center: Offset(w * 0.48, h * 0.50), width: w * 0.46, height: h * 0.54);
  canvas.drawRect(rect, t.fill);
  canvas.drawRect(rect, t.stroke);
  drawRightAngleMarker(canvas, rect.bottomLeft, const Offset(1, 0), const Offset(0, -1), t.mutedStroke);
  canvas.drawLine(rect.bottomLeft, rect.topRight, t.auxStroke..strokeWidth = 2.6);
  drawPillLabel(canvas, '8 см', Offset(rect.center.dx, rect.bottom + 14), t, color: t.primary);
  drawPillLabel(canvas, '6 см', Offset(rect.left - 24, rect.center.dy), t, color: t.primary);
  drawPillLabel(canvas, 'd = ?', Offset(rect.center.dx - 10, rect.center.dy - 12), t, color: t.accent);
}

void _drawRhombusDiags12_16(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final cx = w * 0.46, cy = h * 0.50;
  final rx = w * 0.26, ry = h * 0.34;
  final pL = Offset(cx - rx, cy);
  final pT = Offset(cx, cy - ry);
  final pR = Offset(cx + rx, cy);
  final pB = Offset(cx, cy + ry);
  final path = Path()..moveTo(pL.dx, pL.dy)..lineTo(pT.dx, pT.dy)..lineTo(pR.dx, pR.dy)..lineTo(pB.dx, pB.dy)..close();
  canvas.drawPath(path, t.fill);
  canvas.drawPath(path, t.stroke);
  drawDashedLine(canvas, pL, pR, t.secondaryStroke);
  drawDashedLine(canvas, pT, pB, t.secondaryStroke);
  drawRightAngleMarker(canvas, Offset(cx, cy), const Offset(1, 0), const Offset(0, -1), t.auxStroke);
  drawPillLabel(canvas, '6 см', Offset(cx, cy - ry * 0.52), t, color: t.secondary, fontSize: 10.5);
  drawPillLabel(canvas, '8 см', Offset(cx + rx * 0.52, cy + 12), t, color: t.secondary, fontSize: 10.5);
  drawPillLabel(canvas, 'a = ?', Offset((pT.dx + pR.dx) / 2 + 22, (pT.dy + pR.dy) / 2 - 10), t, color: t.accent);
  drawPillLabel(canvas, 'd₁ = 12, d₂ = 16', Offset(w * 0.82, h * 0.20), t, color: t.primary, fontSize: 10.5);
}

void _drawSquareSymmetryAxes(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final s = h * 0.56;
  final cx = w * 0.42, cy = h * 0.50;
  final rect = Rect.fromCenter(center: Offset(cx, cy), width: s, height: s);
  canvas.drawRect(rect, t.fill);
  canvas.drawRect(rect, t.stroke);
  final ext = 16.0;
  drawDashedLine(canvas, Offset(cx, rect.top - ext), Offset(cx, rect.bottom + ext), t.auxStroke);
  drawDashedLine(canvas, Offset(rect.left - ext, cy), Offset(rect.right + ext, cy), t.auxStroke);
  drawDashedLine(canvas, Offset(rect.left - ext, rect.top - ext), Offset(rect.right + ext, rect.bottom + ext), t.secondaryStroke);
  drawDashedLine(canvas, Offset(rect.left - ext, rect.bottom + ext), Offset(rect.right + ext, rect.top - ext), t.secondaryStroke);
  drawPillLabel(canvas, '2 серединные\n+ 2 диагональные\n= 4 оси', Offset(w * 0.78, cy), t, color: t.accent);
}

void _drawPolygonAreas12_18_25(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final p1 = Offset(w * 0.16, h * 0.76);
  final p2 = Offset(w * 0.30, h * 0.22);
  final p3 = Offset(w * 0.62, h * 0.18);
  final p4 = Offset(w * 0.84, h * 0.52);
  final p5 = Offset(w * 0.68, h * 0.82);
  final poly = Path()..moveTo(p1.dx, p1.dy)..lineTo(p2.dx, p2.dy)..lineTo(p3.dx, p3.dy)..lineTo(p4.dx, p4.dy)..lineTo(p5.dx, p5.dy)..close();
  canvas.drawPath(poly, t.fill);
  canvas.drawPath(poly, t.stroke);
  drawDashedLine(canvas, p1, p3, t.auxStroke);
  drawDashedLine(canvas, p1, p4, t.auxStroke);
  drawPillLabel(canvas, 'S₁ = 12', Offset(w * 0.35, h * 0.38), t, color: t.primary);
  drawPillLabel(canvas, 'S₂ = 18', Offset(w * 0.54, h * 0.45), t, color: t.secondary);
  drawPillLabel(canvas, 'S₃ = 25', Offset(w * 0.62, h * 0.70), t, color: t.accent);
}

void _drawSquareDiag8(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final s = h * 0.58;
  final rect = Rect.fromCenter(center: Offset(w * 0.44, h * 0.50), width: s, height: s);
  canvas.drawRect(rect, t.fill);
  canvas.drawRect(rect, t.stroke);
  canvas.drawLine(rect.bottomLeft, rect.topRight, t.auxStroke..strokeWidth = 2.6);
  drawRightAngleMarker(canvas, rect.bottomRight, const Offset(-1, 0), const Offset(0, -1), t.mutedStroke);
  drawPillLabel(canvas, 'd = 8 см', Offset(rect.center.dx - 6, rect.center.dy - 10), t, color: t.accent);
  drawPillLabel(canvas, 'S = d² / 2 = ?', Offset(w * 0.78, h * 0.50), t, color: t.primary);
}

void _drawRectPerimeter28(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final rect = Rect.fromCenter(center: Offset(w * 0.48, h * 0.50), width: w * 0.48, height: h * 0.48);
  canvas.drawRect(rect, t.fill);
  canvas.drawRect(rect, t.stroke);
  drawPillLabel(canvas, 'x + 2', Offset(rect.center.dx, rect.bottom + 14), t, color: t.primary);
  drawPillLabel(canvas, 'x', Offset(rect.left - 18, rect.center.dy), t, color: t.primary);
  drawPillLabel(canvas, 'P = 28 см\nS = ?', Offset(rect.center.dx, rect.center.dy), t, color: t.accent);
}

void _drawParallelogramArea10_6_30(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final pA = Offset(w * 0.18, h * 0.78);
  final pB = Offset(w * 0.36, h * 0.28);
  final pC = Offset(w * 0.82, h * 0.28);
  final pD = Offset(w * 0.64, h * 0.78);
  final path = Path()..moveTo(pA.dx, pA.dy)..lineTo(pB.dx, pB.dy)..lineTo(pC.dx, pC.dy)..lineTo(pD.dx, pD.dy)..close();
  canvas.drawPath(path, t.fill);
  canvas.drawPath(path, t.stroke);
  final pH = Offset(pB.dx, pA.dy);
  drawDashedLine(canvas, pB, pH, t.auxStroke);
  drawRightAngleMarker(canvas, pH, const Offset(1, 0), const Offset(0, -1), t.auxStroke);
  drawAngleArc(canvas, pA, pD, pB, t.secondaryStroke, radius: 24);
  drawPillLabel(canvas, '30°', Offset(pA.dx + 34, pA.dy - 14), t, color: t.secondary);
  drawPillLabel(canvas, '6 см', Offset((pA.dx + pB.dx) / 2 - 22, (pA.dy + pB.dy) / 2), t, color: t.primary);
  drawPillLabel(canvas, '10 см', Offset((pA.dx + pD.dx) / 2 + 10, pA.dy + 14), t, color: t.primary);
  drawPillLabel(canvas, 'h', Offset(pB.dx + 12, (pB.dy + pH.dy) / 2), t, color: t.accent);
}

void _drawRightTriArea8_15(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final pC = Offset(w * 0.24, h * 0.80);
  final pA = Offset(w * 0.76, h * 0.80);
  final pB = Offset(w * 0.24, h * 0.22);
  final path = Path()..moveTo(pC.dx, pC.dy)..lineTo(pA.dx, pA.dy)..lineTo(pB.dx, pB.dy)..close();
  canvas.drawPath(path, t.fill);
  canvas.drawPath(path, t.stroke);
  drawRightAngleMarker(canvas, pC, const Offset(1, 0), const Offset(0, -1), t.auxStroke);
  drawPillLabel(canvas, '8 см', Offset(pC.dx - 24, (pC.dy + pB.dy) / 2), t, color: t.primary);
  drawPillLabel(canvas, '15 см', Offset((pC.dx + pA.dx) / 2, pC.dy + 14), t, color: t.primary);
  drawPillLabel(canvas, 'S = ?', Offset(w * 0.42, h * 0.62), t, color: t.accent);
}

void _drawTrapezoidArea7_13_5(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final pA = Offset(w * 0.20, h * 0.78);
  final pB = Offset(w * 0.36, h * 0.24);
  final pC = Offset(w * 0.66, h * 0.24);
  final pD = Offset(w * 0.82, h * 0.78);
  final path = Path()..moveTo(pA.dx, pA.dy)..lineTo(pB.dx, pB.dy)..lineTo(pC.dx, pC.dy)..lineTo(pD.dx, pD.dy)..close();
  canvas.drawPath(path, t.fill);
  canvas.drawPath(path, t.stroke);
  final pH = Offset(pB.dx, pA.dy);
  drawDashedLine(canvas, pB, pH, t.auxStroke);
  drawRightAngleMarker(canvas, pH, const Offset(1, 0), const Offset(0, -1), t.auxStroke);
  drawPillLabel(canvas, '7 см', Offset((pB.dx + pC.dx) / 2, pB.dy - 14), t, color: t.primary);
  drawPillLabel(canvas, '13 см', Offset((pA.dx + pD.dx) / 2, pA.dy + 14), t, color: t.primary);
  drawPillLabel(canvas, 'h = 5 см', Offset(pB.dx + 28, (pB.dy + pH.dy) / 2), t, color: t.accent);
}

void _drawPythagoras13_12(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final pC = Offset(w * 0.24, h * 0.80);
  final pA = Offset(w * 0.74, h * 0.80);
  final pB = Offset(w * 0.24, h * 0.22);
  final path = Path()..moveTo(pC.dx, pC.dy)..lineTo(pA.dx, pA.dy)..lineTo(pB.dx, pB.dy)..close();
  canvas.drawPath(path, t.fill);
  canvas.drawPath(path, t.stroke);
  drawRightAngleMarker(canvas, pC, const Offset(1, 0), const Offset(0, -1), t.auxStroke);
  drawPillLabel(canvas, '12 см', Offset(pC.dx - 26, (pC.dy + pB.dy) / 2), t, color: t.primary);
  drawPillLabel(canvas, '13 см', Offset((pA.dx + pB.dx) / 2 + 24, (pA.dy + pB.dy) / 2 - 10), t, color: t.primary);
  drawPillLabel(canvas, 'b = ?', Offset((pC.dx + pA.dx) / 2, pC.dy + 14), t, color: t.accent);
}

void _drawConversePythagoras9_40_41(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final pC = Offset(w * 0.20, h * 0.76);
  final pA = Offset(w * 0.82, h * 0.76);
  final pB = Offset(w * 0.20, h * 0.30);
  final path = Path()..moveTo(pC.dx, pC.dy)..lineTo(pA.dx, pA.dy)..lineTo(pB.dx, pB.dy)..close();
  canvas.drawPath(path, t.fill);
  canvas.drawPath(path, t.stroke);
  drawPillLabel(canvas, '9', Offset(pC.dx - 16, (pC.dy + pB.dy) / 2), t, color: t.primary);
  drawPillLabel(canvas, '40', Offset((pC.dx + pA.dx) / 2, pC.dy + 14), t, color: t.primary);
  drawPillLabel(canvas, '41', Offset((pA.dx + pB.dx) / 2 + 12, (pA.dy + pB.dy) / 2 - 12), t, color: t.primary);
  drawPillLabel(canvas, '90° ?', Offset(pC.dx + 24, pC.dy - 18), t, color: t.accent);
}

void _drawHeron5_5_6(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final pA = Offset(w * 0.22, h * 0.78);
  final pB = Offset(w * 0.50, h * 0.22);
  final pC = Offset(w * 0.78, h * 0.78);
  final path = Path()..moveTo(pA.dx, pA.dy)..lineTo(pB.dx, pB.dy)..lineTo(pC.dx, pC.dy)..close();
  canvas.drawPath(path, t.fill);
  canvas.drawPath(path, t.stroke);
  drawPillLabel(canvas, '5 см', Offset((pA.dx + pB.dx) / 2 - 20, (pA.dy + pB.dy) / 2), t, color: t.primary);
  drawPillLabel(canvas, '5 см', Offset((pC.dx + pB.dx) / 2 + 20, (pC.dy + pB.dy) / 2), t, color: t.primary);
  drawPillLabel(canvas, '6 см', Offset((pA.dx + pC.dx) / 2, pA.dy + 14), t, color: t.primary);
  drawPillLabel(canvas, 'p = 8, S = ?', Offset(w * 0.50, h * 0.58), t, color: t.accent);
}

void _drawProportionalSegments(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final y1 = h * 0.34, y2 = h * 0.68;
  // Row 1: AB and A1B1
  canvas.drawLine(Offset(w * 0.14, y1), Offset(w * 0.36, y1), t.stroke);
  drawPointDot(canvas, Offset(w * 0.14, y1), t.primary, t);
  drawPointDot(canvas, Offset(w * 0.36, y1), t.primary, t);
  drawPillLabel(canvas, 'AB = 6 см', Offset(w * 0.25, y1 - 16), t, color: t.primary);

  canvas.drawLine(Offset(w * 0.52, y1), Offset(w * 0.86, y1), t.secondaryStroke);
  drawPointDot(canvas, Offset(w * 0.52, y1), t.secondary, t);
  drawPointDot(canvas, Offset(w * 0.86, y1), t.secondary, t);
  drawPillLabel(canvas, 'A₁B₁ = 10 см', Offset(w * 0.69, y1 - 16), t, color: t.secondary);

  // Row 2: CD and C1D1
  canvas.drawLine(Offset(w * 0.14, y2), Offset(w * 0.44, y2), t.stroke);
  drawPointDot(canvas, Offset(w * 0.14, y2), t.primary, t);
  drawPointDot(canvas, Offset(w * 0.44, y2), t.primary, t);
  drawPillLabel(canvas, 'CD = 9 см', Offset(w * 0.29, y2 - 16), t, color: t.primary);

  canvas.drawLine(Offset(w * 0.52, y2), Offset(w * 0.90, y2), t.auxStroke);
  drawPointDot(canvas, Offset(w * 0.52, y2), t.accent, t);
  drawPointDot(canvas, Offset(w * 0.90, y2), t.accent, t);
  drawPillLabel(canvas, 'C₁D₁ = ?', Offset(w * 0.71, y2 - 16), t, color: t.accent);
}

void _drawSimilarPerimeter36(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final a1 = Offset(w * 0.12, h * 0.78), b1 = Offset(w * 0.20, h * 0.44), c1 = Offset(w * 0.34, h * 0.78);
  final p1 = Path()..moveTo(a1.dx, a1.dy)..lineTo(b1.dx, b1.dy)..lineTo(c1.dx, c1.dy)..close();
  canvas.drawPath(p1, t.fill);
  canvas.drawPath(p1, t.stroke);
  drawPillLabel(canvas, '3, 4, 5\nP₁ = 12', Offset(w * 0.23, h * 0.65), t, color: t.primary, fontSize: 10.5);

  drawArrow(canvas, Offset(w * 0.39, h * 0.54), Offset(w * 0.49, h * 0.54), t.auxStroke);
  drawPillLabel(canvas, '× k', Offset(w * 0.44, h * 0.42), t, color: t.accent);

  final a2 = Offset(w * 0.54, h * 0.82), b2 = Offset(w * 0.68, h * 0.20), c2 = Offset(w * 0.88, h * 0.82);
  final p2 = Path()..moveTo(a2.dx, a2.dy)..lineTo(b2.dx, b2.dy)..lineTo(c2.dx, c2.dy)..close();
  canvas.drawPath(p2, t.secondaryFill);
  canvas.drawPath(p2, t.secondaryStroke);
  drawPillLabel(canvas, 'P₂ = 36 см\nk = ?', Offset(w * 0.71, h * 0.62), t, color: t.secondary);
}

void _drawSimilarAreas18_72(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final p1 = Path()
    ..moveTo(w * 0.14, h * 0.76)
    ..lineTo(w * 0.25, h * 0.42)
    ..lineTo(w * 0.36, h * 0.76)
    ..close();
  canvas.drawPath(p1, t.fill);
  canvas.drawPath(p1, t.stroke);
  drawPillLabel(canvas, 'S₁ = 18', Offset(w * 0.25, h * 0.64), t, color: t.primary);

  final p2 = Path()
    ..moveTo(w * 0.50, h * 0.82)
    ..lineTo(w * 0.68, h * 0.20)
    ..lineTo(w * 0.86, h * 0.82)
    ..close();
  canvas.drawPath(p2, t.auxFill);
  canvas.drawPath(p2, t.auxStroke);
  drawPillLabel(canvas, 'S₂ = 72', Offset(w * 0.68, h * 0.62), t, color: t.accent);
  drawPillLabel(canvas, 'S₂ / S₁ = k²', Offset(w * 0.44, h * 0.26), t, color: t.secondary);
}

void _drawSimilarTwoAngles(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final a = Offset(w * 0.10, h * 0.78), b = Offset(w * 0.24, h * 0.20), c = Offset(w * 0.44, h * 0.78);
  canvas.drawPath(Path()..moveTo(a.dx, a.dy)..lineTo(b.dx, b.dy)..lineTo(c.dx, c.dy)..close(), t.fill);
  canvas.drawPath(Path()..moveTo(a.dx, a.dy)..lineTo(b.dx, b.dy)..lineTo(c.dx, c.dy)..close(), t.stroke);
  drawAngleArc(canvas, a, c, b, t.auxStroke, radius: 18);
  drawAngleArc(canvas, b, a, c, t.secondaryStroke, radius: 16, count: 2);
  drawPillLabel(canvas, '40°', Offset(a.dx + 28, a.dy - 14), t, color: t.accent, fontSize: 10);
  drawPillLabel(canvas, '75°', Offset(b.dx + 4, b.dy + 28), t, color: t.secondary, fontSize: 10);
  drawPillLabel(canvas, '8', Offset((a.dx + b.dx) / 2 - 12, (a.dy + b.dy) / 2), t, color: t.primary, fontSize: 10.5);
  drawPillLabel(canvas, '10', Offset((b.dx + c.dx) / 2 + 14, (b.dy + c.dy) / 2), t, color: t.primary, fontSize: 10.5);

  final d = Offset(w * 0.58, h * 0.78), e = Offset(w * 0.66, h * 0.44), f = Offset(w * 0.84, h * 0.78);
  canvas.drawPath(Path()..moveTo(d.dx, d.dy)..lineTo(e.dx, e.dy)..lineTo(f.dx, f.dy)..close(), t.secondaryFill);
  canvas.drawPath(Path()..moveTo(d.dx, d.dy)..lineTo(e.dx, e.dy)..lineTo(f.dx, f.dy)..close(), t.secondaryStroke);
  drawAngleArc(canvas, d, f, e, t.auxStroke, radius: 15);
  drawAngleArc(canvas, e, d, f, t.secondaryStroke, radius: 13, count: 2);
  drawPillLabel(canvas, '40°', Offset(d.dx + 22, d.dy - 12), t, color: t.accent, fontSize: 10);
  drawPillLabel(canvas, '75°', Offset(e.dx + 4, e.dy + 22), t, color: t.secondary, fontSize: 10);
  drawPillLabel(canvas, '4', Offset((d.dx + e.dx) / 2 - 12, (d.dy + e.dy) / 2), t, color: t.secondary, fontSize: 10.5);
  drawPillLabel(canvas, 'EF = ?', Offset((e.dx + f.dx) / 2 + 22, (e.dy + f.dy) / 2 - 6), t, color: t.accent, fontSize: 10.5);
}

void _drawSimilarSAS(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final a = Offset(w * 0.12, h * 0.78), b = Offset(w * 0.22, h * 0.24), c = Offset(w * 0.44, h * 0.78);
  canvas.drawPath(Path()..moveTo(a.dx, a.dy)..lineTo(b.dx, b.dy)..lineTo(c.dx, c.dy)..close(), t.fill);
  canvas.drawPath(Path()..moveTo(a.dx, a.dy)..lineTo(b.dx, b.dy)..lineTo(c.dx, c.dy)..close(), t.stroke);
  drawAngleArc(canvas, a, c, b, t.auxStroke, radius: 20);
  drawPillLabel(canvas, '50°', Offset(a.dx + 30, a.dy - 14), t, color: t.accent, fontSize: 10.5);
  drawPillLabel(canvas, '6', Offset((a.dx + b.dx) / 2 - 12, (a.dy + b.dy) / 2), t, color: t.primary);
  drawPillLabel(canvas, '9', Offset((a.dx + c.dx) / 2, a.dy + 14), t, color: t.primary);

  final a1 = Offset(w * 0.60, h * 0.78), b1 = Offset(w * 0.65, h * 0.48), c1 = Offset(w * 0.80, h * 0.78);
  canvas.drawPath(Path()..moveTo(a1.dx, a1.dy)..lineTo(b1.dx, b1.dy)..lineTo(c1.dx, c1.dy)..close(), t.secondaryFill);
  canvas.drawPath(Path()..moveTo(a1.dx, a1.dy)..lineTo(b1.dx, b1.dy)..lineTo(c1.dx, c1.dy)..close(), t.secondaryStroke);
  drawAngleArc(canvas, a1, c1, b1, t.auxStroke, radius: 16);
  drawPillLabel(canvas, '50°', Offset(a1.dx + 24, a1.dy - 12), t, color: t.accent, fontSize: 10);
  drawPillLabel(canvas, '2', Offset((a1.dx + b1.dx) / 2 - 12, (a1.dy + b1.dy) / 2), t, color: t.secondary);
  drawPillLabel(canvas, '3', Offset((a1.dx + c1.dx) / 2, a1.dy + 14), t, color: t.secondary);
  drawPillLabel(canvas, '6/2 = 9/3 = 3', Offset(w * 0.68, h * 0.22), t, color: t.accent);
}

void _drawSimilarSSS(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final a1 = Offset(w * 0.14, h * 0.78), b1 = Offset(w * 0.24, h * 0.44), c1 = Offset(w * 0.36, h * 0.78);
  canvas.drawPath(Path()..moveTo(a1.dx, a1.dy)..lineTo(b1.dx, b1.dy)..lineTo(c1.dx, c1.dy)..close(), t.fill);
  canvas.drawPath(Path()..moveTo(a1.dx, a1.dy)..lineTo(b1.dx, b1.dy)..lineTo(c1.dx, c1.dy)..close(), t.stroke);
  drawPillLabel(canvas, '5, 7, 9', Offset(w * 0.25, h * 0.65), t, color: t.primary);

  final a2 = Offset(w * 0.52, h * 0.82), b2 = Offset(w * 0.68, h * 0.20), c2 = Offset(w * 0.86, h * 0.82);
  canvas.drawPath(Path()..moveTo(a2.dx, a2.dy)..lineTo(b2.dx, b2.dy)..lineTo(c2.dx, c2.dy)..close(), t.secondaryFill);
  canvas.drawPath(Path()..moveTo(a2.dx, a2.dy)..lineTo(b2.dx, b2.dy)..lineTo(c2.dx, c2.dy)..close(), t.secondaryStroke);
  drawPillLabel(canvas, '15, 21, 27\n(× 3)', Offset(w * 0.69, h * 0.60), t, color: t.secondary);
}

void _drawMidline18(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final a = Offset(w * 0.20, h * 0.80), b = Offset(w * 0.46, h * 0.20), c = Offset(w * 0.80, h * 0.80);
  canvas.drawPath(Path()..moveTo(a.dx, a.dy)..lineTo(b.dx, b.dy)..lineTo(c.dx, c.dy)..close(), t.fill);
  canvas.drawPath(Path()..moveTo(a.dx, a.dy)..lineTo(b.dx, b.dy)..lineTo(c.dx, c.dy)..close(), t.stroke);
  final m = Offset((a.dx + b.dx) / 2, (a.dy + b.dy) / 2);
  final n = Offset((b.dx + c.dx) / 2, (b.dy + c.dy) / 2);
  canvas.drawLine(m, n, t.auxStroke..strokeWidth = 2.6);
  drawPointDot(canvas, m, t.accent, t);
  drawPointDot(canvas, n, t.accent, t);
  drawPillLabel(canvas, 'M', Offset(m.dx - 14, m.dy), t, color: t.accent);
  drawPillLabel(canvas, 'N', Offset(n.dx + 14, n.dy), t, color: t.accent);
  drawPillLabel(canvas, 'MN = ?', Offset((m.dx + n.dx) / 2, m.dy - 14), t, color: t.accent);
  drawPillLabel(canvas, 'AC = 18 см', Offset((a.dx + c.dx) / 2, a.dy + 14), t, color: t.primary);
}

void _drawMediansRatio15(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final a = Offset(w * 0.20, h * 0.82), b = Offset(w * 0.48, h * 0.18), c = Offset(w * 0.80, h * 0.82);
  canvas.drawPath(Path()..moveTo(a.dx, a.dy)..lineTo(b.dx, b.dy)..lineTo(c.dx, c.dy)..close(), t.fill);
  canvas.drawPath(Path()..moveTo(a.dx, a.dy)..lineTo(b.dx, b.dy)..lineTo(c.dx, c.dy)..close(), t.stroke);
  final mAC = Offset((a.dx + c.dx) / 2, (a.dy + c.dy) / 2);
  final mAB = Offset((a.dx + b.dx) / 2, (a.dy + b.dy) / 2);
  final mBC = Offset((b.dx + c.dx) / 2, (b.dy + c.dy) / 2);
  drawDashedLine(canvas, a, mBC, t.mutedStroke);
  drawDashedLine(canvas, c, mAB, t.mutedStroke);
  canvas.drawLine(b, mAC, t.auxStroke..strokeWidth = 2.5);
  final centroid = Offset((a.dx + b.dx + c.dx) / 3, (a.dy + b.dy + c.dy) / 3);
  drawPointDot(canvas, centroid, t.accent, t);
  drawPillLabel(canvas, '2 части', Offset(b.dx + 34, (b.dy + centroid.dy) / 2), t, color: t.accent, fontSize: 10.5);
  drawPillLabel(canvas, '1 часть', Offset(mAC.dx + 34, (centroid.dy + mAC.dy) / 2), t, color: t.secondary, fontSize: 10.5);
  drawPillLabel(canvas, 'Вся медиана = 15 см', Offset(w * 0.80, h * 0.24), t, color: t.primary, fontSize: 10.5);
}

void _drawRightTriHeight4_9(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final a = Offset(w * 0.18, h * 0.76);
  final b = Offset(w * 0.82, h * 0.76);
  final hFoot = Offset(w * 0.38, h * 0.76);
  final c = Offset(w * 0.38, h * 0.22);
  canvas.drawPath(Path()..moveTo(a.dx, a.dy)..lineTo(c.dx, c.dy)..lineTo(b.dx, b.dy)..close(), t.fill);
  canvas.drawPath(Path()..moveTo(a.dx, a.dy)..lineTo(c.dx, c.dy)..lineTo(b.dx, b.dy)..close(), t.stroke);
  canvas.drawLine(c, hFoot, t.auxStroke..strokeWidth = 2.5);
  drawRightAngleMarker(canvas, hFoot, const Offset(1, 0), const Offset(0, -1), t.auxStroke);
  drawRightAngleMarker(canvas, c, a - c, b - c, t.mutedStroke, size: 10);
  drawPillLabel(canvas, '4 см', Offset((a.dx + hFoot.dx) / 2, a.dy + 14), t, color: t.primary);
  drawPillLabel(canvas, '9 см', Offset((hFoot.dx + b.dx) / 2, a.dy + 14), t, color: t.primary);
  drawPillLabel(canvas, 'h = ?', Offset(c.dx + 22, (c.dy + hFoot.dy) / 2), t, color: t.accent);
}

void _drawTrig3_5(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final pC = Offset(w * 0.24, h * 0.80);
  final pA = Offset(w * 0.76, h * 0.80);
  final pB = Offset(w * 0.24, h * 0.24);
  canvas.drawPath(Path()..moveTo(pC.dx, pC.dy)..lineTo(pA.dx, pA.dy)..lineTo(pB.dx, pB.dy)..close(), t.fill);
  canvas.drawPath(Path()..moveTo(pC.dx, pC.dy)..lineTo(pA.dx, pA.dy)..lineTo(pB.dx, pB.dy)..close(), t.stroke);
  drawRightAngleMarker(canvas, pC, const Offset(1, 0), const Offset(0, -1), t.mutedStroke);
  drawAngleArc(canvas, pA, pB, pC, t.auxStroke, radius: 26);
  drawPillLabel(canvas, 'A', Offset(pA.dx + 14, pA.dy), t, color: t.accent);
  drawPillLabel(canvas, 'a = 3', Offset(pC.dx - 24, (pC.dy + pB.dy) / 2), t, color: t.primary);
  drawPillLabel(canvas, 'c = 5', Offset((pA.dx + pB.dx) / 2 + 22, (pA.dy + pB.dy) / 2 - 8), t, color: t.primary);
  drawPillLabel(canvas, 'b = 4', Offset((pC.dx + pA.dx) / 2, pC.dy + 14), t, color: t.secondary);
}

void _drawTrig30Deg16(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final pC = Offset(w * 0.22, h * 0.80);
  final pA = Offset(w * 0.80, h * 0.80);
  final pB = Offset(w * 0.22, h * 0.28);
  canvas.drawPath(Path()..moveTo(pC.dx, pC.dy)..lineTo(pA.dx, pA.dy)..lineTo(pB.dx, pB.dy)..close(), t.fill);
  canvas.drawPath(Path()..moveTo(pC.dx, pC.dy)..lineTo(pA.dx, pA.dy)..lineTo(pB.dx, pB.dy)..close(), t.stroke);
  drawRightAngleMarker(canvas, pC, const Offset(1, 0), const Offset(0, -1), t.mutedStroke);
  drawAngleArc(canvas, pA, pB, pC, t.auxStroke, radius: 28);
  drawPillLabel(canvas, '30°', Offset(pA.dx - 38, pA.dy - 14), t, color: t.accent);
  drawPillLabel(canvas, '16 см', Offset((pA.dx + pB.dx) / 2 + 22, (pA.dy + pB.dy) / 2 - 10), t, color: t.primary);
  drawPillLabel(canvas, 'a = ?', Offset(pC.dx - 22, (pC.dy + pB.dy) / 2), t, color: t.accent);
}

void _drawLineCircleSecant(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final c = Offset(w * 0.42, h * 0.48);
  final r = h * 0.36;
  canvas.drawCircle(c, r, t.fill);
  canvas.drawCircle(c, r, t.stroke);
  drawPointDot(canvas, c, t.primary, t);
  final dy = r * 0.65;
  final yLine = c.dy + dy;
  canvas.drawLine(Offset(w * 0.14, yLine), Offset(w * 0.72, yLine), t.secondaryStroke..strokeWidth = 2.4);
  final dx = math.sqrt(r * r - dy * dy);
  drawPointDot(canvas, Offset(c.dx - dx, yLine), t.accent, t);
  drawPointDot(canvas, Offset(c.dx + dx, yLine), t.accent, t);
  drawDashedLine(canvas, c, Offset(c.dx, yLine), t.auxStroke);
  drawDashedLine(canvas, c, Offset(c.dx + r * 0.85, c.dy - r * 0.52), t.mutedStroke);
  drawPillLabel(canvas, 'd = 4', Offset(c.dx - 24, (c.dy + yLine) / 2), t, color: t.accent, fontSize: 10.5);
  drawPillLabel(canvas, 'R = 5', Offset(c.dx + 32, c.dy - 24), t, color: t.primary, fontSize: 10.5);
  drawPillLabel(canvas, 'd < R ⇒\n2 общие точки', Offset(w * 0.82, h * 0.46), t, color: t.secondary);
}

void _drawTwoCirclesTouch(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final cy = h * 0.52;
  final r1 = h * 0.16; // ~3
  final r2 = h * 0.34; // ~7
  final c1 = Offset(w * 0.28, cy);
  final c2 = Offset(c1.dx + r1 + r2, cy);
  canvas.drawCircle(c1, r1, t.fill);
  canvas.drawCircle(c1, r1, t.stroke);
  canvas.drawCircle(c2, r2, t.secondaryFill);
  canvas.drawCircle(c2, r2, t.secondaryStroke);
  drawDashedLine(canvas, c1, c2, t.auxStroke);
  drawPointDot(canvas, c1, t.primary, t);
  drawPointDot(canvas, c2, t.secondary, t);
  drawPointDot(canvas, Offset(c1.dx + r1, cy), t.accent, t);
  drawPillLabel(canvas, 'r₁=3', Offset(c1.dx, cy - r1 - 14), t, color: t.primary, fontSize: 10.5);
  drawPillLabel(canvas, 'r₂=7', Offset(c2.dx, cy - r2 - 14), t, color: t.secondary, fontSize: 10.5);
  drawPillLabel(canvas, 'd = 10 см = r₁+r₂', Offset((c1.dx + c2.dx) / 2, cy + r2 + 8), t, color: t.accent);
}

void _drawTangent6_10(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final o = Offset(w * 0.34, h * 0.50);
  final r = h * 0.30;
  canvas.drawCircle(o, r, t.fill);
  canvas.drawCircle(o, r, t.stroke);
  final b = Offset(o.dx + r * 0.45, o.dy - r * 0.89);
  final a = Offset(w * 0.80, o.dy + 12);
  canvas.drawLine(o, b, t.stroke);
  canvas.drawLine(o, a, t.secondaryStroke);
  canvas.drawLine(b, a, t.auxStroke..strokeWidth = 2.5);
  drawRightAngleMarker(canvas, b, o - b, a - b, t.auxStroke, size: 10);
  drawPointDot(canvas, o, t.primary, t);
  drawPointDot(canvas, b, t.accent, t);
  drawPointDot(canvas, a, t.secondary, t);
  drawPillLabel(canvas, 'O', Offset(o.dx - 14, o.dy), t);
  drawPillLabel(canvas, 'B', Offset(b.dx, b.dy - 14), t, color: t.accent);
  drawPillLabel(canvas, 'A', Offset(a.dx + 14, a.dy), t);
  drawPillLabel(canvas, 'r = 6', Offset((o.dx + b.dx) / 2 - 18, (o.dy + b.dy) / 2), t, color: t.primary, fontSize: 10.5);
  drawPillLabel(canvas, 'AO = 10', Offset((o.dx + a.dx) / 2, o.dy + 22), t, color: t.secondary, fontSize: 10.5);
  drawPillLabel(canvas, 'AB = ?', Offset((a.dx + b.dx) / 2 + 22, (a.dy + b.dy) / 2 - 12), t, color: t.accent, fontSize: 10.5);
}

void _drawCentralAngle72(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final o = Offset(w * 0.44, h * 0.52);
  final r = h * 0.36;
  canvas.drawCircle(o, r, t.fill);
  canvas.drawCircle(o, r, t.stroke);
  final a = Offset(o.dx - r * 0.59, o.dy + r * 0.81);
  final b = Offset(o.dx + r * 0.59, o.dy + r * 0.81);
  canvas.drawLine(o, a, t.auxStroke);
  canvas.drawLine(o, b, t.auxStroke);
  drawAngleArc(canvas, o, b, a, t.auxStroke, radius: 22);
  drawPointDot(canvas, o, t.primary, t);
  drawPillLabel(canvas, 'O', Offset(o.dx, o.dy - 14), t);
  drawPillLabel(canvas, '72°', Offset(o.dx, o.dy + 24), t, color: t.accent);
  drawPillLabel(canvas, '∪AB = 72°', Offset(w * 0.78, h * 0.50), t, color: t.secondary);
}

void _drawInscribedCentral35(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final o = Offset(w * 0.44, h * 0.52);
  final r = h * 0.38;
  canvas.drawCircle(o, r, t.fill);
  canvas.drawCircle(o, r, t.stroke);
  final a = Offset(o.dx - r * 0.57, o.dy + r * 0.82);
  final c = Offset(o.dx + r * 0.57, o.dy + r * 0.82);
  final b = Offset(o.dx - r * 0.25, o.dy - r * 0.97);
  canvas.drawLine(o, a, t.auxStroke);
  canvas.drawLine(o, c, t.auxStroke);
  canvas.drawLine(b, a, t.secondaryStroke);
  canvas.drawLine(b, c, t.secondaryStroke);
  drawAngleArc(canvas, b, a, c, t.secondaryStroke, radius: 22);
  drawAngleArc(canvas, o, c, a, t.auxStroke, radius: 18);
  drawPillLabel(canvas, '35°', Offset(b.dx + 4, b.dy + 34), t, color: t.secondary, fontSize: 10.5);
  drawPillLabel(canvas, '?°', Offset(o.dx, o.dy + 24), t, color: t.accent, fontSize: 10.5);
  drawPillLabel(canvas, 'Центральный = 2·35°', Offset(w * 0.80, h * 0.48), t, color: t.accent, fontSize: 10.5);
}

void _drawIntersectingChords(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final o = Offset(w * 0.44, h * 0.50);
  final r = h * 0.38;
  canvas.drawCircle(o, r, t.fill);
  canvas.drawCircle(o, r, t.stroke);
  final pA = Offset(o.dx - r * 0.92, o.dy - r * 0.38);
  final pB = Offset(o.dx + r * 0.92, o.dy + r * 0.38);
  final pC = Offset(o.dx + r * 0.45, o.dy - r * 0.89);
  final pD = Offset(o.dx - r * 0.55, o.dy + r * 0.83);
  canvas.drawLine(pA, pB, t.auxStroke..strokeWidth = 2.3);
  canvas.drawLine(pC, pD, t.secondaryStroke..strokeWidth = 2.3);
  final m = Offset(o.dx - 4, o.dy);
  drawPointDot(canvas, m, t.accent, t);
  drawPillLabel(canvas, '4', Offset((pA.dx + m.dx) / 2, (pA.dy + m.dy) / 2 - 12), t, color: t.accent, fontSize: 10.5);
  drawPillLabel(canvas, '9', Offset((pB.dx + m.dx) / 2, (pB.dy + m.dy) / 2 + 12), t, color: t.accent, fontSize: 10.5);
  drawPillLabel(canvas, '6', Offset((pC.dx + m.dx) / 2 + 12, (pC.dy + m.dy) / 2), t, color: t.secondary, fontSize: 10.5);
  drawPillLabel(canvas, '?', Offset((pD.dx + m.dx) / 2 - 14, (pD.dy + m.dy) / 2), t, color: t.secondary, fontSize: 10.5);
  drawPillLabel(canvas, '4·9 = 6·MD', Offset(w * 0.82, h * 0.48), t, color: t.primary, fontSize: 10.5);
}

void _drawCircumscribedQuad5_8_9(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final o = Offset(w * 0.44, h * 0.50);
  final r = h * 0.28;
  canvas.drawCircle(o, r, t.secondaryFill);
  canvas.drawCircle(o, r, t.secondaryStroke);
  final pA = Offset(w * 0.20, h * 0.82);
  final pB = Offset(w * 0.26, h * 0.20);
  final pC = Offset(w * 0.64, h * 0.18);
  final pD = Offset(w * 0.68, h * 0.82);
  canvas.drawPath(Path()..moveTo(pA.dx, pA.dy)..lineTo(pB.dx, pB.dy)..lineTo(pC.dx, pC.dy)..lineTo(pD.dx, pD.dy)..close(), t.stroke);
  drawPillLabel(canvas, '5', Offset(pA.dx - 12, (pA.dy + pB.dy) / 2), t, color: t.primary);
  drawPillLabel(canvas, '8', Offset((pB.dx + pC.dx) / 2, pB.dy - 14), t, color: t.primary);
  drawPillLabel(canvas, '9', Offset(pD.dx + 14, (pC.dy + pD.dy) / 2), t, color: t.primary);
  drawPillLabel(canvas, '?', Offset((pA.dx + pD.dx) / 2, pA.dy + 14), t, color: t.accent);
  drawPillLabel(canvas, '5 + 9 = 8 + ?', Offset(w * 0.83, h * 0.50), t, color: t.accent, fontSize: 10.5);
}

void _drawInscribedQuad74(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final o = Offset(w * 0.46, h * 0.50);
  final r = h * 0.38;
  canvas.drawCircle(o, r, t.fill);
  canvas.drawCircle(o, r, t.mutedStroke);
  final pA = Offset(o.dx - r * 0.86, o.dy + r * 0.50);
  final pB = Offset(o.dx - r * 0.45, o.dy - r * 0.89);
  final pC = Offset(o.dx + r * 0.86, o.dy - r * 0.50);
  final pD = Offset(o.dx + r * 0.55, o.dy + r * 0.83);
  canvas.drawPath(Path()..moveTo(pA.dx, pA.dy)..lineTo(pB.dx, pB.dy)..lineTo(pC.dx, pC.dy)..lineTo(pD.dx, pD.dy)..close(), t.stroke);
  drawAngleArc(canvas, pA, pD, pB, t.auxStroke, radius: 20);
  drawAngleArc(canvas, pC, pB, pD, t.secondaryStroke, radius: 20);
  drawPillLabel(canvas, '74°', Offset(pA.dx + 28, pA.dy - 12), t, color: t.accent);
  drawPillLabel(canvas, '∠C = ?', Offset(pC.dx - 32, pC.dy + 14), t, color: t.secondary);
  drawPillLabel(canvas, '∠A + ∠C = 180°', Offset(w * 0.82, h * 0.50), t, color: t.primary, fontSize: 10.5);
}
