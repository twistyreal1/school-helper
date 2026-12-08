import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'task_paint_helpers.dart';

/// Отрисовывает графики, числовые оси, схемы движения, диаграммы Эйлера и деревья для Алгебры и Вероятности 8 кл.
bool paintAlgebraProbTaskDiagram(Canvas canvas, Size size, String type, TaskPaintTheme t) {
  switch (type) {
    // --- АЛГЕБРА 8 ---
    case 'alg_task_odz4':
      _drawNumberLineHole(canvas, size, t, valueLabel: '4', caption: 'x ≠ 4  (знаменатель ≠ 0)');
      return true;
    case 'alg_task_hyperbola':
      _drawHyperbolaPoint(canvas, size, t);
      return true;
    case 'alg_task_sets_nzqr':
      _drawNumberSetsHierarchy(canvas, size, t);
      return true;
    case 'alg_task_x2_16':
      _drawParabolaY16(canvas, size, t);
      return true;
    case 'alg_task_sqrt67':
      _drawSqrt67Line(canvas, size, t);
      return true;
    case 'alg_task_sqrt_compare':
      _drawSqrtCompareGraph(canvas, size, t);
      return true;
    case 'alg_task_rect_72':
      _drawConsecutiveRect72(canvas, size, t);
      return true;
    case 'alg_task_parabola_min':
      _drawParabolaVertexMin(canvas, size, t);
      return true;
    case 'alg_task_boat_stream':
      _drawBoatStreamScheme(canvas, size, t);
      return true;
    case 'alg_task_circle_25':
      _drawCircleEq25(canvas, size, t);
      return true;
    case 'alg_task_coincident_lines':
      _drawCoincidentLines(canvas, size, t);
      return true;
    case 'alg_task_parabola_line_sys':
      _drawParabolaLineIntersection(canvas, size, t);
      return true;
    case 'alg_task_salt_solution':
      _drawSaltMixture(canvas, size, t);
      return true;
    case 'alg_task_ineq_diff':
      _drawInequalityDiff(canvas, size, t);
      return true;
    case 'alg_task_ineq_flip':
      _drawInequalityFlip(canvas, size, t);
      return true;
    case 'alg_task_ineq_bounds':
      _drawIntervalBounds(canvas, size, t);
      return true;
    case 'alg_task_venn_union':
      _drawVennSets(canvas, size, t, leftLabel: '1, 2', midLabel: '3, 4', rightLabel: '5, 6', title: 'A ∩ B = {3, 4} | A ∪ B = {1..6}');
      return true;
    case 'alg_task_interval_m2_5':
      _drawSingleInterval(canvas, size, t, left: '-2', right: '5', leftClosed: true, rightClosed: false, label: '[-2; 5)');
      return true;
    case 'alg_task_ineq_m5':
      _drawRayInterval(canvas, size, t, value: '-5', goRight: false, closed: true, label: '(-∞; -5]');
      return true;
    case 'alg_task_sys_2_4':
      _drawSystemInterval2_4(canvas, size, t);
      return true;
    case 'alg_task_domain_gt3':
      _drawRayInterval(canvas, size, t, value: '3', goRight: true, closed: false, label: 'x > 3 ⇒ (3; +∞)');
      return true;
    case 'alg_task_zero_2x_8':
      _drawLinearZero(canvas, size, t);
      return true;
    case 'alg_task_line_points':
      _drawLineTwoPoints(canvas, size, t);
      return true;
    case 'alg_task_sqrt_lt2':
      _drawSqrtLt2(canvas, size, t);
      return true;
    case 'alg_task_floor_neg57':
      _drawFloorNeg57(canvas, size, t);
      return true;

    // --- ВЕРОЯТНОСТЬ И СТАТИСТИКА 8 ---
    case 'prob_task_subsets':
      _drawSubsetTree(canvas, size, t);
      return true;
    case 'prob_task_venn_2357':
      _drawVennSets(canvas, size, t, leftLabel: '2, 7', midLabel: '3, 5', rightLabel: '1, 9', title: 'A ∩ B = {3, 5} | A \\ B = {2, 7}');
      return true;
    case 'prob_task_intervals':
      _drawProbIntervals(canvas, size, t);
      return true;
    case 'prob_task_lunch_tree':
      _drawLunchTree(canvas, size, t);
      return true;
    case 'prob_task_two_coins':
      _drawTwoCoinsTree(canvas, size, t);
      return true;
    case 'prob_task_tetrahedron':
      _drawTetrahedronProb(canvas, size, t);
      return true;
    case 'prob_task_dice_sum5':
      _drawDiceSum5Grid(canvas, size, t);
      return true;
    case 'prob_task_target':
      _drawTargetProb(canvas, size, t);
      return true;
    case 'prob_task_balls_box':
      _drawBallsBox(canvas, size, t);
      return true;
    case 'prob_task_aces_cards':
      _drawCardsAces(canvas, size, t);
      return true;
    case 'prob_task_deviations':
      _drawDeviationsLine(canvas, size, t, nums: const [2, 5, 8], mean: 5, devs: const ['-3', '0', '+3']);
      return true;
    case 'prob_task_variance':
      _drawDeviationsLine(canvas, size, t, nums: const [1, 3, 5], mean: 3, devs: const ['(-2)²=4', '0²=0', '(+2)²=4']);
      return true;
    case 'prob_task_scatter':
      _drawScatterNeg(canvas, size, t);
      return true;

    // --- АЛГЕБРА И ВЕРОЯТНОСТЬ 7 И 9 КЛ. ---
    case 'alg7_linear_graph':
      _drawAlg7LinearGraph(canvas, size, t);
      return true;
    case 'alg7_linear_system':
      _drawAlg7LinearSystem(canvas, size, t);
      return true;
    case 'alg9_parabola_intervals':
      _drawAlg9ParabolaIntervals(canvas, size, t);
      return true;
    case 'alg9_progression':
      _drawAlg9Progression(canvas, size, t);
      return true;
    case 'prob7_charts':
      _drawProb7Charts(canvas, size, t);
      return true;
    case 'prob7_graph_degree':
      _drawProb7GraphDegree(canvas, size, t);
      return true;
    case 'prob9_prob_tree':
      _drawProb9ProbTree(canvas, size, t);
      return true;
    case 'prob9_geom_prob':
      _drawProb9GeomProb(canvas, size, t);
      return true;
    default:
      return false;
  }
}

void _drawNumberLineHole(Canvas canvas, Size size, TaskPaintTheme t, {required String valueLabel, required String caption}) {
  final w = size.width, h = size.height;
  drawNumberLineBase(canvas, size, t, yFrac: 0.48);
  final cx = w * 0.50, y = h * 0.48;
  canvas.drawLine(Offset(w * 0.14, y), Offset(cx - 5, y), t.stroke..strokeWidth = 3.2);
  canvas.drawLine(Offset(cx + 5, y), Offset(w * 0.86, y), t.stroke..strokeWidth = 3.2);
  drawPointDot(canvas, Offset(cx, y), t.accent, t, r: 5.5, hollow: true);
  drawPillLabel(canvas, valueLabel, Offset(cx, y + 22), t, color: t.accent);
  drawPillLabel(canvas, caption, Offset(w * 0.50, h * 0.20), t, color: t.primary);
}

