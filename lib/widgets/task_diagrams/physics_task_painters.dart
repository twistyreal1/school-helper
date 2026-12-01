import 'package:flutter/material.dart';
import 'task_paint_helpers.dart';

/// Отрисовывает схемы, графики и физические модели к задачам 8 класса.
bool paintPhysicsTaskDiagram(Canvas canvas, Size size, String type, TaskPaintTheme t) {
  switch (type) {
    case 'phys_task_kelvin':
      _drawKelvinScale(canvas, size, t);
      return true;
    case 'phys_task_piston':
      _drawPistonCylinder(canvas, size, t);
      return true;
    case 'phys_task_heat_copper':
      _drawCopperHeating(canvas, size, t);
      return true;
    case 'phys_task_calorimeter':
      _drawCalorimeter(canvas, size, t);
      return true;
    case 'phys_task_coal':
      _drawCoalCombustion(canvas, size, t);
      return true;
    case 'phys_task_burner_kpd':
      _drawBurnerKpd(canvas, size, t);
      return true;
    case 'phys_task_melting_pb':
      _drawMeltingLead(canvas, size, t);
      return true;
    case 'phys_task_ice_graph':
      _drawIceMeltingGraph(canvas, size, t);
      return true;
    case 'phys_task_steam_graph':
      _drawSteamCondenseGraph(canvas, size, t);
      return true;
    case 'phys_task_humidity':
      _drawHumidityGauge(canvas, size, t);
      return true;
    case 'phys_task_heat_engine':
      _drawHeatEngine(canvas, size, t);
      return true;
    case 'phys_task_charges_touch':
      _drawChargesTouch(canvas, size, t);
      return true;
    case 'phys_task_coulomb':
      _drawCoulombLaw(canvas, size, t);
      return true;
    case 'phys_task_electrons_wire':
      _drawElectronsWire(canvas, size, t);
      return true;
    case 'phys_task_ohm_circuit':
      _drawOhmCircuit(canvas, size, t);
      return true;
    case 'phys_task_wire_resistance':
      _drawWireResistance(canvas, size, t);
      return true;
    case 'phys_task_parallel_circuit':
      _drawParallelCircuit(canvas, size, t);
      return true;
    case 'phys_task_kettle':
      _drawElectricKettle(canvas, size, t);
      return true;
    case 'phys_task_joule_heating':
      _drawJouleHeating(canvas, size, t);
      return true;
    case 'phys_task_compass_magnet':
      _drawCompassMagnet(canvas, size, t);
      return true;
    case 'phys_task_ampere_force':
      _drawAmpereForce(canvas, size, t);
      return true;
    case 'phys_task_lenz_ring':
      _drawLenzRing(canvas, size, t);
      return true;
    default:
      return false;
  }
}

void _drawKelvinScale(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final bar1 = RRect.fromRectAndRadius(Rect.fromLTWH(w * 0.16, h * 0.30, w * 0.68, 16), const Radius.circular(8));
  final bar2 = RRect.fromRectAndRadius(Rect.fromLTWH(w * 0.16, h * 0.64, w * 0.68, 16), const Radius.circular(8));
  canvas.drawRRect(bar1, t.fill);
  canvas.drawRRect(bar1, t.stroke);
  canvas.drawRRect(bar2, t.auxFill);
  canvas.drawRRect(bar2, t.auxStroke);

  final x1 = w * 0.34, x2 = w * 0.70;
  drawPointDot(canvas, Offset(x1, h * 0.30 + 8), t.primary, t);
  drawPointDot(canvas, Offset(x2, h * 0.30 + 8), t.accent, t);
  drawPointDot(canvas, Offset(x1, h * 0.64 + 8), t.primary, t);
  drawPointDot(canvas, Offset(x2, h * 0.64 + 8), t.accent, t);
  drawArrow(canvas, Offset(x1 + 8, h * 0.30 + 8), Offset(x2 - 8, h * 0.30 + 8), t.secondaryStroke, headLength: 7);
  drawArrow(canvas, Offset(x1 + 8, h * 0.64 + 8), Offset(x2 - 8, h * 0.64 + 8), t.auxStroke, headLength: 7);

  drawPillLabel(canvas, '+17 °C', Offset(x1, h * 0.15), t, color: t.primary, fontSize: 10.5);
  drawPillLabel(canvas, '+87 °C', Offset(x2, h * 0.15), t, color: t.accent, fontSize: 10.5);
  drawPillLabel(canvas, 'Δt = 70 °C', Offset((x1 + x2) / 2, h * 0.48), t, color: t.secondary, fontSize: 10.5);
  drawPillLabel(canvas, '290.15 К', Offset(x1, h * 0.84), t, color: t.primary, fontSize: 10.5);
  drawPillLabel(canvas, '360.15 К', Offset(x2, h * 0.84), t, color: t.accent, fontSize: 10.5);
}

