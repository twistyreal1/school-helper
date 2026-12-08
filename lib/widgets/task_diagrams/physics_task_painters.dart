import 'package:flutter/material.dart';
import 'task_paint_helpers.dart';

/// Отрисовывает схемы, графики и физические модели к темам и задачам 7–9 классов.
bool paintPhysicsTaskDiagram(Canvas canvas, Size size, String type, TaskPaintTheme t) {
  switch (type) {
    case 'phys7_forces':
      _drawForcesAlongLine(canvas, size, t);
      return true;
    case 'phys7_hydrostatic':
      _drawHydrostaticAndVessels(canvas, size, t);
      return true;
    case 'phys7_archimedes':
      _drawArchimedesAndFloating(canvas, size, t);
      return true;
    case 'phys7_lever':
      _drawLeverAndMoments(canvas, size, t);
      return true;
    case 'phys7_pulley':
      _drawFixedAndMovablePulley(canvas, size, t);
      return true;
    case 'phys9_kinematics_graph':
      _drawKinematicsVelocityGraph(canvas, size, t);
      return true;
    case 'phys9_circular_motion':
      _drawCircularMotion(canvas, size, t);
      return true;
    case 'phys9_momentum':
      _drawMomentumCollision(canvas, size, t);
      return true;
    case 'phys9_pendulum':
      _drawPendulums(canvas, size, t);
      return true;
    case 'phys9_nuclear_decay':
      _drawNuclearDecay(canvas, size, t);
      return true;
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

void _drawForcesAlongLine(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  drawDashedLine(canvas, Offset(w * 0.50, h * 0.08), Offset(w * 0.50, h * 0.92), t.mutedStroke);

  // Left: same direction
  drawPlainText(canvas, 'В одну сторону', Offset(w * 0.25, h * 0.12), t, fontSize: 10.5);
  final blockL = Rect.fromCenter(center: Offset(w * 0.14, h * 0.46), width: 26, height: 22);
  canvas.drawRect(blockL, t.fill);
  canvas.drawRect(blockL, t.stroke);
  drawArrow(canvas, Offset(blockL.right, h * 0.41), Offset(w * 0.44, h * 0.41), t.stroke, headLength: 7);
  drawArrow(canvas, Offset(blockL.right, h * 0.52), Offset(w * 0.37, h * 0.52), t.auxStroke, headLength: 7);
  drawPillLabel(canvas, 'F₁', Offset(w * 0.31, h * 0.27), t, color: t.primary, fontSize: 10);
  drawPillLabel(canvas, 'F₂', Offset(w * 0.28, h * 0.66), t, color: t.accent, fontSize: 10);
  drawPillLabel(canvas, 'R = F₁ + F₂', Offset(w * 0.25, h * 0.86), t, color: t.secondary, fontSize: 10.5);

  // Right: opposite directions
  drawPlainText(canvas, 'В разные стороны', Offset(w * 0.75, h * 0.12), t, fontSize: 10.5);
  final blockR = Rect.fromCenter(center: Offset(w * 0.73, h * 0.46), width: 26, height: 22);
  canvas.drawRect(blockR, t.fill);
  canvas.drawRect(blockR, t.stroke);
  drawArrow(canvas, Offset(blockR.right, h * 0.46), Offset(w * 0.95, h * 0.46), t.stroke, headLength: 7);
  drawArrow(canvas, Offset(blockR.left, h * 0.46), Offset(w * 0.55, h * 0.46), t.auxStroke, headLength: 7);
  drawPillLabel(canvas, 'F₁', Offset(w * 0.87, h * 0.29), t, color: t.primary, fontSize: 10);
  drawPillLabel(canvas, 'F₂', Offset(w * 0.61, h * 0.29), t, color: t.accent, fontSize: 10);
  drawPillLabel(canvas, 'R = |F₁ − F₂|', Offset(w * 0.75, h * 0.86), t, color: t.secondary, fontSize: 10.5);
}

void _drawHydrostaticAndVessels(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  drawDashedLine(canvas, Offset(w * 0.49, h * 0.08), Offset(w * 0.49, h * 0.92), t.mutedStroke);

  // Left: hydrostatic column pressure
  drawPlainText(canvas, 'Давление столба', Offset(w * 0.25, h * 0.10), t, fontSize: 10.5);
  final l = w * 0.09, r = w * 0.31, top = h * 0.20, bot = h * 0.74, surf = h * 0.31;
  canvas.drawRect(Rect.fromLTRB(l + 2, surf, r - 2, bot - 2), t.fill);
  canvas.drawPath(
    Path()..moveTo(l, top)..lineTo(l, bot)..lineTo(r, bot)..lineTo(r, top),
    t.stroke,
  );
  canvas.drawLine(Offset(l, surf), Offset(r, surf), t.auxStroke);
  drawPlainText(canvas, 'ρ', Offset((l + r) / 2, h * 0.52), t, color: t.primary, fontSize: 12);

  final hx = w * 0.37;
  canvas.drawLine(Offset(hx, surf), Offset(hx, bot), t.auxStroke);
  canvas.drawLine(Offset(hx - 4, surf), Offset(hx + 4, surf), t.auxStroke);
  canvas.drawLine(Offset(hx - 4, bot), Offset(hx + 4, bot), t.auxStroke);
  drawPillLabel(canvas, 'h', Offset(hx + 14, (surf + bot) / 2), t, color: t.accent, fontSize: 10);
  drawPillLabel(canvas, 'p = ρ · g · h', Offset(w * 0.25, h * 0.88), t, color: t.primary, fontSize: 10.5);

  // Right: communicating vessels
  drawPlainText(canvas, 'Сообщающиеся сосуды', Offset(w * 0.74, h * 0.10), t, fontSize: 10.5);
  final uLevel = h * 0.38;
  final uBot = h * 0.74;
  final uInBot = h * 0.66;
  final lx1 = w * 0.57, lx2 = w * 0.63;
  final rx1 = w * 0.77, rx2 = w * 0.91;

  // Water fill inside U-vessel
  final water = Path()
    ..moveTo(lx1, uLevel)
    ..lineTo(lx1, uBot)
    ..lineTo(rx2, uBot)
    ..lineTo(rx2, uLevel)
    ..lineTo(rx1, uLevel)
    ..lineTo(rx1, uInBot)
    ..lineTo(lx2, uInBot)
    ..lineTo(lx2, uLevel)
    ..close();
  canvas.drawPath(water, t.fill);

  // Vessel walls
  canvas.drawPath(
    Path()
      ..moveTo(lx1, h * 0.22)
      ..lineTo(lx1, uBot)
      ..lineTo(rx2, uBot)
      ..lineTo(rx2, h * 0.22),
    t.stroke,
  );
  canvas.drawPath(
    Path()
      ..moveTo(lx2, h * 0.22)
      ..lineTo(lx2, uInBot)
      ..lineTo(rx1, uInBot)
      ..lineTo(rx1, h * 0.22),
    t.stroke,
  );
  drawDashedLine(canvas, Offset(w * 0.54, uLevel), Offset(w * 0.94, uLevel), t.auxStroke, dashLength: 5, gapLength: 3);
  drawPillLabel(canvas, 'h₁ = h₂', Offset(w * 0.74, h * 0.25), t, color: t.accent, fontSize: 10);
  drawPillLabel(canvas, 'p₁ = p₂', Offset(w * 0.74, h * 0.88), t, color: t.secondary, fontSize: 10.5);
}

void _drawArchimedesAndFloating(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;

  // Left: Archimedes force
  final l1 = w * 0.06, r1 = w * 0.34, t1 = h * 0.20, b1 = h * 0.74, surf1 = h * 0.28;
  canvas.drawRect(Rect.fromLTRB(l1 + 2, surf1, r1 - 2, b1 - 2), t.fill);
  canvas.drawPath(
    Path()..moveTo(l1, t1)..lineTo(l1, b1)..lineTo(r1, b1)..lineTo(r1, t1),
    t.stroke,
  );
  final cube = Rect.fromCenter(center: Offset((l1 + r1) / 2, h * 0.52), width: 26, height: 24);
  canvas.drawRect(cube, t.auxFill);
  canvas.drawRect(cube, t.auxStroke);
  drawArrow(canvas, Offset(cube.center.dx, cube.top), Offset(cube.center.dx, h * 0.20), t.secondaryStroke, headLength: 6);
  drawArrow(canvas, Offset(cube.center.dx, cube.bottom), Offset(cube.center.dx, h * 0.72), t.auxStroke, headLength: 6);
  drawPillLabel(canvas, 'F_А', Offset(cube.right + 14, h * 0.26), t, color: t.secondary, fontSize: 9.5);
  drawPillLabel(canvas, 'F_т', Offset(cube.right + 14, h * 0.66), t, color: t.accent, fontSize: 9.5);
  drawPillLabel(canvas, 'F_А = ρ_ж·g·V', Offset(w * 0.20, h * 0.88), t, color: t.primary, fontSize: 10);

  // Right: 3 floating regimes
  drawPlainText(canvas, 'Условия плавания тел', Offset(w * 0.68, h * 0.10), t, fontSize: 10.5);
  final l2 = w * 0.42, r2 = w * 0.95, t2 = h * 0.20, b2 = h * 0.74, surf2 = h * 0.34;
  canvas.drawRect(Rect.fromLTRB(l2 + 2, surf2, r2 - 2, b2 - 2), t.fill);
  canvas.drawPath(
    Path()..moveTo(l2, t2)..lineTo(l2, b2)..lineTo(r2, b2)..lineTo(r2, t2),
    t.stroke,
  );
  canvas.drawLine(Offset(l2, surf2), Offset(r2, surf2), t.mutedStroke);

  // 1) Floating up
  final c1 = Rect.fromCenter(center: Offset(w * 0.51, surf2), width: 18, height: 18);
  canvas.drawRect(c1, t.secondaryFill);
  canvas.drawRect(c1, t.secondaryStroke);
  drawPlainText(canvas, 'ρ_т<ρ_ж', Offset(w * 0.51, h * 0.22), t, color: t.secondary, fontSize: 9.5);

  // 2) Suspended
  final c2 = Rect.fromCenter(center: Offset(w * 0.69, h * 0.53), width: 18, height: 18);
  canvas.drawRect(c2, t.fill);
  canvas.drawRect(c2, t.stroke);
  drawPlainText(canvas, 'ρ_т=ρ_ж', Offset(w * 0.69, h * 0.40), t, color: t.primary, fontSize: 9.5);

  // 3) Sunk
  final c3 = Rect.fromCenter(center: Offset(w * 0.86, b2 - 11), width: 18, height: 18);
  canvas.drawRect(c3, t.auxFill);
  canvas.drawRect(c3, t.auxStroke);
  drawPlainText(canvas, 'ρ_т>ρ_ж', Offset(w * 0.86, h * 0.53), t, color: t.accent, fontSize: 9.5);

  drawPillLabel(canvas, 'всплывает • плавает • тонет', Offset(w * 0.68, h * 0.88), t, color: t.secondary, fontSize: 10);
}

void _drawLeverAndMoments(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final px = w * 0.36, py = h * 0.46;
  final xL = w * 0.14, xR = w * 0.86;

  // Fulcrum triangle
  final tri = Path()
    ..moveTo(px, py)
    ..lineTo(px - 14, h * 0.68)
    ..lineTo(px + 14, h * 0.68)
    ..close();
  canvas.drawPath(tri, t.secondaryFill);
  canvas.drawPath(tri, t.secondaryStroke);

  // Lever beam
  canvas.drawLine(Offset(xL, py), Offset(xR, py), t.stroke..strokeWidth = 3.2);
  drawPointDot(canvas, Offset(px, py), t.secondary, t);

  // Forces
  drawArrow(canvas, Offset(xL, py), Offset(xL, h * 0.77), t.auxStroke, headLength: 7);
  drawPillLabel(canvas, 'F₁', Offset(xL, h * 0.88), t, color: t.accent, fontSize: 10.5);

  drawArrow(canvas, Offset(xR, py), Offset(xR, h * 0.72), t.stroke, headLength: 7);
  drawPillLabel(canvas, 'F₂', Offset(xR, h * 0.85), t, color: t.primary, fontSize: 10.5);

  // Lever arms l1, l2 above beam
  final yArm = h * 0.28;
  drawDashedLine(canvas, Offset(xL, yArm), Offset(xL, py), t.mutedStroke, dashLength: 4, gapLength: 3);
  drawDashedLine(canvas, Offset(px, yArm), Offset(px, py), t.mutedStroke, dashLength: 4, gapLength: 3);
  drawDashedLine(canvas, Offset(xR, yArm), Offset(xR, py), t.mutedStroke, dashLength: 4, gapLength: 3);
  canvas.drawLine(Offset(xL, yArm), Offset(px - 3, yArm), t.auxStroke);
  canvas.drawLine(Offset(px + 3, yArm), Offset(xR, yArm), t.stroke);
  drawPillLabel(canvas, 'l₁', Offset((xL + px) / 2, h * 0.16), t, color: t.accent, fontSize: 10);
  drawPillLabel(canvas, 'l₂', Offset((px + xR) / 2, h * 0.16), t, color: t.primary, fontSize: 10);

  drawPillLabel(canvas, 'F₁ · l₁ = F₂ · l₂', Offset(w * 0.56, h * 0.86), t, color: t.secondary, fontSize: 11);
}

void _drawFixedAndMovablePulley(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  drawDashedLine(canvas, Offset(w * 0.50, h * 0.08), Offset(w * 0.50, h * 0.92), t.mutedStroke);

  // Left: Fixed pulley
  final cx1 = w * 0.24;
  final cy1 = h * 0.35;
  const r = 17.0;
  drawPlainText(canvas, 'Неподвижный блок', Offset(cx1, h * 0.09), t, fontSize: 10.5);
  canvas.drawLine(Offset(cx1 - 28, h * 0.17), Offset(cx1 + 28, h * 0.17), t.mutedStroke..strokeWidth = 2.4);
  canvas.drawLine(Offset(cx1, h * 0.17), Offset(cx1, cy1), t.mutedStroke..strokeWidth = 2.0);
  canvas.drawCircle(Offset(cx1, cy1), r, t.fill);
  canvas.drawCircle(Offset(cx1, cy1), r, t.stroke);
  drawPointDot(canvas, Offset(cx1, cy1), t.primary, t, r: 3.2);

  // Rope & load P on left, force F down on right
  canvas.drawLine(Offset(cx1 - r, cy1), Offset(cx1 - r, h * 0.58), t.stroke);
  final load1 = Rect.fromCenter(center: Offset(cx1 - r, h * 0.65), width: 22, height: 18);
  canvas.drawRect(load1, t.fill);
  canvas.drawRect(load1, t.stroke);
  drawPlainText(canvas, 'P', load1.center, t, color: t.primary, fontSize: 10);

  drawArrow(canvas, Offset(cx1 + r, cy1), Offset(cx1 + r, h * 0.69), t.auxStroke, headLength: 7);
  drawPillLabel(canvas, 'F = P', Offset(cx1 + r + 24, h * 0.54), t, color: t.accent, fontSize: 10);
  drawPillLabel(canvas, 'Выигрыша нет', Offset(cx1, h * 0.88), t, color: t.secondary, fontSize: 10);

  // Right: Movable pulley
  final cx2 = w * 0.72;
  final cy2 = h * 0.47;
  drawPlainText(canvas, 'Подвижный блок', Offset(cx2, h * 0.09), t, fontSize: 10.5);
  canvas.drawLine(Offset(cx2 - 28, h * 0.17), Offset(cx2 + 28, h * 0.17), t.mutedStroke..strokeWidth = 2.4);
  canvas.drawCircle(Offset(cx2, cy2), r, t.auxFill);
  canvas.drawCircle(Offset(cx2, cy2), r, t.auxStroke);
  drawPointDot(canvas, Offset(cx2, cy2), t.accent, t, r: 3.2);

  // Rope anchored left, pulled up right
  canvas.drawLine(Offset(cx2 - r, h * 0.17), Offset(cx2 - r, cy2), t.stroke);
  drawArrow(canvas, Offset(cx2 + r, cy2), Offset(cx2 + r, h * 0.21), t.auxStroke, headLength: 7);
  canvas.drawLine(Offset(cx2, cy2), Offset(cx2, h * 0.61), t.mutedStroke..strokeWidth = 1.8);
  final load2 = Rect.fromCenter(center: Offset(cx2, h * 0.67), width: 22, height: 18);
  canvas.drawRect(load2, t.fill);
  canvas.drawRect(load2, t.stroke);
  drawPlainText(canvas, 'P', load2.center, t, color: t.primary, fontSize: 10);

  drawPillLabel(canvas, 'F = P/2', Offset(cx2 + r + 26, h * 0.34), t, color: t.accent, fontSize: 10);
  drawPillLabel(canvas, 'Выигрыш 2×', Offset(cx2, h * 0.88), t, color: t.secondary, fontSize: 10);
}

void _drawKinematicsVelocityGraph(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final ox = w * 0.16, oy = h * 0.80;
  drawArrow(canvas, Offset(ox, h * 0.88), Offset(ox, h * 0.12), t.mutedStroke, headLength: 7);
  drawArrow(canvas, Offset(w * 0.10, oy), Offset(w * 0.92, oy), t.mutedStroke, headLength: 7);
  drawPlainText(canvas, 'v_x', Offset(ox - 16, h * 0.14), t, fontSize: 11);
  drawPlainText(canvas, 't', Offset(w * 0.94, oy), t, fontSize: 11);
  drawPlainText(canvas, '0', Offset(ox - 10, oy + 10), t, fontSize: 10);

  final p0 = Offset(ox, h * 0.56);
  final p1 = Offset(w * 0.56, h * 0.22);

  // Shaded area under v_x(t)
  final trap = Path()
    ..moveTo(ox, oy)
    ..lineTo(p0.dx, p0.dy)
    ..lineTo(p1.dx, p1.dy)
    ..lineTo(p1.dx, oy)
    ..close();
  canvas.drawPath(trap, t.fill);

  drawDashedLine(canvas, p1, Offset(p1.dx, oy), t.mutedStroke, dashLength: 4, gapLength: 3);
  drawDashedLine(canvas, p1, Offset(ox, p1.dy), t.mutedStroke, dashLength: 4, gapLength: 3);

  canvas.drawLine(p0, p1, t.stroke..strokeWidth = 2.8);
  drawPointDot(canvas, p0, t.primary, t);
  drawPointDot(canvas, p1, t.accent, t);

  drawPlainText(canvas, 'v₀x', Offset(ox - 17, p0.dy), t, color: t.primary, fontSize: 10.5);
  drawPlainText(canvas, 'v_x', Offset(ox - 16, p1.dy), t, color: t.accent, fontSize: 10.5);
  drawPlainText(canvas, 't₁', Offset(p1.dx, oy + 11), t, color: t.primary, fontSize: 10.5);

  drawPillLabel(canvas, 's_x = S_трап', Offset(w * 0.36, h * 0.62), t, color: t.secondary, fontSize: 10.5);
  drawPillLabel(canvas, 'v_x = v₀x + a_x·t', Offset(w * 0.77, h * 0.26), t, color: t.accent, fontSize: 10.5);
  drawPillLabel(canvas, 's_x = v₀x·t + a_x·t²/2', Offset(w * 0.77, h * 0.56), t, color: t.primary, fontSize: 10);
}

void _drawCircularMotion(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final c = Offset(w * 0.28, h * 0.54);
  final r = h * 0.34;

  canvas.drawCircle(c, r, t.stroke);
  drawPointDot(canvas, c, t.primary, t, r: 3.4);
  drawPlainText(canvas, 'O', Offset(c.dx - 11, c.dy + 9), t, fontSize: 10.5);

  // Radius R to bottom-left
  final rEnd = Offset(c.dx - r * 0.707, c.dy + r * 0.707);
  drawDashedLine(canvas, c, rEnd, t.mutedStroke, dashLength: 4, gapLength: 3);
  drawPlainText(canvas, 'R', Offset(c.dx - r * 0.45, c.dy + r * 0.25), t, color: t.primary, fontSize: 10.5);

  // Point M at top of circle
  final m = Offset(c.dx, c.dy - r);
  drawArrow(canvas, m, Offset(m.dx + r * 1.15, m.dy), t.auxStroke, headLength: 7);
  drawArrow(canvas, m, Offset(m.dx, m.dy + r * 0.68), t.secondaryStroke, headLength: 7);
  drawRightAngleMarker(canvas, m, const Offset(1, 0), const Offset(0, 1), t.mutedStroke, size: 8);
  drawPointDot(canvas, m, t.accent, t, r: 4.5);

  drawPillLabel(canvas, 'v⃗', Offset(m.dx + r * 0.85, m.dy - 14), t, color: t.accent, fontSize: 10.5);
  drawPillLabel(canvas, 'a⃗_ц', Offset(m.dx - 19, m.dy + r * 0.42), t, color: t.secondary, fontSize: 10);

  drawPillLabel(canvas, 'v⃗ ⊥ a⃗_ц (по касательной)', Offset(w * 0.74, h * 0.22), t, color: t.primary, fontSize: 10);
  drawPillLabel(canvas, 'a_ц = v² / R = ω²R', Offset(w * 0.74, h * 0.50), t, color: t.secondary, fontSize: 10.5);
  drawPillLabel(canvas, 'T = 2πR / v = 1 / ν', Offset(w * 0.74, h * 0.78), t, color: t.accent, fontSize: 10.5);
}

void _drawMomentumCollision(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;

  // Before collision
  final y1 = h * 0.23;
  drawPlainText(canvas, 'До:', Offset(w * 0.08, y1), t, fontSize: 10.5);
  final b1 = Offset(w * 0.25, y1);
  final b2 = Offset(w * 0.77, y1);
  canvas.drawCircle(b1, 14, t.fill);
  canvas.drawCircle(b1, 14, t.stroke);
  drawPlainText(canvas, 'm₁', b1, t, color: t.primary, fontSize: 10);
  drawArrow(canvas, Offset(b1.dx + 16, y1), Offset(w * 0.44, y1), t.stroke, headLength: 6);
  drawPlainText(canvas, 'v₁', Offset(w * 0.39, y1 - 12), t, color: t.primary, fontSize: 10);

  canvas.drawCircle(b2, 14, t.auxFill);
  canvas.drawCircle(b2, 14, t.auxStroke);
  drawPlainText(canvas, 'm₂', b2, t, color: t.accent, fontSize: 10);
  drawArrow(canvas, Offset(b2.dx - 16, y1), Offset(w * 0.58, y1), t.auxStroke, headLength: 6);
  drawPlainText(canvas, 'v₂', Offset(w * 0.63, y1 - 12), t, color: t.accent, fontSize: 10);

  drawDashedLine(canvas, Offset(w * 0.06, h * 0.42), Offset(w * 0.94, h * 0.42), t.mutedStroke);

  // After collision
  final y2 = h * 0.60;
  drawPlainText(canvas, 'После:', Offset(w * 0.10, y2), t, fontSize: 10.5);
  final a1 = Offset(w * 0.40, y2);
  final a2 = Offset(w * 0.62, y2);
  canvas.drawCircle(a1, 14, t.fill);
  canvas.drawCircle(a1, 14, t.stroke);
  drawPlainText(canvas, 'm₁', a1, t, color: t.primary, fontSize: 10);
  drawArrow(canvas, Offset(a1.dx - 16, y2), Offset(w * 0.22, y2), t.stroke, headLength: 6);
  drawPlainText(canvas, 'u₁', Offset(w * 0.27, y2 - 12), t, color: t.primary, fontSize: 10);

  canvas.drawCircle(a2, 14, t.auxFill);
  canvas.drawCircle(a2, 14, t.auxStroke);
  drawPlainText(canvas, 'm₂', a2, t, color: t.accent, fontSize: 10);
  drawArrow(canvas, Offset(a2.dx + 16, y2), Offset(w * 0.80, y2), t.auxStroke, headLength: 6);
  drawPlainText(canvas, 'u₂', Offset(w * 0.75, y2 - 12), t, color: t.accent, fontSize: 10);

  drawPillLabel(canvas, 'm₁v⃗₁ + m₂v⃗₂ = m₁u⃗₁ + m₂u⃗₂ = const', Offset(w * 0.50, h * 0.87), t, color: t.secondary, fontSize: 10.5);
}

void _drawPendulums(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  drawDashedLine(canvas, Offset(w * 0.50, h * 0.08), Offset(w * 0.50, h * 0.92), t.mutedStroke);

  // Left: Mathematical pendulum
  final x1 = w * 0.22;
  drawPlainText(canvas, 'Математический', Offset(w * 0.25, h * 0.09), t, fontSize: 10.5);
  canvas.drawLine(Offset(w * 0.12, h * 0.17), Offset(w * 0.36, h * 0.17), t.mutedStroke..strokeWidth = 2.4);
  final pivot = Offset(x1, h * 0.17);
  drawDashedLine(canvas, pivot, Offset(x1, h * 0.68), t.mutedStroke, dashLength: 4, gapLength: 3);
  final bob = Offset(x1 + 32, h * 0.58);
  canvas.drawLine(pivot, bob, t.stroke);
  canvas.drawCircle(bob, 11, t.auxFill);
  canvas.drawCircle(bob, 11, t.auxStroke);
  drawPlainText(canvas, 'm', bob, t, color: t.accent, fontSize: 10);
  drawPlainText(canvas, 'l', Offset(x1 + 24, h * 0.34), t, color: t.primary, fontSize: 11);
  drawPillLabel(canvas, 'T = 2π · √(l / g)', Offset(w * 0.25, h * 0.87), t, color: t.primary, fontSize: 10.5);

  // Right: Spring pendulum
  final x2 = w * 0.74;
  drawPlainText(canvas, 'Пружинный', Offset(w * 0.75, h * 0.09), t, fontSize: 10.5);
  canvas.drawLine(Offset(x2 - 26, h * 0.17), Offset(x2 + 26, h * 0.17), t.mutedStroke..strokeWidth = 2.4);
  final spring = Path()..moveTo(x2, h * 0.17)..lineTo(x2, h * 0.22);
  const coils = 5;
  final yStart = h * 0.22, yEnd = h * 0.46;
  final dy = (yEnd - yStart) / (coils * 2);
  for (int i = 0; i < coils * 2; i++) {
    final sx = i.isEven ? x2 - 9 : x2 + 9;
    spring.lineTo(sx, yStart + (i + 1) * dy);
  }
  spring.lineTo(x2, h * 0.50);
  canvas.drawPath(spring, t.stroke);
  drawPlainText(canvas, 'k', Offset(x2 + 19, h * 0.34), t, color: t.primary, fontSize: 11);

  final mass = Rect.fromCenter(center: Offset(x2, h * 0.58), width: 32, height: 22);
  canvas.drawRect(mass, t.secondaryFill);
  canvas.drawRect(mass, t.secondaryStroke);
  drawPlainText(canvas, 'm', mass.center, t, color: t.secondary, fontSize: 10.5);
  drawArrow(canvas, Offset(x2 - 26, h * 0.54), Offset(x2 - 26, h * 0.42), t.mutedStroke, headLength: 5);
  drawArrow(canvas, Offset(x2 - 26, h * 0.62), Offset(x2 - 26, h * 0.74), t.mutedStroke, headLength: 5);
  drawPillLabel(canvas, 'T = 2π · √(m / k)', Offset(w * 0.75, h * 0.87), t, color: t.secondary, fontSize: 10.5);
}

void _drawNuclide(Canvas canvas, Offset center, String topA, String botZ, String sym, Color color, TaskPaintTheme t) {
  final box = RRect.fromRectAndRadius(Rect.fromCenter(center: center, width: 52, height: 32), const Radius.circular(8));
  canvas.drawRRect(box, Paint()..color = color.withValues(alpha: t.isDark ? 0.16 : 0.09));
  canvas.drawRRect(
    box,
    Paint()
      ..color = color.withValues(alpha: 0.55)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2,
  );
  drawPlainText(canvas, topA, Offset(center.dx - 11, center.dy - 7), t, color: color, fontSize: 8.5);
  drawPlainText(canvas, botZ, Offset(center.dx - 11, center.dy + 7), t, color: color, fontSize: 8.5);
  drawPlainText(canvas, sym, Offset(center.dx + 9, center.dy), t, color: color, fontSize: 13, fontWeight: FontWeight.w800);
}

void _drawNuclearDecay(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;

  // Alpha decay row
  final y1 = h * 0.24;
  drawPillLabel(canvas, 'α-распад', Offset(w * 0.13, y1), t, color: t.accent, fontSize: 10);
  _drawNuclide(canvas, Offset(w * 0.34, y1), 'A', 'Z', 'X', t.primary, t);
  drawArrow(canvas, Offset(w * 0.43, y1), Offset(w * 0.51, y1), t.stroke, headLength: 6);
  _drawNuclide(canvas, Offset(w * 0.62, y1), 'A−4', 'Z−2', 'Y', t.secondary, t);
  drawPlainText(canvas, '+', Offset(w * 0.74, y1), t, fontSize: 12);
  _drawNuclide(canvas, Offset(w * 0.86, y1), '4', '2', 'He', t.accent, t);

  // Beta decay row
  final y2 = h * 0.56;
  drawPillLabel(canvas, 'β-распад', Offset(w * 0.13, y2), t, color: t.primary, fontSize: 10);
  _drawNuclide(canvas, Offset(w * 0.34, y2), 'A', 'Z', 'X', t.primary, t);
  drawArrow(canvas, Offset(w * 0.43, y2), Offset(w * 0.51, y2), t.stroke, headLength: 6);
  _drawNuclide(canvas, Offset(w * 0.62, y2), 'A', 'Z+1', 'Y', t.secondary, t);
  drawPlainText(canvas, '+', Offset(w * 0.74, y2), t, fontSize: 12);
  _drawNuclide(canvas, Offset(w * 0.86, y2), '0', '−1', 'e', t.accent, t);

  drawPillLabel(canvas, 'Законы сохранения: сумма A и сумма Z постоянны', Offset(w * 0.50, h * 0.87), t, color: t.secondary, fontSize: 10);
}