void _drawHyperbolaPoint(Canvas canvas, Size size, TaskPaintTheme t) {
  final origin = drawCoordinateAxes(canvas, size, t, minX: -6, maxX: 6, minY: -5, maxY: 5);
  final w = size.width, h = size.height;
  final scaleX = (w - 52) / 12, scaleY = (h - 38) / 10;
  Offset px(double x, double y) => Offset(origin.dx + x * scaleX, origin.dy - y * scaleY);

  final path1 = Path(), path2 = Path();
  for (int i = 0; i <= 40; i++) {
    final xNeg = -6.0 + i * (4.0 / 40);
    final pNeg = px(xNeg, -12 / xNeg);
    if (i == 0) {
      path1.moveTo(pNeg.dx, pNeg.dy);
    } else {
      path1.lineTo(pNeg.dx, pNeg.dy);
    }
    final xPos = 2.0 + i * (4.0 / 40);
    final pPos = px(xPos, -12 / xPos);
    if (i == 0) {
      path2.moveTo(pPos.dx, pPos.dy);
    } else {
      path2.lineTo(pPos.dx, pPos.dy);
    }
  }
  canvas.drawPath(path1, t.stroke);
  canvas.drawPath(path2, t.stroke);
  final pt = px(-4, 3);
  drawDashedLine(canvas, Offset(pt.dx, origin.dy), pt, t.mutedStroke);
  drawDashedLine(canvas, Offset(origin.dx, pt.dy), pt, t.mutedStroke);
  drawPointDot(canvas, pt, t.accent, t);
  drawPillLabel(canvas, 'A(-4; 3) ∈ графику', Offset(pt.dx + 46, pt.dy - 14), t, color: t.accent, fontSize: 10.5);
}

void _drawNumberSetsHierarchy(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final sets = [
    (w * 0.72, h * 0.78, 'R — действительные', t.secondary),
    (w * 0.52, h * 0.60, 'Q — рац.', t.primary),
    (w * 0.34, h * 0.42, 'Z', t.primary),
    (w * 0.18, h * 0.25, 'N', t.primary),
  ];
  for (final s in sets) {
    final r = RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(w * 0.44, h * 0.52), width: s.$1, height: s.$2), const Radius.circular(18));
    canvas.drawRRect(r, Paint()..color = s.$4.withValues(alpha: 0.08));
    canvas.drawRRect(r, Paint()..color = s.$4.withValues(alpha: 0.55)..style = PaintingStyle.stroke..strokeWidth = 1.6);
  }
  drawPlainText(canvas, 'N', Offset(w * 0.44, h * 0.52), t, color: t.primary);
  drawPlainText(canvas, 'Z', Offset(w * 0.56, h * 0.52), t, color: t.primary);
  drawPlainText(canvas, 'Q', Offset(w * 0.66, h * 0.52), t, color: t.primary);
  drawPillLabel(canvas, '√7 − 2 ∈ R \\ Q\n(иррациональное)', Offset(w * 0.80, h * 0.28), t, color: t.accent, fontSize: 10.5);
}

void _drawParabolaY16(Canvas canvas, Size size, TaskPaintTheme t) {
  final origin = drawCoordinateAxes(canvas, size, t, minX: -6, maxX: 6, minY: -2, maxY: 20);
  final w = size.width, h = size.height;
  final sx = (w - 52) / 12, sy = (h - 38) / 22;
  Offset px(double x, double y) => Offset(origin.dx + x * sx, origin.dy - y * sy);

  final p = Path();
  for (int i = 0; i <= 50; i++) {
    final x = -4.4 + i * (8.8 / 50);
    final pt = px(x, x * x);
    if (i == 0) {
      p.moveTo(pt.dx, pt.dy);
    } else {
      p.lineTo(pt.dx, pt.dy);
    }
  }
  canvas.drawPath(p, t.stroke);
  final y16 = px(0, 16).dy;
  canvas.drawLine(Offset(w * 0.14, y16), Offset(w * 0.86, y16), t.auxStroke);
  drawPointDot(canvas, px(-4, 16), t.accent, t);
  drawPointDot(canvas, px(4, 16), t.accent, t);
  drawPillLabel(canvas, '−4', Offset(px(-4, 0).dx, origin.dy + 14), t, color: t.accent, fontSize: 10.5);
  drawPillLabel(canvas, '+4', Offset(px(4, 0).dx, origin.dy + 14), t, color: t.accent, fontSize: 10.5);
  drawPillLabel(canvas, 'x² = 16', Offset(w * 0.80, y16 - 14), t, color: t.accent, fontSize: 10.5);
}

void _drawSqrt67Line(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  drawNumberLineBase(canvas, size, t, yFrac: 0.56);
  final y = h * 0.56;
  final x8 = w * 0.28, x67 = w * 0.44, x9 = w * 0.74;
  drawPointDot(canvas, Offset(x8, y), t.primary, t);
  drawPointDot(canvas, Offset(x67, y), t.accent, t);
  drawPointDot(canvas, Offset(x9, y), t.primary, t);
  drawPillLabel(canvas, '8 = √64', Offset(x8, y - 24), t, color: t.primary, fontSize: 10.5);
  drawPillLabel(canvas, '√67', Offset(x67, y + 22), t, color: t.accent);
  drawPillLabel(canvas, '9 = √81', Offset(x9, y - 24), t, color: t.primary, fontSize: 10.5);
}

void _drawSqrtCompareGraph(Canvas canvas, Size size, TaskPaintTheme t) {
  final origin = drawCoordinateAxes(canvas, size, t, minX: -1, maxX: 20, minY: -0.5, maxY: 5);
  final w = size.width, h = size.height;
  final sx = (w - 52) / 21, sy = (h - 38) / 5.5;
  Offset px(double x, double y) => Offset(origin.dx + x * sx, origin.dy - y * sy);
  final p = Path()..moveTo(origin.dx, origin.dy);
  for (int i = 1; i <= 40; i++) {
    final x = i * (19.5 / 40);
    p.lineTo(px(x, math.sqrt(x)).dx, px(x, math.sqrt(x)).dy);
  }
  canvas.drawPath(p, t.stroke);
  final p12 = px(12, math.sqrt(12)), p18 = px(18, math.sqrt(18));
  drawPointDot(canvas, p12, t.secondary, t);
  drawPointDot(canvas, p18, t.accent, t);
  drawPillLabel(canvas, '2√3 = √12', Offset(p12.dx, p12.dy + 20), t, color: t.secondary, fontSize: 10.5);
  drawPillLabel(canvas, '3√2 = √18', Offset(p18.dx - 10, p18.dy - 18), t, color: t.accent, fontSize: 10.5);
}

void _drawConsecutiveRect72(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final rect = Rect.fromCenter(center: Offset(w * 0.48, h * 0.50), width: w * 0.46, height: h * 0.48);
  canvas.drawRect(rect, t.fill);
  canvas.drawRect(rect, t.stroke);
  drawPillLabel(canvas, 'n', Offset(rect.left - 16, rect.center.dy), t, color: t.primary);
  drawPillLabel(canvas, 'n + 1', Offset(rect.center.dx, rect.bottom + 14), t, color: t.primary);
  drawPillLabel(canvas, 'n·(n+1) = 72\n8 · 9 = 72', rect.center, t, color: t.accent);
}

void _drawParabolaVertexMin(Canvas canvas, Size size, TaskPaintTheme t) {
  final origin = drawCoordinateAxes(canvas, size, t, minX: -1, maxX: 7, minY: -1, maxY: 12);
  final w = size.width, h = size.height;
  final sx = (w - 52) / 8, sy = (h - 38) / 13;
  Offset px(double x, double y) => Offset(origin.dx + x * sx, origin.dy - y * sy);
  final p = Path();
  for (int i = 0; i <= 40; i++) {
    final x = 0.4 + i * (5.2 / 40);
    final y = (x - 3) * (x - 3) + 5;
    final pt = px(x, y);
    if (i == 0) {
      p.moveTo(pt.dx, pt.dy);
    } else {
      p.lineTo(pt.dx, pt.dy);
    }
  }
  canvas.drawPath(p, t.stroke);
  final v = px(3, 5);
  drawDashedLine(canvas, Offset(v.dx, origin.dy), v, t.mutedStroke);
  drawDashedLine(canvas, Offset(origin.dx, v.dy), v, t.mutedStroke);
  drawPointDot(canvas, v, t.accent, t);
  drawPillLabel(canvas, 'min = 5 при x = 3', Offset(v.dx + 38, v.dy + 20), t, color: t.accent, fontSize: 10.5);
}