void _drawPistonCylinder(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  // U-shaped cylinder open on top
  final left = w * 0.20, right = w * 0.46, top = h * 0.18, bottom = h * 0.84;
  final cyl = Path()
    ..moveTo(left, top)
    ..lineTo(left, bottom)
    ..lineTo(right, bottom)
    ..lineTo(right, top);
  canvas.drawRect(Rect.fromLTRB(left, h * 0.48, right, bottom), t.fill);
  canvas.drawPath(cyl, t.stroke);

  // Piston
  final piston = Rect.fromLTRB(left + 3, h * 0.40, right - 3, h * 0.48);
  canvas.drawRect(piston, t.secondaryFill);
  canvas.drawRect(piston, t.secondaryStroke);
  canvas.drawLine(Offset((left + right) / 2, h * 0.16), Offset((left + right) / 2, h * 0.40), t.secondaryStroke);
  drawArrow(canvas, Offset((left + right) / 2, h * 0.14), Offset((left + right) / 2, h * 0.34), t.auxStroke);

  // Heat loss arrow out
  drawArrow(canvas, Offset(right + 4, h * 0.66), Offset(right + 46, h * 0.66), t.auxStroke);
  drawPillLabel(canvas, 'A = +850 Дж', Offset(w * 0.68, h * 0.30), t, color: t.primary);
  drawPillLabel(canvas, 'Q = −250 Дж (отдано)', Offset(w * 0.74, h * 0.66), t, color: t.accent, fontSize: 10.5);
  drawPillLabel(canvas, 'Газ', Offset((left + right) / 2, h * 0.68), t, color: t.primary);
}

void _drawCopperHeating(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final block = RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(w * 0.32, h * 0.48), width: 100, height: 64), const Radius.circular(12));
  canvas.drawRRect(block, t.auxFill);
  canvas.drawRRect(block, t.auxStroke);
  drawPillLabel(canvas, 'Медь Cu\nm = 0.8 кг', Offset(w * 0.32, h * 0.48), t, color: t.accent);

  // Flame / heat arrows below
  for (int i = -1; i <= 1; i++) {
    drawArrow(canvas, Offset(w * 0.32 + i * 24, h * 0.88), Offset(w * 0.32 + i * 24, h * 0.70), t.auxStroke, headLength: 6);
  }
  drawPillLabel(canvas, '15 °C → 215 °C', Offset(w * 0.72, h * 0.34), t, color: t.primary);
  drawPillLabel(canvas, 'Q = c·m·Δt = ?', Offset(w * 0.72, h * 0.64), t, color: t.secondary);
}

void _drawCalorimeter(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final outer = Rect.fromLTRB(w * 0.16, h * 0.22, w * 0.48, h * 0.84);
  canvas.drawRect(Rect.fromLTRB(outer.left + 4, h * 0.44, outer.right - 4, outer.bottom - 4), t.fill);
  canvas.drawPath(
    Path()..moveTo(outer.left, outer.top)..lineTo(outer.left, outer.bottom)..lineTo(outer.right, outer.bottom)..lineTo(outer.right, outer.top),
    t.stroke,
  );
  // Al block submerged
  final al = RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(outer.center.dx, h * 0.66), width: 46, height: 34), const Radius.circular(6));
  canvas.drawRRect(al, t.auxFill);
  canvas.drawRRect(al, t.auxStroke);
  drawPillLabel(canvas, 'Al\n100 °C', al.center, t, color: t.accent, fontSize: 10);
  drawPillLabel(canvas, 'Вода 18 °C', Offset(outer.center.dx, h * 0.36), t, color: t.primary, fontSize: 10.5);

  drawPillLabel(canvas, 'Q_отд(Al) = Q_пол(воды)', Offset(w * 0.74, h * 0.38), t, color: t.primary, fontSize: 11);
  drawPillLabel(canvas, 'Общая t = ?', Offset(w * 0.74, h * 0.64), t, color: t.accent);
}

void _drawCoalCombustion(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  // Coal lump + heat output
  final p = Path()
    ..moveTo(w * 0.18, h * 0.68)
    ..lineTo(w * 0.22, h * 0.38)
    ..lineTo(w * 0.36, h * 0.30)
    ..lineTo(w * 0.44, h * 0.52)
    ..lineTo(w * 0.40, h * 0.72)
    ..close();
  canvas.drawPath(p, t.fill);
  canvas.drawPath(p, t.stroke);
  drawPillLabel(canvas, 'Уголь 4 кг', Offset(w * 0.30, h * 0.54), t, color: t.primary);
  drawArrow(canvas, Offset(w * 0.48, h * 0.52), Offset(w * 0.60, h * 0.52), t.auxStroke);
  drawPillLabel(canvas, 'Q = q · m\nq = 3.4·10⁷ Дж/кг', Offset(w * 0.77, h * 0.52), t, color: t.accent, fontSize: 11);
}

void _drawBurnerKpd(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final pot = RRect.fromRectAndRadius(Rect.fromLTRB(w * 0.16, h * 0.18, w * 0.46, h * 0.56), const Radius.circular(8));
  canvas.drawRRect(pot, t.fill);
  canvas.drawRRect(pot, t.stroke);
  drawPillLabel(canvas, 'Вода 5 кг\n20° → 100 °C', pot.center, t, color: t.primary, fontSize: 10.5);

  // Burner below
  drawArrow(canvas, Offset(w * 0.31, h * 0.78), Offset(w * 0.31, h * 0.58), t.auxStroke);
  drawPillLabel(canvas, 'Газ 40 г (q)', Offset(w * 0.31, h * 0.86), t, color: t.accent, fontSize: 10.5);

  drawPillLabel(canvas, 'η = Q_пол / Q_затр · 100%', Offset(w * 0.73, h * 0.46), t, color: t.secondary, fontSize: 11);
}

void _drawMeltingLead(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final box1 = RRect.fromRectAndRadius(Rect.fromLTWH(w * 0.12, h * 0.30, w * 0.28, h * 0.42), const Radius.circular(12));
  final box2 = RRect.fromRectAndRadius(Rect.fromLTWH(w * 0.60, h * 0.30, w * 0.28, h * 0.42), const Radius.circular(12));
  canvas.drawRRect(box1, t.fill);
  canvas.drawRRect(box1, t.stroke);
  canvas.drawRRect(box2, t.auxFill);
  canvas.drawRRect(box2, t.auxStroke);
  drawPillLabel(canvas, 'Твёрдый Pb\n3 кг, 327 °C', box1.center, t, color: t.primary, fontSize: 10.5);
  drawPillLabel(canvas, 'Жидкий Pb\n3 кг, 327 °C', box2.center, t, color: t.accent, fontSize: 10.5);
  drawArrow(canvas, Offset(w * 0.42, h * 0.51), Offset(w * 0.58, h * 0.51), t.secondaryStroke);
  drawPillLabel(canvas, '+ Q = λm', Offset(w * 0.50, h * 0.34), t, color: t.secondary, fontSize: 10.5);
}