void _drawBoatStreamScheme(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  // River waves
  canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(w * 0.10, h * 0.42, w * 0.80, h * 0.20), const Radius.circular(12)), t.fill);
  drawArrow(canvas, Offset(w * 0.16, h * 0.28), Offset(w * 0.78, h * 0.28), t.auxStroke);
  drawPillLabel(canvas, 'По течению: 20 км, v + 2', Offset(w * 0.47, h * 0.16), t, color: t.accent, fontSize: 10.5);
  drawArrow(canvas, Offset(w * 0.78, h * 0.74), Offset(w * 0.24, h * 0.74), t.secondaryStroke);
  drawPillLabel(canvas, 'Против течения: 12 км, v − 2', Offset(w * 0.50, h * 0.86), t, color: t.secondary, fontSize: 10.5);
  drawPlainText(canvas, 'Течение → 2 км/ч | Всего 4 ч', Offset(w * 0.50, h * 0.52), t, color: t.primary, fontSize: 11);
}

void _drawCircleEq25(Canvas canvas, Size size, TaskPaintTheme t) {
  final origin = drawCoordinateAxes(canvas, size, t, minX: -7, maxX: 7, minY: -6, maxY: 6);
  final w = size.width, h = size.height;
  final scale = math.min((w - 52) / 14, (h - 38) / 12);
  final r = 5 * scale;
  canvas.drawCircle(origin, r, t.fill);
  canvas.drawCircle(origin, r, t.stroke);
  drawArrow(canvas, origin, Offset(origin.dx + r * 0.75, origin.dy - r * 0.66), t.auxStroke, headLength: 7);
  drawPillLabel(canvas, 'R = √25 = 5', Offset(origin.dx + r * 0.95, origin.dy - r * 0.75), t, color: t.accent, fontSize: 10.5);
}

void _drawCoincidentLines(Canvas canvas, Size size, TaskPaintTheme t) {
  final origin = drawCoordinateAxes(canvas, size, t, minX: -2, maxX: 5, minY: -2, maxY: 4);
  final w = size.width, h = size.height;
  final sx = (w - 52) / 7, sy = (h - 38) / 6;
  Offset px(double x, double y) => Offset(origin.dx + x * sx, origin.dy - y * sy);
  canvas.drawLine(px(-1.5, (5 + 3) / 3), px(4.5, (5 - 9) / 3), t.stroke..strokeWidth = 4.0);
  canvas.drawLine(px(-1.5, (5 + 3) / 3), px(4.5, (5 - 9) / 3), t.auxStroke..strokeWidth = 1.8);
  drawPillLabel(canvas, 'Прямые совпадают:\n∞ много решений', Offset(w * 0.72, h * 0.24), t, color: t.accent, fontSize: 10.5);
}

void _drawParabolaLineIntersection(Canvas canvas, Size size, TaskPaintTheme t) {
  final origin = drawCoordinateAxes(canvas, size, t, minX: -3, maxX: 5, minY: -1, maxY: 11);
  final w = size.width, h = size.height;
  final sx = (w - 52) / 8, sy = (h - 38) / 12;
  Offset px(double x, double y) => Offset(origin.dx + x * sx, origin.dy - y * sy);

  final p = Path();
  for (int i = 0; i <= 40; i++) {
    final x = -2.4 + i * (5.8 / 40);
    final pt = px(x, x * x);
    if (i == 0) {
      p.moveTo(pt.dx, pt.dy);
    } else {
      p.lineTo(pt.dx, pt.dy);
    }
  }
  canvas.drawPath(p, t.stroke);
  canvas.drawLine(px(-2, -1), px(4, 11), t.secondaryStroke);
  drawPointDot(canvas, px(-1, 1), t.accent, t);
  drawPointDot(canvas, px(3, 9), t.accent, t);
  drawPillLabel(canvas, '(-1; 1)', Offset(px(-1, 1).dx - 24, px(-1, 1).dy - 14), t, color: t.accent, fontSize: 10);
  drawPillLabel(canvas, '(3; 9)', Offset(px(3, 9).dx + 24, px(3, 9).dy + 12), t, color: t.accent, fontSize: 10);
}

void _drawSaltMixture(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  void beaker(double cx, String top, String bot, Color col) {
    final r = RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(cx, h * 0.50), width: 64, height: 64), const Radius.circular(10));
    canvas.drawRRect(r, Paint()..color = col.withValues(alpha: 0.14));
    canvas.drawRRect(r, Paint()..color = col..style = PaintingStyle.stroke..strokeWidth = 2.0);
    drawPillLabel(canvas, top, Offset(cx, h * 0.42), t, color: col, fontSize: 10.5);
    drawPillLabel(canvas, bot, Offset(cx, h * 0.62), t, color: t.text, fontSize: 10);
  }
  beaker(w * 0.18, '2 л', '10% соль', t.primary);
  drawPlainText(canvas, '+', Offset(w * 0.34, h * 0.50), t, fontSize: 18);
  beaker(w * 0.50, 'x л', '0% вода', t.secondary);
  drawPlainText(canvas, '=', Offset(w * 0.66, h * 0.50), t, fontSize: 18);
  beaker(w * 0.82, '(2+x) л', '5% соль', t.accent);
}

void _drawInequalityDiff(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  drawNumberLineBase(canvas, size, t, yFrac: 0.56);
  final y = h * 0.56;
  drawPointDot(canvas, Offset(w * 0.36, y), t.accent, t);
  drawPointDot(canvas, Offset(w * 0.64, y), t.primary, t);
  drawPillLabel(canvas, 'a', Offset(w * 0.36, y + 20), t, color: t.accent);
  drawPillLabel(canvas, 'b', Offset(w * 0.64, y + 20), t, color: t.primary);
  drawPillLabel(canvas, 'a − b = −0.05 < 0 ⇒ a левее b (a < b)', Offset(w * 0.50, h * 0.24), t, color: t.secondary, fontSize: 11);
}

void _drawInequalityFlip(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  drawPillLabel(canvas, 'a > b', Offset(w * 0.24, h * 0.46), t, color: t.primary, fontSize: 14);
  drawArrow(canvas, Offset(w * 0.36, h * 0.46), Offset(w * 0.60, h * 0.46), t.auxStroke);
  drawPillLabel(canvas, '× (−3) знак ↻', Offset(w * 0.48, h * 0.24), t, color: t.accent, fontSize: 11);
  drawPillLabel(canvas, '−3a < −3b', Offset(w * 0.76, h * 0.46), t, color: t.secondary, fontSize: 14);
}

void _drawIntervalBounds(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  drawPillLabel(canvas, '3 < a < 5   ⇒   6 < 2a < 10', Offset(w * 0.50, h * 0.26), t, color: t.primary);
  drawPillLabel(canvas, '2 < b < 4', Offset(w * 0.50, h * 0.52), t, color: t.secondary);
  drawPillLabel(canvas, '6+2 < 2a+b < 10+4  ⇒  (8; 14)', Offset(w * 0.50, h * 0.78), t, color: t.accent);
}

void _drawVennSets(Canvas canvas, Size size, TaskPaintTheme t, {required String leftLabel, required String midLabel, required String rightLabel, required String title}) {
  final w = size.width, h = size.height;
  final cA = Offset(w * 0.40, h * 0.56), cB = Offset(w * 0.60, h * 0.56);
  final r = h * 0.30;
  canvas.drawCircle(cA, r, t.fill);
  canvas.drawCircle(cA, r, t.stroke);
  canvas.drawCircle(cB, r, t.secondaryFill);
  canvas.drawCircle(cB, r, t.secondaryStroke);
  drawPillLabel(canvas, 'A', Offset(cA.dx - r * 0.75, cA.dy - r * 0.75), t, color: t.primary, fontSize: 10.5);
  drawPillLabel(canvas, 'B', Offset(cB.dx + r * 0.75, cB.dy - r * 0.75), t, color: t.secondary, fontSize: 10.5);
  drawPillLabel(canvas, leftLabel, Offset(cA.dx - r * 0.42, cA.dy), t, color: t.primary, fontSize: 10.5);
  drawPillLabel(canvas, midLabel, Offset(w * 0.50, cA.dy), t, color: t.accent, fontSize: 11);
  drawPillLabel(canvas, rightLabel, Offset(cB.dx + r * 0.42, cB.dy), t, color: t.secondary, fontSize: 10.5);
  drawPillLabel(canvas, title, Offset(w * 0.50, h * 0.14), t, color: t.accent, fontSize: 10.5);
}

void _drawSingleInterval(Canvas canvas, Size size, TaskPaintTheme t, {required String left, required String right, required bool leftClosed, required bool rightClosed, required String label}) {
  final w = size.width, h = size.height;
  drawNumberLineBase(canvas, size, t, yFrac: 0.56);
  final y = h * 0.56, x1 = w * 0.30, x2 = w * 0.70;
  canvas.drawRect(Rect.fromLTRB(x1, y - 14, x2, y), t.fill);
  canvas.drawLine(Offset(x1, y), Offset(x2, y), t.stroke..strokeWidth = 3.5);
  drawPointDot(canvas, Offset(x1, y), t.primary, t, hollow: !leftClosed);
  drawPointDot(canvas, Offset(x2, y), t.accent, t, hollow: !rightClosed);
  drawPillLabel(canvas, left, Offset(x1, y + 22), t, color: t.primary);
  drawPillLabel(canvas, right, Offset(x2, y + 22), t, color: t.accent);
  drawPillLabel(canvas, label, Offset(w * 0.50, h * 0.22), t, color: t.secondary);
}

void _drawRayInterval(Canvas canvas, Size size, TaskPaintTheme t, {required String value, required bool goRight, required bool closed, required String label}) {
  final w = size.width, h = size.height;
  drawNumberLineBase(canvas, size, t, yFrac: 0.56);
  final y = h * 0.56, cx = w * 0.48;
  final start = goRight ? cx : w * 0.12;
  final end = goRight ? w * 0.88 : cx;
  canvas.drawRect(Rect.fromLTRB(start, y - 14, end, y), t.fill);
  canvas.drawLine(Offset(start, y), Offset(end, y), t.stroke..strokeWidth = 3.5);
  drawPointDot(canvas, Offset(cx, y), t.accent, t, hollow: !closed);
  drawPillLabel(canvas, value, Offset(cx, y + 22), t, color: t.accent);
  drawPillLabel(canvas, label, Offset(w * 0.50, h * 0.22), t, color: t.primary);
}

void _drawSystemInterval2_4(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  drawNumberLineBase(canvas, size, t, yFrac: 0.58);
  final y = h * 0.58, x2 = w * 0.36, x4 = w * 0.66;
  canvas.drawRect(Rect.fromLTRB(x2, y - 16, x4, y), t.auxFill);
  canvas.drawLine(Offset(x2, y - 22), Offset(w * 0.88, y - 22), t.stroke);
  canvas.drawLine(Offset(w * 0.12, y - 8), Offset(x4, y - 8), t.secondaryStroke);
  drawPointDot(canvas, Offset(x2, y), t.primary, t, hollow: true);
  drawPointDot(canvas, Offset(x4, y), t.accent, t, hollow: false);
  drawPillLabel(canvas, '2', Offset(x2, y + 22), t, color: t.primary);
  drawPillLabel(canvas, '4', Offset(x4, y + 22), t, color: t.accent);
  drawPillLabel(canvas, 'Ответ: (2; 4]', Offset(w * 0.50, h * 0.18), t, color: t.accent);
}

void _drawLinearZero(Canvas canvas, Size size, TaskPaintTheme t) {
  final origin = drawCoordinateAxes(canvas, size, t, minX: -1, maxX: 6, minY: -5, maxY: 4);
  final w = size.width, h = size.height;
  final sx = (w - 52) / 7, sy = (h - 38) / 9;
  Offset px(double x, double y) => Offset(origin.dx + x * sx, origin.dy - y * sy);
  canvas.drawLine(px(1.5, -5), px(5.5, 3), t.stroke);
  final z = px(4, 0);
  drawPointDot(canvas, z, t.accent, t);
  drawPillLabel(canvas, 'Нуль: (4; 0)', Offset(z.dx - 16, z.dy - 22), t, color: t.accent, fontSize: 10.5);
}

void _drawLineTwoPoints(Canvas canvas, Size size, TaskPaintTheme t) {
  final origin = drawCoordinateAxes(canvas, size, t, minX: -1, maxX: 4, minY: -1, maxY: 12);
  final w = size.width, h = size.height;
  final sx = (w - 52) / 5, sy = (h - 38) / 13;
  Offset px(double x, double y) => Offset(origin.dx + x * sx, origin.dy - y * sy);
  canvas.drawLine(px(-0.5, 2.5), px(2.5, 11.5), t.stroke);
  drawPointDot(canvas, px(0, 4), t.accent, t);
  drawPointDot(canvas, px(2, 10), t.secondary, t);
  drawPillLabel(canvas, 'A(0; 4)', Offset(px(0, 4).dx + 28, px(0, 4).dy), t, color: t.accent, fontSize: 10.5);
  drawPillLabel(canvas, 'B(2; 10)', Offset(px(2, 10).dx + 26, px(2, 10).dy + 8), t, color: t.secondary, fontSize: 10.5);
  drawPillLabel(canvas, 'y = 3x + 4', Offset(w * 0.72, h * 0.70), t, color: t.primary);
}

void _drawSqrtLt2(Canvas canvas, Size size, TaskPaintTheme t) {
  final origin = drawCoordinateAxes(canvas, size, t, minX: -0.5, maxX: 6, minY: -0.5, maxY: 3);
  final w = size.width, h = size.height;
  final sx = (w - 52) / 6.5, sy = (h - 38) / 3.5;
  Offset px(double x, double y) => Offset(origin.dx + x * sx, origin.dy - y * sy);
  final p = Path()..moveTo(origin.dx, origin.dy);
  for (int i = 1; i <= 35; i++) {
    final x = i * (5.8 / 35);
    final pt = px(x, math.sqrt(x));
    p.lineTo(pt.dx, pt.dy);
  }
  canvas.drawPath(p, t.stroke);
  final y2 = px(0, 2).dy;
  canvas.drawLine(Offset(w * 0.14, y2), Offset(w * 0.88, y2), t.auxStroke);
  drawPointDot(canvas, px(4, 2), t.accent, t, hollow: true);
  drawDashedLine(canvas, px(4, 2), px(4, 0), t.mutedStroke);
  drawPillLabel(canvas, '0 ≤ x < 4', Offset(px(2, 0.4).dx, origin.dy - 14), t, color: t.accent, fontSize: 10.5);
}