void _drawIceMeltingGraph(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final ox = w * 0.18, oy = h * 0.70;
  drawArrow(canvas, Offset(ox, h * 0.88), Offset(ox, h * 0.14), t.mutedStroke, headLength: 7);
  drawArrow(canvas, Offset(w * 0.12, oy), Offset(w * 0.90, oy), t.mutedStroke, headLength: 7);
  drawPlainText(canvas, 't, °C', Offset(ox - 24, h * 0.16), t, fontSize: 10.5);
  drawPlainText(canvas, 'Q', Offset(w * 0.92, oy), t, fontSize: 10.5);
  drawPlainText(canvas, '0°', Offset(ox - 14, oy - 6), t, fontSize: 10);

  final p0 = Offset(ox, h * 0.84);
  final p1 = Offset(w * 0.44, oy);
  final p2 = Offset(w * 0.82, oy);
  canvas.drawLine(p0, p1, t.stroke..strokeWidth = 2.8);
  canvas.drawLine(p1, p2, t.auxStroke..strokeWidth = 3.0);
  drawPointDot(canvas, p0, t.primary, t);
  drawPointDot(canvas, p1, t.accent, t);
  drawPointDot(canvas, p2, t.accent, t);

  drawPillLabel(canvas, '−20°C', Offset(ox - 24, h * 0.84), t, color: t.primary, fontSize: 10);
  drawPillLabel(canvas, 'Q₁ = cmΔt', Offset(w * 0.34, h * 0.82), t, color: t.primary, fontSize: 10.5);
  drawPillLabel(canvas, 'Плавление: Q₂ = λm', Offset(w * 0.64, h * 0.46), t, color: t.accent, fontSize: 10.5);
}

void _drawSteamCondenseGraph(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final ox = w * 0.18, oy = h * 0.82;
  drawArrow(canvas, Offset(ox, oy + 10), Offset(ox, h * 0.14), t.mutedStroke, headLength: 7);
  drawArrow(canvas, Offset(ox - 10, oy), Offset(w * 0.90, oy), t.mutedStroke, headLength: 7);
  drawPlainText(canvas, 't, °C', Offset(ox - 24, h * 0.16), t, fontSize: 10.5);
  drawPlainText(canvas, 'Время / Q', Offset(w * 0.84, oy + 12), t, fontSize: 10);

  final p0 = Offset(ox, h * 0.24);
  final p1 = Offset(w * 0.50, h * 0.24);
  final p2 = Offset(w * 0.82, h * 0.68);
  canvas.drawLine(p0, p1, t.auxStroke..strokeWidth = 3.0);
  canvas.drawLine(p1, p2, t.stroke..strokeWidth = 2.8);
  drawPointDot(canvas, p0, t.accent, t);
  drawPointDot(canvas, p1, t.accent, t);
  drawPointDot(canvas, p2, t.primary, t);

  drawPillLabel(canvas, '100 °C', Offset(ox - 24, h * 0.24), t, color: t.accent, fontSize: 10);
  drawPillLabel(canvas, '20 °C', Offset(ox - 24, h * 0.68), t, color: t.primary, fontSize: 10);
  drawPillLabel(canvas, 'Q₁ = Lm', Offset(w * 0.34, h * 0.38), t, color: t.accent, fontSize: 10.5);
  drawPillLabel(canvas, 'Q₂ = cmΔt', Offset(w * 0.74, h * 0.44), t, color: t.primary, fontSize: 10.5);
}

void _drawHumidityGauge(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final bar = Rect.fromLTWH(w * 0.16, h * 0.44, w * 0.68, 26);
  canvas.drawRRect(RRect.fromRectAndRadius(bar, const Radius.circular(10)), t.mutedStroke);
  final filled = Rect.fromLTWH(bar.left, bar.top, bar.width * 0.60, bar.height);
  canvas.drawRRect(RRect.fromRectAndRadius(filled, const Radius.circular(10)), t.fill);
  canvas.drawRRect(RRect.fromRectAndRadius(filled, const Radius.circular(10)), t.stroke);
  drawPillLabel(canvas, 'p = 1.4 кПа', Offset(bar.left + bar.width * 0.30, h * 0.24), t, color: t.primary);
  drawPillLabel(canvas, 'p_нас = 2.33 кПа (100%)', Offset(bar.right - 56, h * 0.24), t, color: t.secondary, fontSize: 10.5);
  drawPillLabel(canvas, 'φ = (1.4 / 2.33) · 100% ≈ 60%', Offset(w * 0.50, h * 0.80), t, color: t.accent);
}