void _drawFloorNeg57(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  drawNumberLineBase(canvas, size, t, yFrac: 0.56);
  final y = h * 0.56, x6 = w * 0.25, x57 = w * 0.42, x5 = w * 0.72;
  drawPointDot(canvas, Offset(x6, y), t.primary, t);
  drawPointDot(canvas, Offset(x57, y), t.accent, t);
  drawPointDot(canvas, Offset(x5, y), t.secondary, t);
  drawPillLabel(canvas, '⌊x⌋ = −6', Offset(x6, y - 24), t, color: t.primary, fontSize: 10.5);
  drawPillLabel(canvas, '−5.7', Offset(x57, y + 22), t, color: t.accent);
  drawPillLabel(canvas, '−5', Offset(x5, y - 24), t, color: t.secondary, fontSize: 10.5);
  drawPillLabel(canvas, '{x} = 0.3', Offset((x6 + x57) / 2, h * 0.22), t, color: t.accent, fontSize: 10.5);
}

void _drawSubsetTree(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  drawPillLabel(canvas, 'k (2 варг.)', Offset(w * 0.20, h * 0.24), t, color: t.primary);
  drawPillLabel(canvas, 'l (2 варг.)', Offset(w * 0.50, h * 0.24), t, color: t.secondary);
  drawPillLabel(canvas, 'm (2 варг.)', Offset(w * 0.80, h * 0.24), t, color: t.accent);
  drawPillLabel(canvas, '2 × 2 × 2 = 2³ = 8 подмножеств', Offset(w * 0.50, h * 0.66), t, color: t.accent);
}

void _drawProbIntervals(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  drawNumberLineBase(canvas, size, t, yFrac: 0.62);
  final y = h * 0.62;
  final xm2 = w * 0.20, x1 = w * 0.40, x5 = w * 0.62, x8 = w * 0.82;
  canvas.drawLine(Offset(xm2, y - 16), Offset(x5, y - 16), t.stroke..strokeWidth = 2.5);
  canvas.drawLine(Offset(x1, y - 28), Offset(x8, y - 28), t.secondaryStroke..strokeWidth = 2.5);
  canvas.drawRect(Rect.fromLTRB(x1, y - 14, x5, y), t.auxFill);
  drawPointDot(canvas, Offset(xm2, y), t.primary, t);
  drawPointDot(canvas, Offset(x1, y), t.accent, t);
  drawPointDot(canvas, Offset(x5, y), t.accent, t, hollow: true);
  drawPointDot(canvas, Offset(x8, y), t.secondary, t);
  drawPillLabel(canvas, '−2', Offset(xm2, y + 20), t, color: t.primary, fontSize: 10);
  drawPillLabel(canvas, '1', Offset(x1, y + 20), t, color: t.accent, fontSize: 10);
  drawPillLabel(canvas, '5', Offset(x5, y + 20), t, color: t.accent, fontSize: 10);
  drawPillLabel(canvas, '8', Offset(x8, y + 20), t, color: t.secondary, fontSize: 10);
  drawPillLabel(canvas, 'Пересечение: [1; 5)', Offset(w * 0.50, h * 0.16), t, color: t.accent);
}

void _drawLunchTree(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  drawPillLabel(canvas, '3 супа', Offset(w * 0.18, h * 0.48), t, color: t.primary);
  drawArrow(canvas, Offset(w * 0.27, h * 0.48), Offset(w * 0.39, h * 0.48), t.mutedStroke);
  drawPillLabel(canvas, '4 вторых', Offset(w * 0.50, h * 0.48), t, color: t.secondary);
  drawArrow(canvas, Offset(w * 0.61, h * 0.48), Offset(w * 0.73, h * 0.48), t.mutedStroke);
  drawPillLabel(canvas, '2 сока', Offset(w * 0.82, h * 0.48), t, color: t.accent);
  drawPillLabel(canvas, '3 · 4 · 2 = 24 варианта', Offset(w * 0.50, h * 0.80), t, color: t.accent);
}

void _drawTwoCoinsTree(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final root = Offset(w * 0.16, h * 0.50);
  final o1 = Offset(w * 0.42, h * 0.28), r1 = Offset(w * 0.42, h * 0.72);
  final oo = Offset(w * 0.74, h * 0.18), or = Offset(w * 0.74, h * 0.38);
  final ro = Offset(w * 0.74, h * 0.62), rr = Offset(w * 0.74, h * 0.82);
  for (final e in [(root, o1), (root, r1), (o1, oo), (o1, or), (r1, ro), (r1, rr)]) {
    canvas.drawLine(e.$1, e.$2, t.stroke);
  }
  drawPillLabel(canvas, 'Старт', root, t, color: t.primary, fontSize: 10);
  drawPillLabel(canvas, 'О', o1, t, color: t.secondary, fontSize: 10.5);
  drawPillLabel(canvas, 'Р', r1, t, color: t.secondary, fontSize: 10.5);
  drawPillLabel(canvas, 'ОО', oo, t, color: t.accent, fontSize: 10.5);
  drawPillLabel(canvas, 'ОР', or, t, color: t.accent, fontSize: 10.5);
  drawPillLabel(canvas, 'РО', ro, t, color: t.accent, fontSize: 10.5);
  drawPillLabel(canvas, 'РР', rr, t, color: t.accent, fontSize: 10.5);
}

void _drawTetrahedronProb(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final items = [
    ('1', '0.20', t.primary),
    ('2', '0.35', t.secondary),
    ('3', '0.15', t.primary),
    ('4', '?', t.accent),
  ];
  for (int i = 0; i < 4; i++) {
    final cx = w * (0.20 + i * 0.20);
    final box = RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(cx, h * 0.44), width: 58, height: 56), const Radius.circular(12));
    canvas.drawRRect(box, Paint()..color = items[i].$3.withValues(alpha: 0.14));
    canvas.drawRRect(box, Paint()..color = items[i].$3..style = PaintingStyle.stroke..strokeWidth = 2);
    drawPillLabel(canvas, 'Грань ${items[i].$1}', Offset(cx, h * 0.34), t, color: items[i].$3, fontSize: 10);
    drawPlainText(canvas, items[i].$2, Offset(cx, h * 0.54), t, color: items[i].$3, fontSize: 12);
  }
  drawPillLabel(canvas, 'Сумма = 1  ⇒  P(4) = 1 − 0.70 = 0.30', Offset(w * 0.50, h * 0.82), t, color: t.accent, fontSize: 11);
}

void _drawDiceSum5Grid(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final cell = 19.0;
  final left = w * 0.18, top = h * 0.14;
  for (int r = 0; r < 6; r++) {
    for (int c = 0; c < 6; c++) {
      final sum = (r + 1) + (c + 1);
      final rect = Rect.fromLTWH(left + c * cell, top + r * cell, cell - 2, cell - 2);
      final hit = sum == 5;
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, const Radius.circular(3)),
        Paint()..color = hit ? t.accent.withValues(alpha: 0.30) : t.text.withValues(alpha: 0.06),
      );
      if (hit) {
        canvas.drawRRect(
          RRect.fromRectAndRadius(rect, const Radius.circular(3)),
          Paint()..color = t.accent..style = PaintingStyle.stroke..strokeWidth = 1.4,
        );
      }
      drawPlainText(canvas, '$sum', rect.center, t, color: hit ? t.accent : t.text.withValues(alpha: 0.45), fontSize: 9);
    }
  }
  drawPillLabel(canvas, 'Сумма = 5:\n(1,4), (2,3),\n(3,2), (4,1)\n4 исхода из 36', Offset(w * 0.76, h * 0.50), t, color: t.accent, fontSize: 10.5);
}

void _drawTargetProb(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final c = Offset(w * 0.32, h * 0.50);
  for (final r in [52.0, 36.0, 20.0]) {
    canvas.drawCircle(c, r, t.fill);
    canvas.drawCircle(c, r, t.stroke);
  }
  drawPointDot(canvas, c, t.accent, t, r: 6);
  drawPillLabel(canvas, 'Попадание: 0.85', Offset(w * 0.72, h * 0.34), t, color: t.primary);
  drawPillLabel(canvas, 'Промах: 1 − 0.85 = ?', Offset(w * 0.72, h * 0.66), t, color: t.accent);
}