void _drawHeatEngine(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final heater = RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(w * 0.34, h * 0.22), width: 130, height: 34), const Radius.circular(10));
  final engine = RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(w * 0.34, h * 0.52), width: 110, height: 34), const Radius.circular(10));
  final cooler = RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(w * 0.34, h * 0.82), width: 130, height: 34), const Radius.circular(10));
  canvas.drawRRect(heater, t.auxFill);
  canvas.drawRRect(heater, t.auxStroke);
  canvas.drawRRect(engine, t.fill);
  canvas.drawRRect(engine, t.stroke);
  canvas.drawRRect(cooler, t.secondaryFill);
  canvas.drawRRect(cooler, t.secondaryStroke);

  drawPillLabel(canvas, 'Нагреватель', heater.center, t, color: t.accent, fontSize: 10.5);
  drawPillLabel(canvas, 'Двигатель', engine.center, t, color: t.primary, fontSize: 10.5);
  drawPillLabel(canvas, 'Холодильник', cooler.center, t, color: t.secondary, fontSize: 10.5);

  drawArrow(canvas, Offset(w * 0.34, h * 0.32), Offset(w * 0.34, h * 0.42), t.auxStroke, headLength: 6);
  drawArrow(canvas, Offset(w * 0.34, h * 0.62), Offset(w * 0.34, h * 0.72), t.secondaryStroke, headLength: 6);
  drawArrow(canvas, Offset(w * 0.49, h * 0.52), Offset(w * 0.65, h * 0.52), t.stroke, headLength: 7);

  drawPillLabel(canvas, 'Q₁ = 50 кДж', Offset(w * 0.14, h * 0.37), t, color: t.accent, fontSize: 10.5);
  drawPillLabel(canvas, 'Q₂ = 35 кДж', Offset(w * 0.14, h * 0.67), t, color: t.secondary, fontSize: 10.5);
  drawPillLabel(canvas, 'A = 15 кДж\nη = ?', Offset(w * 0.78, h * 0.52), t, color: t.primary);
}

void _drawChargesTouch(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  // Before
  canvas.drawCircle(Offset(w * 0.16, h * 0.44), 22, t.auxFill);
  canvas.drawCircle(Offset(w * 0.16, h * 0.44), 22, t.auxStroke);
  canvas.drawCircle(Offset(w * 0.34, h * 0.44), 22, t.secondaryFill);
  canvas.drawCircle(Offset(w * 0.34, h * 0.44), 22, t.secondaryStroke);
  drawPillLabel(canvas, '+8', Offset(w * 0.16, h * 0.44), t, color: t.accent);
  drawPillLabel(canvas, '−2', Offset(w * 0.34, h * 0.44), t, color: t.secondary);
  drawPlainText(canvas, 'До касания', Offset(w * 0.25, h * 0.78), t, fontSize: 10.5);

  drawArrow(canvas, Offset(w * 0.43, h * 0.44), Offset(w * 0.55, h * 0.44), t.stroke);

  // After
  canvas.drawCircle(Offset(w * 0.66, h * 0.44), 22, t.fill);
  canvas.drawCircle(Offset(w * 0.66, h * 0.44), 22, t.stroke);
  canvas.drawCircle(Offset(w * 0.84, h * 0.44), 22, t.fill);
  canvas.drawCircle(Offset(w * 0.84, h * 0.44), 22, t.stroke);
  drawPillLabel(canvas, '+3', Offset(w * 0.66, h * 0.44), t, color: t.primary);
  drawPillLabel(canvas, '+3', Offset(w * 0.84, h * 0.44), t, color: t.primary);
  drawPlainText(canvas, 'После: (+8−2)/2 = +3 нКл', Offset(w * 0.75, h * 0.78), t, fontSize: 10.5);
}