void _drawBallsBox(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final box = RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(w * 0.34, h * 0.50), width: w * 0.42, height: h * 0.56), const Radius.circular(14));
  canvas.drawRRect(box, t.fill);
  canvas.drawRRect(box, t.stroke);
  drawPillLabel(canvas, '8 синих', Offset(w * 0.26, h * 0.40), t, color: const Color(0xFF2563EB), fontSize: 10.5);
  drawPillLabel(canvas, '7 красных', Offset(w * 0.42, h * 0.40), t, color: const Color(0xFFEF4444), fontSize: 10.5);
  drawPillLabel(canvas, '5 зелёных', Offset(w * 0.34, h * 0.62), t, color: const Color(0xFF10B981), fontSize: 10.5);
  drawPillLabel(canvas, 'Всего 20\nЦветных: 8 + 5 = 13', Offset(w * 0.76, h * 0.50), t, color: t.accent, fontSize: 11);
}

void _drawCardsAces(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final c1 = RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(w * 0.24, h * 0.46), width: 64, height: 76), const Radius.circular(10));
  final c2 = RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(w * 0.60, h * 0.46), width: 64, height: 76), const Radius.circular(10));
  canvas.drawRRect(c1, t.fill);
  canvas.drawRRect(c1, t.stroke);
  canvas.drawRRect(c2, t.auxFill);
  canvas.drawRRect(c2, t.auxStroke);
  drawPillLabel(canvas, '1-й туз\n4 / 36', c1.center, t, color: t.primary, fontSize: 10.5);
  drawPlainText(canvas, '×', Offset(w * 0.42, h * 0.46), t, fontSize: 18);
  drawPillLabel(canvas, '2-й туз\n3 / 35', c2.center, t, color: t.accent, fontSize: 10.5);
  drawPillLabel(canvas, 'Без возврата!', Offset(w * 0.84, h * 0.46), t, color: t.secondary, fontSize: 10.5);
}

void _drawDeviationsLine(Canvas canvas, Size size, TaskPaintTheme t, {required List<int> nums, required int mean, required List<String> devs}) {
  final w = size.width, h = size.height;
  drawNumberLineBase(canvas, size, t, yFrac: 0.56);
  final y = h * 0.56;
  final xs = [w * 0.24, w * 0.50, w * 0.76];
  for (int i = 0; i < 3; i++) {
    drawPointDot(canvas, Offset(xs[i], y), i == 1 ? t.accent : t.primary, t);
    drawPillLabel(canvas, '${nums[i]}', Offset(xs[i], y + 22), t, color: i == 1 ? t.accent : t.primary);
    drawPillLabel(canvas, devs[i], Offset(xs[i], y - 24), t, color: t.secondary, fontSize: 10.5);
  }
  drawPillLabel(canvas, 'Среднее x̄ = $mean', Offset(w * 0.50, h * 0.16), t, color: t.accent, fontSize: 10.5);
}

void _drawScatterNeg(Canvas canvas, Size size, TaskPaintTheme t) {
  final origin = drawCoordinateAxes(canvas, size, t, minX: 0, maxX: 10, minY: 0, maxY: 10, xLabel: 't°C', yLabel: 'Газ');
  final w = size.width, h = size.height;
  final sx = (w - 52) / 10, sy = (h - 38) / 10;
  Offset px(double x, double y) => Offset(origin.dx + x * sx, origin.dy - y * sy);
  final pts = [(1.2, 8.8), (2.2, 7.4), (3.0, 7.1), (4.3, 5.6), (5.5, 4.9), (6.8, 3.3), (8.2, 2.1), (9.0, 1.5)];
  drawDashedLine(canvas, px(1, 8.8), px(9.2, 1.2), t.auxStroke);
  for (final pt in pts) {
    drawPointDot(canvas, px(pt.$1, pt.$2), t.primary, t, r: 4);
  }
  drawPillLabel(canvas, 'Обратная (отрицательная) связь', Offset(w * 0.64, h * 0.20), t, color: t.accent, fontSize: 10.5);
}

void _drawAlg7LinearGraph(Canvas canvas, Size size, TaskPaintTheme t) {
  final origin = drawCoordinateAxes(canvas, size, t, minX: -2, maxX: 5, minY: -2, maxY: 6);
  final w = size.width, h = size.height;
  final sx = (w - 52) / 7, sy = (h - 38) / 8;
  Offset px(double x, double y) => Offset(origin.dx + x * sx, origin.dy - y * sy);

  // Базовая прямая y = kx через (0; 0)
  drawDashedLine(canvas, px(-1.2, -1.44), px(4.2, 5.04), t.mutedStroke);
  // Сдвинутая прямая y = kx + b
  canvas.drawLine(px(-2.0, -0.9), px(3.7, 5.94), t.stroke);

  // Стрелка вертикального сдвига b
  final p0 = px(0, 0), pb = px(0, 1.5);
  drawArrow(canvas, p0, pb, t.auxStroke, headLength: 6);
  drawPointDot(canvas, pb, t.accent, t);
  drawPillLabel(canvas, '(0; b)', Offset(pb.dx - 24, pb.dy - 4), t, color: t.accent, fontSize: 10);

  // Треугольник наклона k
  final s1 = px(1.5, 3.3), s2 = px(2.5, 3.3), s3 = px(2.5, 4.5);
  canvas.drawLine(s1, s2, t.secondaryStroke);
  canvas.drawLine(s2, s3, t.secondaryStroke);
  drawPointDot(canvas, s1, t.secondary, t, r: 3.4);
  drawPointDot(canvas, s3, t.secondary, t, r: 3.4);
  drawPlainText(canvas, '1', Offset((s1.dx + s2.dx) / 2, s2.dy + 9), t, color: t.secondary, fontSize: 10);
  drawPlainText(canvas, 'k', Offset(s2.dx + 9, (s2.dy + s3.dy) / 2), t, color: t.secondary, fontSize: 10.5);

  drawPillLabel(canvas, 'y = kx + b', Offset(w * 0.77, h * 0.16), t, color: t.primary, fontSize: 10.5);
}

void _drawAlg7LinearSystem(Canvas canvas, Size size, TaskPaintTheme t) {
  final origin = drawCoordinateAxes(canvas, size, t, minX: -1, maxX: 6, minY: -1, maxY: 6);
  final w = size.width, h = size.height;
  final sx = (w - 52) / 7, sy = (h - 38) / 7;
  Offset px(double x, double y) => Offset(origin.dx + x * sx, origin.dy - y * sy);

  canvas.drawLine(px(-0.8, -0.04), px(5.5, 5.0), t.stroke);
  canvas.drawLine(px(0.2, 5.52), px(5.8, 0.48), t.secondaryStroke);

  final inter = px(3.0, 3.0);
  drawDashedLine(canvas, Offset(inter.dx, origin.dy), inter, t.mutedStroke);
  drawDashedLine(canvas, Offset(origin.dx, inter.dy), inter, t.mutedStroke);
  drawPointDot(canvas, inter, t.accent, t, r: 5.0);

  drawPlainText(canvas, 'x₀', Offset(inter.dx, origin.dy + 11), t, color: t.accent, fontSize: 10);
  drawPlainText(canvas, 'y₀', Offset(origin.dx - 11, inter.dy), t, color: t.accent, fontSize: 10);
  drawPillLabel(canvas, 'l₁', Offset(px(0.8, 1.24).dx - 4, px(0.8, 1.24).dy - 14), t, color: t.primary, fontSize: 10);
  drawPillLabel(canvas, 'l₂', Offset(px(4.9, 1.29).dx + 14, px(4.9, 1.29).dy - 10), t, color: t.secondary, fontSize: 10);
  drawPillLabel(canvas, 'Решение: (x₀; y₀)', Offset(w * 0.74, h * 0.16), t, color: t.accent, fontSize: 10.5);
}

void _drawAlg9ParabolaIntervals(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  drawNumberLineBase(canvas, size, t, yFrac: 0.56);
  final y = h * 0.56;
  final x1 = w * 0.32, x2 = w * 0.68, xm = w * 0.50;
  final half = x2 - xm;
  final yV = h * 0.84;

  // Заливка интервала (x1; x2) ниже оси
  final negFill = Path()..moveTo(x1, y);
  for (int i = 0; i <= 30; i++) {
    final x = x1 + (x2 - x1) * (i / 30);
    final norm = (x - xm) / half;
    final py = yV - (yV - y) * norm * norm;
    negFill.lineTo(x, py);
  }
  negFill.close();
  canvas.drawPath(negFill, t.auxFill);

  // Парабола y = a(x - x1)(x - x2), a > 0
  final p = Path();
  final leftX = xm - half * 1.42;
  final rightX = xm + half * 1.42;
  for (int i = 0; i <= 50; i++) {
    final x = leftX + (rightX - leftX) * (i / 50);
    final norm = (x - xm) / half;
    final py = yV - (yV - y) * norm * norm;
    if (i == 0) {
      p.moveTo(x, py);
    } else {
      p.lineTo(x, py);
    }
  }
  canvas.drawPath(p, t.stroke);

  drawPointDot(canvas, Offset(x1, y), t.accent, t);
  drawPointDot(canvas, Offset(x2, y), t.accent, t);
  drawPillLabel(canvas, 'x₁', Offset(x1 - 16, y + 16), t, color: t.primary, fontSize: 10);
  drawPillLabel(canvas, 'x₂', Offset(x2 + 16, y + 16), t, color: t.primary, fontSize: 10);
  drawPillLabel(canvas, '+', Offset(w * 0.17, y - 20), t, color: t.secondary, fontSize: 11);
  drawPillLabel(canvas, '−', Offset(xm, h * 0.68), t, color: t.accent, fontSize: 11);
  drawPillLabel(canvas, '+', Offset(w * 0.83, y - 20), t, color: t.secondary, fontSize: 11);
  drawPillLabel(canvas, 'Парабола и метод интервалов (a > 0)', Offset(w * 0.50, h * 0.13), t, color: t.primary, fontSize: 10.5);
}

void _drawAlg9Progression(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final xs = [w * 0.14, w * 0.38, w * 0.62, w * 0.86];

  // Верхний ряд: арифметическая прогрессия (+d)
  final y1 = h * 0.35;
  drawPlainText(canvas, 'Арифметическая (+d):  aₙ = a₁ + d(n − 1)', Offset(w * 0.50, h * 0.11), t, color: t.primary, fontSize: 10.5);
  for (int i = 0; i < 4; i++) {
    drawPillLabel(canvas, 'a${i + 1}', Offset(xs[i], y1), t, color: t.primary, fontSize: 11);
    if (i < 3) {
      drawArrow(canvas, Offset(xs[i] + 18, y1), Offset(xs[i + 1] - 18, y1), t.stroke, headLength: 6);
      drawPlainText(canvas, '+d', Offset((xs[i] + xs[i + 1]) / 2, y1 - 14), t, color: t.secondary, fontSize: 10);
    }
  }

  // Разделитель
  drawDashedLine(canvas, Offset(w * 0.08, h * 0.52), Offset(w * 0.92, h * 0.52), t.mutedStroke);

  // Нижний ряд: геометрическая прогрессия (×q)
  final y2 = h * 0.84;
  drawPlainText(canvas, 'Геометрическая (×q):  bₙ = b₁ · qⁿ⁻¹', Offset(w * 0.50, h * 0.61), t, color: t.accent, fontSize: 10.5);
  for (int i = 0; i < 4; i++) {
    drawPillLabel(canvas, 'b${i + 1}', Offset(xs[i], y2), t, color: t.accent, fontSize: 11);
    if (i < 3) {
      drawArrow(canvas, Offset(xs[i] + 18, y2), Offset(xs[i + 1] - 18, y2), t.auxStroke, headLength: 6);
      drawPlainText(canvas, '×q', Offset((xs[i] + xs[i + 1]) / 2, y2 - 14), t, color: t.accent, fontSize: 10);
    }
  }
}

void _drawProb7Charts(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;

  // Левая половина: столбиковая диаграмма
  drawPlainText(canvas, 'Столбиковая', Offset(w * 0.27, h * 0.11), t, color: t.primary, fontSize: 10.5);
  final axL = w * 0.10, axR = w * 0.46, axB = h * 0.80, axT = h * 0.21;
  final axisPaint = Paint()
    ..color = t.text.withValues(alpha: 0.6)
    ..strokeWidth = 1.5
    ..strokeCap = StrokeCap.round;
  drawArrow(canvas, Offset(axL, axB), Offset(axL, axT), axisPaint, headLength: 6);
  canvas.drawLine(Offset(axL, axB), Offset(axR, axB), axisPaint);
  drawPlainText(canvas, '0', Offset(axL - 9, axB), t, fontSize: 9.5);

  final barColors = [t.primary, t.secondary, t.accent, t.primary];
  final barFracs = [0.40, 0.25, 0.20, 0.15];
  final barLabels = ['A', 'B', 'C', 'D'];
  final barW = w * 0.055;
  final maxBarH = (axB - axT) * 1.15;
  for (int i = 0; i < 4; i++) {
    final bx = axL + w * 0.03 + i * (barW + w * 0.024);
    final bh = (barFracs[i] / 0.45) * maxBarH;
    final rect = RRect.fromRectAndCorners(
      Rect.fromLTWH(bx, axB - bh, barW, bh),
      topLeft: const Radius.circular(4),
      topRight: const Radius.circular(4),
    );
    canvas.drawRRect(rect, Paint()..color = barColors[i].withValues(alpha: t.isDark ? 0.28 : 0.20));
    canvas.drawRRect(
      rect,
      Paint()
        ..color = barColors[i]
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6,
    );
    drawPlainText(canvas, barLabels[i], Offset(bx + barW / 2, axB + 11), t, fontSize: 9.5);
  }

  // Разделитель
  drawDashedLine(canvas, Offset(w * 0.51, h * 0.14), Offset(w * 0.51, h * 0.88), t.mutedStroke);

  // Правая половина: круговая диаграмма
  drawPlainText(canvas, 'Круговая (360°)', Offset(w * 0.74, h * 0.11), t, color: t.accent, fontSize: 10.5);
  final center = Offset(w * 0.74, h * 0.54);
  final r = math.min(w * 0.16, h * 0.30);
  final oval = Rect.fromCircle(center: center, radius: r);
  final pctTexts = ['40%', '25%', '20%', '15%'];
  final sectorColors = [t.primary, t.secondary, t.accent, t.text];
  double startAngle = -math.pi / 2;
  for (int i = 0; i < 4; i++) {
    final sweep = barFracs[i] * 2 * math.pi;
    final fillAlpha = i == 3 ? 0.14 : (t.isDark ? 0.26 : 0.18);
    canvas.drawArc(oval, startAngle, sweep, true, Paint()..color = sectorColors[i].withValues(alpha: fillAlpha));
    canvas.drawArc(
      oval,
      startAngle,
      sweep,
      true,
      Paint()
        ..color = i == 3 ? t.text.withValues(alpha: 0.5) : sectorColors[i]
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6,
    );
    final mid = startAngle + sweep / 2;
    final lp = Offset(center.dx + r * 0.62 * math.cos(mid), center.dy + r * 0.62 * math.sin(mid));
    drawPlainText(canvas, pctTexts[i], lp, t, color: i == 3 ? t.text : sectorColors[i], fontSize: 9.2);
    startAngle += sweep;
  }
}