void _drawCoulombLaw(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final p1 = Offset(w * 0.28, h * 0.48), p2 = Offset(w * 0.72, h * 0.48);
  drawDashedLine(canvas, p1, p2, t.mutedStroke);
  drawArrow(canvas, p1, Offset(p1.dx - 44, p1.dy), t.auxStroke);
  drawArrow(canvas, p2, Offset(p2.dx + 44, p2.dy), t.auxStroke);
  drawPointDot(canvas, p1, t.primary, t, r: 9);
  drawPointDot(canvas, p2, t.primary, t, r: 9);
  drawPillLabel(canvas, 'q₁ = 2 мкКл', Offset(p1.dx, h * 0.22), t, color: t.primary, fontSize: 10.5);
  drawPillLabel(canvas, 'q₂ = 5 мкКл', Offset(p2.dx, h * 0.22), t, color: t.primary, fontSize: 10.5);
  drawPillLabel(canvas, 'r = 0.3 м', Offset(w * 0.50, h * 0.64), t, color: t.secondary, fontSize: 10.5);
  drawPillLabel(canvas, 'F = ?', Offset(p1.dx - 48, h * 0.70), t, color: t.accent, fontSize: 10.5);
  drawPillLabel(canvas, 'F = ?', Offset(p2.dx + 48, h * 0.70), t, color: t.accent, fontSize: 10.5);
}

void _drawElectronsWire(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final wire = RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(w * 0.50, h * 0.48), width: w * 0.72, height: 48), const Radius.circular(24));
  canvas.drawRRect(wire, t.fill);
  canvas.drawRRect(wire, t.stroke);
  for (int i = 0; i < 4; i++) {
    final x = w * 0.24 + i * w * 0.16;
    drawPointDot(canvas, Offset(x, h * 0.48), t.accent, t, r: 6);
    drawArrow(canvas, Offset(x + 8, h * 0.48), Offset(x + 28, h * 0.48), t.auxStroke, headLength: 6);
  }
  drawPillLabel(canvas, 'I = 2.5 А, t = 240 с', Offset(w * 0.50, h * 0.18), t, color: t.primary);
  drawPillLabel(canvas, 'q = I·t, N = q / |e|', Offset(w * 0.50, h * 0.80), t, color: t.accent);
}

void _drawOhmCircuit(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final l = w * 0.24, r = w * 0.76, top = h * 0.26, bot = h * 0.76;
  // Circuit loop
  canvas.drawRect(Rect.fromLTRB(l, top, r, bot), t.stroke);
  // Resistor on top
  final res = Rect.fromCenter(center: Offset(w * 0.50, top), width: 76, height: 24);
  canvas.drawRect(res, Paint()..color = t.isDark ? const Color(0xFF131B2E) : Colors.white);
  canvas.drawRect(res, t.auxStroke);
  drawPillLabel(canvas, 'R = 80 Ом', Offset(w * 0.50, top - 22), t, color: t.accent, fontSize: 10.5);
  // Source on bottom
  final src = Rect.fromCenter(center: Offset(w * 0.50, bot), width: 32, height: 24);
  canvas.drawRect(src, Paint()..color = t.isDark ? const Color(0xFF131B2E) : Colors.white);
  canvas.drawLine(Offset(w * 0.48, bot - 14), Offset(w * 0.48, bot + 14), t.stroke);
  canvas.drawLine(Offset(w * 0.52, bot - 8), Offset(w * 0.52, bot + 8), t.stroke..strokeWidth = 3.4);
  drawPillLabel(canvas, 'U = 24 В', Offset(w * 0.50, bot + 22), t, color: t.primary, fontSize: 10.5);
  // Current arrow
  drawArrow(canvas, Offset(l, h * 0.58), Offset(l, h * 0.40), t.secondaryStroke, headLength: 7);
  drawPillLabel(canvas, 'I = ?', Offset(l - 28, h * 0.50), t, color: t.secondary);
}

void _drawWireResistance(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final body = RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(w * 0.46, h * 0.48), width: w * 0.54, height: 34), const Radius.circular(17));
  canvas.drawRRect(body, t.fill);
  canvas.drawRRect(body, t.stroke);
  canvas.drawOval(Rect.fromCenter(center: Offset(body.right - 6, h * 0.48), width: 14, height: 34), t.auxFill);
  canvas.drawOval(Rect.fromCenter(center: Offset(body.right - 6, h * 0.48), width: 14, height: 34), t.auxStroke);
  drawArrow(canvas, Offset(body.left, h * 0.22), Offset(body.right, h * 0.22), t.mutedStroke, headLength: 6);
  drawPillLabel(canvas, 'l = 20 м (нихром)', Offset(body.center.dx, h * 0.16), t, color: t.primary, fontSize: 10.5);
  drawPillLabel(canvas, 'S = 0.4 мм²', Offset(w * 0.84, h * 0.48), t, color: t.accent, fontSize: 10.5);
  drawPillLabel(canvas, 'R = ρ · l / S = ?', Offset(w * 0.50, h * 0.80), t, color: t.secondary);
}