void _drawProb7GraphDegree(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final vA = Offset(w * 0.16, h * 0.28);
  final vB = Offset(w * 0.44, h * 0.24);
  final vC = Offset(w * 0.44, h * 0.76);
  final vD = Offset(w * 0.16, h * 0.72);

  // Рёбра AB, BC, CD, DA и диагональ AC
  for (final e in [(vA, vB), (vB, vC), (vC, vD), (vD, vA)]) {
    canvas.drawLine(e.$1, e.$2, t.stroke);
  }
  canvas.drawLine(vA, vC, t.auxStroke);

  final verts = [
    (vA, 'A', '3', t.accent, Offset(-22, -10)),
    (vB, 'B', '2', t.secondary, Offset(22, -10)),
    (vC, 'C', '3', t.accent, Offset(22, 10)),
    (vD, 'D', '2', t.secondary, Offset(-22, 10)),
  ];
  for (final v in verts) {
    canvas.drawCircle(v.$1, 12, Paint()..color = t.isDark ? const Color(0xFF131B2E) : Colors.white);
    canvas.drawCircle(v.$1, 12, Paint()..color = v.$4..style = PaintingStyle.stroke..strokeWidth = 2.0);
    drawPlainText(canvas, v.$2, v.$1, t, color: v.$4, fontSize: 11);
    drawPillLabel(canvas, 'deg=${v.$3}', v.$1 + v.$5, t, color: v.$4, fontSize: 9.2);
  }

  drawPillLabel(canvas, 'Степени вершин:\n3 + 2 + 3 + 2 = 10', Offset(w * 0.76, h * 0.34), t, color: t.primary, fontSize: 10.5);
  drawPillLabel(canvas, '∑ deg(v) = 2E ⇒ E = 5', Offset(w * 0.76, h * 0.68), t, color: t.accent, fontSize: 10.5);
}

void _drawProb9ProbTree(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final root = Offset(w * 0.10, h * 0.50);
  final a1 = Offset(w * 0.36, h * 0.26);
  final na1 = Offset(w * 0.36, h * 0.74);
  final ab = Offset(w * 0.62, h * 0.14);
  final anb = Offset(w * 0.62, h * 0.38);
  final nab = Offset(w * 0.62, h * 0.62);
  final nanb = Offset(w * 0.62, h * 0.86);

  for (final e in [(root, a1), (a1, ab), (a1, anb)]) {
    canvas.drawLine(e.$1, e.$2, t.stroke);
  }
  for (final e in [(root, na1), (na1, nab), (na1, nanb)]) {
    canvas.drawLine(e.$1, e.$2, t.secondaryStroke);
  }

  drawPlainText(canvas, 'p₁', Offset((root.dx + a1.dx) / 2 - 4, (root.dy + a1.dy) / 2 - 11), t, color: t.primary, fontSize: 10);
  drawPlainText(canvas, '1−p₁', Offset((root.dx + na1.dx) / 2 - 8, (root.dy + na1.dy) / 2 + 11), t, color: t.secondary, fontSize: 9.5);
  drawPlainText(canvas, 'p₂', Offset((a1.dx + ab.dx) / 2, (a1.dy + ab.dy) / 2 - 10), t, color: t.primary, fontSize: 9.5);
  drawPlainText(canvas, 'q₂', Offset((a1.dx + anb.dx) / 2, (a1.dy + anb.dy) / 2 + 10), t, color: t.primary, fontSize: 9.5);
  drawPlainText(canvas, 'p₂′', Offset((na1.dx + nab.dx) / 2, (na1.dy + nab.dy) / 2 - 10), t, color: t.secondary, fontSize: 9.5);
  drawPlainText(canvas, 'q₂′', Offset((na1.dx + nanb.dx) / 2, (na1.dy + nanb.dy) / 2 + 10), t, color: t.secondary, fontSize: 9.5);

  drawPillLabel(canvas, 'Старт', root, t, color: t.primary, fontSize: 9.5);
  drawPillLabel(canvas, 'A', a1, t, color: t.primary, fontSize: 10);
  drawPillLabel(canvas, 'Ā', na1, t, color: t.secondary, fontSize: 10);
  drawPillLabel(canvas, 'AB', ab, t, color: t.accent, fontSize: 9.5);
  drawPillLabel(canvas, 'AB̄', anb, t, color: t.primary, fontSize: 9.5);
  drawPillLabel(canvas, 'ĀB', nab, t, color: t.secondary, fontSize: 9.5);
  drawPillLabel(canvas, 'ĀB̄', nanb, t, color: t.secondary, fontSize: 9.5);

  drawPillLabel(canvas, 'P(путь) =\np₁ · p₂', Offset(w * 0.85, h * 0.32), t, color: t.accent, fontSize: 10.5);
  drawPillLabel(canvas, 'Сумма из\nузла = 1', Offset(w * 0.85, h * 0.70), t, color: t.primary, fontSize: 9.8);
}

void _drawProb9GeomProb(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;

  // Левая часть: отрезок
  drawPlainText(canvas, 'На отрезке', Offset(w * 0.25, h * 0.13), t, color: t.primary, fontSize: 10.5);
  final segY = h * 0.46;
  final sL = w * 0.07, sR = w * 0.43;
  final aL = w * 0.17, aR = w * 0.33;
  canvas.drawLine(Offset(sL, segY), Offset(sR, segY), Paint()..color = t.text.withValues(alpha: 0.35)..strokeWidth = 5..strokeCap = StrokeCap.round);
  canvas.drawLine(Offset(aL, segY), Offset(aR, segY), Paint()..color = t.accent..strokeWidth = 7..strokeCap = StrokeCap.round);
  drawPointDot(canvas, Offset(sL, segY), t.primary, t, r: 3.8);
  drawPointDot(canvas, Offset(sR, segY), t.primary, t, r: 3.8);
  drawPointDot(canvas, Offset(aL, segY), t.accent, t, r: 4.2);
  drawPointDot(canvas, Offset(aR, segY), t.accent, t, r: 4.2);
  drawPlainText(canvas, 'l(A)', Offset((aL + aR) / 2, segY - 15), t, color: t.accent, fontSize: 10.5);
  drawPlainText(canvas, 'l(Ω)', Offset((sL + sR) / 2, segY + 16), t, color: t.primary, fontSize: 10.5);
  drawPillLabel(canvas, 'P = l(A) / l(Ω)', Offset(w * 0.25, h * 0.80), t, color: t.primary, fontSize: 10.5);

  // Разделитель
  drawDashedLine(canvas, Offset(w * 0.50, h * 0.14), Offset(w * 0.50, h * 0.88), t.mutedStroke);

  // Правая часть: площадь / мишень
  drawPlainText(canvas, 'На плоскости', Offset(w * 0.75, h * 0.13), t, color: t.accent, fontSize: 10.5);
  final sqCenter = Offset(w * 0.75, h * 0.46);
  final side = math.min(w * 0.22, h * 0.42);
  final sqRect = Rect.fromCenter(center: sqCenter, width: side, height: side);
  canvas.drawRect(sqRect, t.fill);
  canvas.drawRect(sqRect, t.stroke);
  canvas.drawCircle(sqCenter, side * 0.48, t.auxFill);
  canvas.drawCircle(sqCenter, side * 0.48, t.auxStroke);
  drawPlainText(canvas, 'A', sqCenter, t, color: t.accent, fontSize: 11);
  drawPlainText(canvas, 'Ω', Offset(sqRect.left - 10, sqRect.top + 8), t, color: t.primary, fontSize: 10.5);
  drawPillLabel(canvas, 'P = S(A) / S(Ω)', Offset(w * 0.75, h * 0.80), t, color: t.accent, fontSize: 10.5);
}