void _drawParallelCircuit(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final l = w * 0.22, r = w * 0.78, y1 = h * 0.24, y2 = h * 0.54, yb = h * 0.82;
  // Main frame
  canvas.drawLine(Offset(l, y1), Offset(l, yb), t.stroke);
  canvas.drawLine(Offset(r, y1), Offset(r, yb), t.stroke);
  canvas.drawLine(Offset(l, y1), Offset(r, y1), t.stroke);
  canvas.drawLine(Offset(l, y2), Offset(r, y2), t.stroke);
  canvas.drawLine(Offset(l, yb), Offset(r, yb), t.stroke);
  drawPointDot(canvas, Offset(l, y2), t.primary, t);
  drawPointDot(canvas, Offset(r, y2), t.primary, t);

  final r1 = Rect.fromCenter(center: Offset(w * 0.50, y1), width: 72, height: 22);
  final r2 = Rect.fromCenter(center: Offset(w * 0.50, y2), width: 72, height: 22);
  canvas.drawRect(r1, Paint()..color = t.isDark ? const Color(0xFF131B2E) : Colors.white);
  canvas.drawRect(r1, t.auxStroke);
  canvas.drawRect(r2, Paint()..color = t.isDark ? const Color(0xFF131B2E) : Colors.white);
  canvas.drawRect(r2, t.secondaryStroke);
  drawPillLabel(canvas, 'R₁ = 4 Ом', r1.center, t, color: t.accent, fontSize: 10.5);
  drawPillLabel(canvas, 'R₂ = 6 Ом', r2.center, t, color: t.secondary, fontSize: 10.5);
  drawPillLabel(canvas, 'U = 12 В', Offset(w * 0.50, yb), t, color: t.primary, fontSize: 10.5);
}

void _drawElectricKettle(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final body = RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(w * 0.30, h * 0.52), width: 74, height: 74), const Radius.circular(14));
  canvas.drawRRect(body, t.fill);
  canvas.drawRRect(body, t.stroke);
  // Heating spiral inside
  final zig = Path()
    ..moveTo(w * 0.22, h * 0.66)
    ..lineTo(w * 0.26, h * 0.56)
    ..lineTo(w * 0.30, h * 0.66)
    ..lineTo(w * 0.34, h * 0.56)
    ..lineTo(w * 0.38, h * 0.66);
  canvas.drawPath(zig, t.auxStroke);
  drawPillLabel(canvas, 'P = 2200 Вт\nU = 220 В', Offset(w * 0.68, h * 0.34), t, color: t.primary);
  drawPillLabel(canvas, 'I = P / U\nR = U / I', Offset(w * 0.68, h * 0.68), t, color: t.accent);
}

void _drawJouleHeating(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  canvas.drawLine(Offset(w * 0.14, h * 0.50), Offset(w * 0.86, h * 0.50), t.stroke);
  final res = Rect.fromCenter(center: Offset(w * 0.48, h * 0.50), width: 96, height: 34);
  canvas.drawRect(res, t.auxFill);
  canvas.drawRect(res, t.auxStroke);
  drawPillLabel(canvas, 'R = 20 Ом', res.center, t, color: t.accent);
  drawArrow(canvas, Offset(w * 0.16, h * 0.34), Offset(w * 0.30, h * 0.34), t.secondaryStroke, headLength: 7);
  drawPillLabel(canvas, 'I = 3 А', Offset(w * 0.22, h * 0.20), t, color: t.secondary);
  drawPillLabel(canvas, 't = 5 мин = 300 с', Offset(w * 0.76, h * 0.24), t, color: t.primary, fontSize: 10.5);
  drawPillLabel(canvas, 'Q = I²·R·t = ?', Offset(w * 0.50, h * 0.80), t, color: t.accent);
}

void _drawCompassMagnet(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  // Bar magnet
  final leftHalf = Rect.fromLTWH(w * 0.14, h * 0.36, w * 0.22, 34);
  final rightHalf = Rect.fromLTWH(w * 0.36, h * 0.36, w * 0.22, 34);
  canvas.drawRect(leftHalf, t.auxFill);
  canvas.drawRect(leftHalf, t.auxStroke);
  canvas.drawRect(rightHalf, t.fill);
  canvas.drawRect(rightHalf, t.stroke);
  drawPillLabel(canvas, 'N ?', leftHalf.center, t, color: t.accent);
  drawPillLabel(canvas, 'S ?', rightHalf.center, t, color: t.primary);

  // Compass
  final c = Offset(w * 0.78, h * 0.45);
  canvas.drawCircle(c, 28, t.secondaryFill);
  canvas.drawCircle(c, 28, t.secondaryStroke);
  drawArrow(canvas, Offset(c.dx - 16, c.dy), Offset(c.dx + 18, c.dy), t.auxStroke, headLength: 8);
  drawPillLabel(canvas, 'S→N стрелка', Offset(w * 0.78, h * 0.82), t, color: t.secondary, fontSize: 10.5);
}

void _drawAmpereForce(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  // B field crosses
  for (int ix = 0; ix < 4; ix++) {
    for (int iy = 0; iy < 3; iy++) {
      final p = Offset(w * 0.18 + ix * w * 0.16, h * 0.24 + iy * h * 0.25);
      canvas.drawCircle(p, 7, t.mutedStroke);
      canvas.drawLine(p + const Offset(-4, -4), p + const Offset(4, 4), t.mutedStroke);
      canvas.drawLine(p + const Offset(4, -4), p + const Offset(-4, 4), t.mutedStroke);
    }
  }
  // Conductor with current I
  canvas.drawLine(Offset(w * 0.16, h * 0.56), Offset(w * 0.68, h * 0.56), t.stroke..strokeWidth = 5);
  drawArrow(canvas, Offset(w * 0.22, h * 0.42), Offset(w * 0.56, h * 0.42), t.secondaryStroke);
  drawPillLabel(canvas, 'I = 4 А, l = 0.25 м', Offset(w * 0.40, h * 0.22), t, color: t.secondary, fontSize: 10.5);
  drawArrow(canvas, Offset(w * 0.42, h * 0.56), Offset(w * 0.42, h * 0.82), t.auxStroke);
  drawPillLabel(canvas, 'F_А = B·I·l', Offset(w * 0.78, h * 0.52), t, color: t.accent);
  drawPillLabel(canvas, 'B = 0.2 Тл', Offset(w * 0.78, h * 0.24), t, color: t.primary);
}

void _drawLenzRing(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  // Magnet moving right
  final m = Rect.fromLTWH(w * 0.14, h * 0.42, w * 0.24, 30);
  canvas.drawRect(m, t.auxFill);
  canvas.drawRect(m, t.auxStroke);
  drawPillLabel(canvas, 'N', Offset(m.right - 16, m.center.dy), t, color: t.accent);
  drawArrow(canvas, Offset(m.right + 6, m.center.dy), Offset(m.right + 34, m.center.dy), t.auxStroke, headLength: 7);

  // Hanging aluminum ring swinging away
  final pivot = Offset(w * 0.62, h * 0.10);
  final ringCenter = Offset(w * 0.74, h * 0.54);
  canvas.drawLine(pivot, Offset(ringCenter.dx, ringCenter.dy - 24), t.mutedStroke);
  canvas.drawOval(Rect.fromCenter(center: ringCenter, width: 22, height: 48), t.stroke..strokeWidth = 3.0);
  drawArrow(canvas, Offset(ringCenter.dx + 18, ringCenter.dy), Offset(ringCenter.dx + 44, ringCenter.dy), t.secondaryStroke, headLength: 7);
  drawPillLabel(canvas, 'Отталкивается!', Offset(w * 0.76, h * 0.86), t, color: t.secondary, fontSize: 10.5);
}
