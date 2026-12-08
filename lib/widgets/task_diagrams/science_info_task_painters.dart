import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'task_paint_helpers.dart';

/// Отрисовывает наглядные схемы по Химии, Информатике, Географии и Биологии 8 кл.
bool paintScienceInfoTaskDiagram(Canvas canvas, Size size, String type, TaskPaintTheme t) {
  switch (type) {
    // --- ХИМИЯ 8 ---
    case 'chem_task_flame':
      _drawFlameZones(canvas, size, t);
      return true;
    case 'chem_task_mixture':
      _drawMixtureSeparation(canvas, size, t);
      return true;
    case 'chem_task_hydrogen_tube':
      _drawHydrogenTube(canvas, size, t);
      return true;
    case 'chem_task_solution_nacl':
      _drawSaltBeakerChem(canvas, size, t);
      return true;
    case 'chem_task_atom_na':
      _drawAtomSodium(canvas, size, t);
      return true;
    case 'chem_task_shells_cl':
      _drawChlorineShells(canvas, size, t);
      return true;
    case 'chem_task_h2o_bond':
      _drawWaterMolecule(canvas, size, t);
      return true;
    case 'chem_task_crystal_lattice':
      _drawMetalVsIonicLattice(canvas, size, t);
      return true;

    // --- ИНФОРМАТИКА 7–9 ---
    case 'inf_task_dec_to_bin':
      _drawDecToBin37(canvas, size, t);
      return true;
    case 'inf_task_bin_add':
      _drawBinAdd(canvas, size, t);
      return true;
    case 'inf_task_byte_code':
      _drawTwoComplementByte(canvas, size, t);
      return true;
    case 'inf_task_branch_flow':
      _drawBranchFlowchart(canvas, size, t);
      return true;
    case 'inf_task_loop_flow':
      _drawLoopFlowchart(canvas, size, t);
      return true;
    case 'inf_task_units_ladder':
      _drawInfoUnitsLadder(canvas, size, t);
      return true;
    case 'inf_task_raster_vs_vector':
      _drawRasterVsVector(canvas, size, t);
      return true;
    case 'inf_task_sound_sampling':
      _drawSoundSampling(canvas, size, t);
      return true;
    case 'inf_task_logic_gates':
      _drawLogicGates(canvas, size, t);
      return true;
    case 'inf_task_truth_table':
      _drawTruthTableSchema(canvas, size, t);
      return true;
    case 'inf_task_graph_path':
      _drawGraphShortestPath(canvas, size, t);
      return true;
    case 'inf_task_euler_sets':
      _drawEulerSets(canvas, size, t);
      return true;
    case 'inf_task_excel_refs':
      _drawExcelRefs(canvas, size, t);
      return true;
    case 'inf_task_fano_tree':
      _drawFanoTree(canvas, size, t);
      return true;

    // --- ГЕОГРАФИЯ 8 ---
    case 'geo_task_timezones':
      _drawTimezoneFlight(canvas, size, t);
      return true;
    case 'geo_task_climate_graph':
      _drawClimateGraph(canvas, size, t);
      return true;
    case 'geo_task_river_slope':
      _drawRiverSlope(canvas, size, t);
      return true;
    case 'geo_task_permafrost_piles':
      _drawPermafrostPiles(canvas, size, t);
      return true;
    case 'geo_task_altitudinal_zones':
      _drawAltitudinalZones(canvas, size, t);
      return true;

    // --- БИОЛОГИЯ 8 ---
    case 'bio_task_phagocytosis':
      _drawPhagocytosis(canvas, size, t);
      return true;
    case 'bio_task_hydra_reflex':
      _drawHydraReflex(canvas, size, t);
      return true;
    case 'bio_task_liver_fluke':
      _drawLiverFlukeCycle(canvas, size, t);
      return true;
    case 'bio_task_amniotic_egg':
      _drawAmnioticEgg(canvas, size, t);
      return true;
    default:
      return false;
  }
}

void _drawFlameZones(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final cx = w * 0.30;
  // Wick + lamp neck
  canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(cx, h * 0.84), width: 42, height: 20), const Radius.circular(6)), t.stroke);
  // Outer flame
  final outer = Path()
    ..moveTo(cx, h * 0.14)
    ..quadraticBezierTo(cx + 36, h * 0.50, cx + 22, h * 0.74)
    ..lineTo(cx - 22, h * 0.74)
    ..quadraticBezierTo(cx - 36, h * 0.50, cx, h * 0.14)
    ..close();
  canvas.drawPath(outer, t.auxFill);
  canvas.drawPath(outer, t.auxStroke);
  // Inner cone
  final inner = Path()
    ..moveTo(cx, h * 0.38)
    ..quadraticBezierTo(cx + 16, h * 0.58, cx + 10, h * 0.74)
    ..lineTo(cx - 10, h * 0.74)
    ..quadraticBezierTo(cx - 16, h * 0.58, cx, h * 0.38)
    ..close();
  canvas.drawPath(inner, t.fill);
  canvas.drawPath(inner, t.stroke);

  drawPillLabel(canvas, 'Верхняя: самая горячая (нагревать здесь!)', Offset(w * 0.68, h * 0.24), t, color: t.accent, fontSize: 10.5);
  drawPillLabel(canvas, 'Средняя: яркая, светится', Offset(w * 0.68, h * 0.50), t, color: t.secondary, fontSize: 10.5);
  drawPillLabel(canvas, 'Нижняя: тёмная, холодная', Offset(w * 0.68, h * 0.74), t, color: t.primary, fontSize: 10.5);
}

void _drawMixtureSeparation(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final steps = [
    ('1. + Вода\nОпилки всплыли', t.primary),
    ('2. Фильтр\nПесок остался', t.secondary),
    ('3. Выпаривание\nСоль NaCl', t.accent),
  ];
  for (int i = 0; i < 3; i++) {
    final cx = w * (0.18 + i * 0.32);
    final box = RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(cx, h * 0.50), width: w * 0.25, height: 64), const Radius.circular(12));
    canvas.drawRRect(box, Paint()..color = steps[i].$2.withValues(alpha: 0.13));
    canvas.drawRRect(box, Paint()..color = steps[i].$2..style = PaintingStyle.stroke..strokeWidth = 1.9);
    drawPillLabel(canvas, steps[i].$1, box.center, t, color: steps[i].$2, fontSize: 10.5);
    if (i < 2) {
      drawArrow(canvas, Offset(box.right + 4, h * 0.50), Offset(box.right + w * 0.06, h * 0.50), t.mutedStroke, headLength: 6);
    }
  }
}

void _drawHydrogenTube(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  // Inverted test tube
  final tube = Path()
    ..moveTo(w * 0.24, h * 0.74)
    ..lineTo(w * 0.24, h * 0.26)
    ..arcToPoint(Offset(w * 0.38, h * 0.26), radius: const Radius.circular(24))
    ..lineTo(w * 0.38, h * 0.74);
  canvas.drawPath(tube, t.fill);
  canvas.drawPath(tube, t.stroke);
  // Gas delivery tube entering from bottom
  canvas.drawLine(Offset(w * 0.12, h * 0.84), Offset(w * 0.31, h * 0.84), t.secondaryStroke);
  canvas.drawLine(Offset(w * 0.31, h * 0.84), Offset(w * 0.31, h * 0.44), t.secondaryStroke);
  drawArrow(canvas, Offset(w * 0.31, h * 0.42), Offset(w * 0.31, h * 0.28), t.auxStroke, headLength: 7);
  drawPillLabel(canvas, 'H₂ ↑ легче воздуха!\nM(H₂)=2 < 29', Offset(w * 0.68, h * 0.46), t, color: t.accent, fontSize: 11);
}

void _drawSaltBeakerChem(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final b = RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(w * 0.30, h * 0.52), width: 88, height: 78), const Radius.circular(12));
  canvas.drawRRect(b, t.fill);
  canvas.drawRRect(b, t.stroke);
  drawPillLabel(canvas, '180 г воды\n+ 20 г NaCl', b.center, t, color: t.primary, fontSize: 10.5);
  drawArrow(canvas, Offset(b.right + 8, h * 0.52), Offset(b.right + 38, h * 0.52), t.auxStroke);
  drawPillLabel(canvas, 'm_р-ра = 200 г\nω = 20/200 = 10%', Offset(w * 0.74, h * 0.52), t, color: t.accent, fontSize: 11);
}

void _drawAtomSodium(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final c = Offset(w * 0.36, h * 0.50);
  for (final r in [26.0, 44.0, 62.0]) {
    canvas.drawCircle(c, r, t.mutedStroke);
  }
  canvas.drawCircle(c, 16, t.auxFill);
  canvas.drawCircle(c, 16, t.auxStroke);
  drawPlainText(canvas, '+11', c, t, color: t.accent, fontSize: 11);
  drawPillLabel(canvas, '²³₁₁Na:\np⁺ = 11\ne⁻ = 11\nn⁰ = 23−11 = 12', Offset(w * 0.76, h * 0.50), t, color: t.primary, fontSize: 11);
}

void _drawChlorineShells(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final c = Offset(w * 0.22, h * 0.52);
  canvas.drawCircle(c, 18, t.auxFill);
  canvas.drawCircle(c, 18, t.auxStroke);
  drawPlainText(canvas, '+17', c, t, color: t.accent, fontSize: 11);
  final counts = ['2e⁻', '8e⁻', '7e⁻'];
  for (int i = 0; i < 3; i++) {
    final r = 46.0 + i * 32.0;
    canvas.drawArc(Rect.fromCircle(center: c, radius: r), -0.65, 1.3, false, t.stroke);
    drawPillLabel(canvas, counts[i], Offset(c.dx + r + 14, c.dy + (i - 1) * 26), t, color: i == 2 ? t.accent : t.primary, fontSize: 10.5);
  }
  drawPillLabel(canvas, '₁₇Cl: 3 периода,\nVIIA группа', Offset(w * 0.78, h * 0.48), t, color: t.secondary, fontSize: 11);
}

void _drawWaterMolecule(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final o = Offset(w * 0.36, h * 0.36);
  final h1 = Offset(w * 0.22, h * 0.70), h2 = Offset(w * 0.50, h * 0.70);
  canvas.drawLine(o, h1, t.stroke..strokeWidth = 3.0);
  canvas.drawLine(o, h2, t.stroke..strokeWidth = 3.0);
  drawAngleArc(canvas, o, h1, h2, t.auxStroke, radius: 22);
  drawPointDot(canvas, o, t.accent, t, r: 16);
  drawPointDot(canvas, h1, t.primary, t, r: 12);
  drawPointDot(canvas, h2, t.primary, t, r: 12);
  drawPlainText(canvas, 'O', o, t, color: Colors.white, fontSize: 12);
  drawPlainText(canvas, 'H', h1, t, color: Colors.white, fontSize: 10.5);
  drawPlainText(canvas, 'H', h2, t, color: Colors.white, fontSize: 10.5);
  drawPillLabel(canvas, '2 общие пары e⁻\nПолярная связь', Offset(w * 0.76, h * 0.50), t, color: t.accent, fontSize: 11);
}

void _drawMetalVsIonicLattice(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  drawPillLabel(canvas, 'Металл (ковкий)', Offset(w * 0.26, h * 0.16), t, color: t.primary, fontSize: 10.5);
  for (int r = 0; r < 2; r++) {
    for (int c = 0; c < 4; c++) {
      final dx = r == 0 ? 12.0 : 0.0;
      drawPointDot(canvas, Offset(w * 0.12 + c * 24 + dx, h * 0.42 + r * 24), t.primary, t, r: 7);
    }
  }
  drawArrow(canvas, Offset(w * 0.06, h * 0.42), Offset(w * 0.14, h * 0.42), t.auxStroke, headLength: 6);
  drawPlainText(canvas, 'Слои скользят', Offset(w * 0.26, h * 0.80), t, fontSize: 10.5);

  drawPillLabel(canvas, 'NaCl (хрупкий)', Offset(w * 0.74, h * 0.16), t, color: t.accent, fontSize: 10.5);
  for (int r = 0; r < 2; r++) {
    for (int c = 0; c < 4; c++) {
      final col = (r + c) % 2 == 0 ? t.accent : t.secondary;
      drawPointDot(canvas, Offset(w * 0.62 + c * 24, h * 0.42 + r * 24), col, t, r: 7);
    }
  }
  drawPlainText(canvas, '+/+ отталкиваются → скол', Offset(w * 0.74, h * 0.80), t, color: t.accent, fontSize: 10);
}

void _drawDecToBin37(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  drawPillLabel(canvas, '37 ÷ 2 = 18 (ост. 1)\n18 ÷ 2 = 9  (ост. 0)\n9  ÷ 2 = 4  (ост. 1)', Offset(w * 0.28, h * 0.42), t, color: t.primary, fontSize: 10.5);
  drawArrow(canvas, Offset(w * 0.48, h * 0.42), Offset(w * 0.58, h * 0.42), t.auxStroke);
  drawPillLabel(canvas, '4 ÷ 2 = 2 (ост. 0)\n2 ÷ 2 = 1 (ост. 0)\n1 ÷ 2 = 0 (ост. 1)', Offset(w * 0.76, h * 0.42), t, color: t.secondary, fontSize: 10.5);
  drawPillLabel(canvas, 'Снизу вверх: 37₁₀ = 100101₂', Offset(w * 0.50, h * 0.82), t, color: t.accent);
}

void _drawBinAdd(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final box = RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(w * 0.36, h * 0.50), width: 150, height: 104), const Radius.circular(14));
  canvas.drawRRect(box, t.fill);
  canvas.drawRRect(box, t.stroke);
  drawPlainText(canvas, '  1 0 1 1₂  (11)', Offset(w * 0.36, h * 0.30), t, fontSize: 12);
  drawPlainText(canvas, '+ 1 1 0 1₂  (13)', Offset(w * 0.36, h * 0.48), t, fontSize: 12);
  canvas.drawLine(Offset(box.left + 16, h * 0.58), Offset(box.right - 16, h * 0.58), t.stroke);
  drawPlainText(canvas, '1 1 0 0 0₂  (24)', Offset(w * 0.36, h * 0.72), t, color: t.accent, fontSize: 12.5);
  drawPillLabel(canvas, '1 + 1 = 10₂\n(0 пишем,\n1 в перенос)', Offset(w * 0.76, h * 0.50), t, color: t.secondary, fontSize: 10.5);
}

void _drawTwoComplementByte(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final bits = ['1', '1', '1', '1', '0', '0', '1', '1'];
  final cellW = 28.0;
  final startX = w * 0.50 - 4 * cellW;
  for (int i = 0; i < 8; i++) {
    final rect = Rect.fromLTWH(startX + i * cellW, h * 0.36, cellW - 2, 34);
    final isSign = i == 0;
    canvas.drawRRect(RRect.fromRectAndRadius(rect, const Radius.circular(6)), isSign ? t.auxFill : t.fill);
    canvas.drawRRect(RRect.fromRectAndRadius(rect, const Radius.circular(6)), isSign ? t.auxStroke : t.stroke);
    drawPlainText(canvas, bits[i], rect.center, t, color: isSign ? t.accent : t.primary, fontSize: 13);
  }
  drawPillLabel(canvas, '+13: 00001101 → инверсия: 11110010 → +1:', Offset(w * 0.50, h * 0.18), t, color: t.primary, fontSize: 10.5);
  drawPillLabel(canvas, 'Знаковый бит = 1 (−) | Доп. код −13', Offset(w * 0.50, h * 0.76), t, color: t.accent, fontSize: 10.5);
}

void _drawBranchFlowchart(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final cx = w * 0.50;
  final diamond = Path()
    ..moveTo(cx, h * 0.14)
    ..lineTo(cx + 62, h * 0.36)
    ..lineTo(cx, h * 0.58)
    ..lineTo(cx - 62, h * 0.36)
    ..close();
  canvas.drawPath(diamond, t.auxFill);
  canvas.drawPath(diamond, t.auxStroke);
  drawPillLabel(canvas, 'a > b ?', Offset(cx, h * 0.36), t, color: t.accent);

  drawArrow(canvas, Offset(cx - 62, h * 0.36), Offset(w * 0.22, h * 0.64), t.secondaryStroke, headLength: 6);
  drawArrow(canvas, Offset(cx + 62, h * 0.36), Offset(w * 0.78, h * 0.64), t.stroke, headLength: 6);
  drawPillLabel(canvas, 'Да: max = a', Offset(w * 0.22, h * 0.76), t, color: t.secondary);
  drawPillLabel(canvas, 'Нет: max = b', Offset(w * 0.78, h * 0.76), t, color: t.primary);
}

void _drawLoopFlowchart(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final cx = w * 0.38;
  final diamond = Path()
    ..moveTo(cx, h * 0.18)
    ..lineTo(cx + 58, h * 0.38)
    ..lineTo(cx, h * 0.58)
    ..lineTo(cx - 58, h * 0.38)
    ..close();
  canvas.drawPath(diamond, t.auxFill);
  canvas.drawPath(diamond, t.auxStroke);
  drawPillLabel(canvas, 'i ≤ N ?', Offset(cx, h * 0.38), t, color: t.accent);
  drawArrow(canvas, Offset(cx, h * 0.58), Offset(cx, h * 0.72), t.stroke, headLength: 6);
  drawPillLabel(canvas, 'Да: S = S + i', Offset(cx, h * 0.80), t, color: t.primary);
  drawArrow(canvas, Offset(cx + 58, h * 0.38), Offset(w * 0.78, h * 0.38), t.secondaryStroke, headLength: 6);
  drawPillLabel(canvas, 'Нет → Вывод S', Offset(w * 0.78, h * 0.54), t, color: t.secondary);
}

void _drawTimezoneFlight(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final pM = Offset(w * 0.22, h * 0.56), pK = Offset(w * 0.78, h * 0.56);
  canvas.drawLine(pM, pK, t.mutedStroke);
  drawArrow(canvas, Offset(pM.dx, h * 0.38), Offset(pK.dx, h * 0.38), t.auxStroke);
  drawPointDot(canvas, pM, t.primary, t, r: 7);
  drawPointDot(canvas, pK, t.accent, t, r: 7);
  drawPillLabel(canvas, 'Москва (МСК)\nВылет 08:00', Offset(pM.dx, h * 0.78), t, color: t.primary, fontSize: 10.5);
  drawPillLabel(canvas, 'Полёт 5 ч + Пояс +4 ч', Offset(w * 0.50, h * 0.22), t, color: t.secondary, fontSize: 10.5);
  drawPillLabel(canvas, 'Красноярск\n08+5+4 = 17:00', Offset(pK.dx, h * 0.78), t, color: t.accent, fontSize: 10.5);
}

void _drawClimateGraph(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final ox = w * 0.16, oy = h * 0.64;
  drawArrow(canvas, Offset(ox, h * 0.88), Offset(ox, h * 0.14), t.mutedStroke, headLength: 6);
  drawArrow(canvas, Offset(ox - 8, oy), Offset(w * 0.86, oy), t.mutedStroke, headLength: 6);
  // Temp curve: Jan -38 -> Jul +19 -> Dec -35
  final pJan = Offset(ox + 16, h * 0.84);
  final pJul = Offset(w * 0.50, h * 0.22);
  final pDec = Offset(w * 0.82, h * 0.82);
  final curve = Path()
    ..moveTo(pJan.dx, pJan.dy)
    ..quadraticBezierTo(w * 0.34, h * 0.42, pJul.dx, pJul.dy)
    ..quadraticBezierTo(w * 0.68, h * 0.42, pDec.dx, pDec.dy);
  canvas.drawPath(curve, t.auxStroke..strokeWidth = 2.6);
  drawPointDot(canvas, pJan, t.primary, t);
  drawPointDot(canvas, pJul, t.accent, t);
  drawPillLabel(canvas, 'Янв −38°C', Offset(pJan.dx + 24, pJan.dy), t, color: t.primary, fontSize: 10);
  drawPillLabel(canvas, 'Июль +19°C', Offset(pJul.dx, pJul.dy - 14), t, color: t.accent, fontSize: 10);
  drawPillLabel(canvas, 'Ампл. 57°C | Осадки 240 мм', Offset(w * 0.68, h * 0.88), t, color: t.secondary, fontSize: 10);
}

void _drawRiverSlope(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final src = Offset(w * 0.18, h * 0.24), mouth = Offset(w * 0.84, h * 0.74);
  canvas.drawLine(src, mouth, t.stroke..strokeWidth = 3.2);
  drawDashedLine(canvas, src, Offset(src.dx, mouth.dy), t.auxStroke);
  drawDashedLine(canvas, Offset(src.dx, mouth.dy), mouth, t.mutedStroke);
  drawPointDot(canvas, src, t.accent, t);
  drawPointDot(canvas, mouth, t.primary, t);
  drawPillLabel(canvas, 'Исток 350 м', Offset(src.dx + 32, src.dy - 12), t, color: t.accent, fontSize: 10.5);
  drawPillLabel(canvas, 'Устье 50 м', Offset(mouth.dx - 20, mouth.dy + 14), t, color: t.primary, fontSize: 10.5);
  drawPillLabel(canvas, 'Падение H = 300 м', Offset(src.dx + 46, (src.dy + mouth.dy) / 2), t, color: t.accent, fontSize: 10.5);
  drawPillLabel(canvas, 'L = 2000 км', Offset((src.dx + mouth.dx) / 2, mouth.dy + 14), t, color: t.secondary, fontSize: 10.5);
}

void _drawPermafrostPiles(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  // Permafrost ground
  canvas.drawRect(Rect.fromLTWH(w * 0.12, h * 0.68, w * 0.76, h * 0.22), t.fill);
  canvas.drawLine(Offset(w * 0.12, h * 0.68), Offset(w * 0.88, h * 0.68), t.stroke);
  // Piles
  for (final x in [w * 0.28, w * 0.44, w * 0.60]) {
    canvas.drawLine(Offset(x, h * 0.46), Offset(x, h * 0.82), t.secondaryStroke..strokeWidth = 4);
  }
  // House on top
  final house = Rect.fromLTWH(w * 0.24, h * 0.22, w * 0.40, h * 0.24);
  canvas.drawRect(house, t.auxFill);
  canvas.drawRect(house, t.auxStroke);
  drawPillLabel(canvas, 'Тёплое здание / трубы', house.center, t, color: t.accent, fontSize: 10.5);
  drawPillLabel(canvas, 'Воздушный зазор (не топит мерзлоту!)', Offset(w * 0.50, h * 0.57), t, color: t.secondary, fontSize: 10);
  drawPlainText(canvas, 'Вечная мерзлота', Offset(w * 0.50, h * 0.80), t, color: t.primary, fontSize: 10.5);
}

void _drawAltitudinalZones(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  // Caucasus tall mountain
  final m1 = Path()..moveTo(w * 0.12, h * 0.82)..lineTo(w * 0.32, h * 0.18)..lineTo(w * 0.52, h * 0.82)..close();
  canvas.drawPath(m1, t.auxFill);
  canvas.drawPath(m1, t.auxStroke);
  drawPillLabel(canvas, 'Кавказ (юг, >5000 м)\n6–7 поясов', Offset(w * 0.32, h * 0.56), t, color: t.accent, fontSize: 10);
  // Polar Ural low mountain
  final m2 = Path()..moveTo(w * 0.62, h * 0.82)..lineTo(w * 0.76, h * 0.52)..lineTo(w * 0.90, h * 0.82)..close();
  canvas.drawPath(m2, t.fill);
  canvas.drawPath(m2, t.stroke);
  drawPillLabel(canvas, 'Полярный Урал\n2 пояса', Offset(w * 0.76, h * 0.68), t, color: t.primary, fontSize: 10);
}

void _drawPhagocytosis(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final steps = [('1. Захват\nложноножками', t.primary), ('2. Втягивание\nвнутрь', t.secondary), ('3. Фагосома\nпереваривание', t.accent)];
  for (int i = 0; i < 3; i++) {
    final cx = w * (0.18 + i * 0.32);
    canvas.drawCircle(Offset(cx, h * 0.44), 28, Paint()..color = steps[i].$2.withValues(alpha: 0.14));
    canvas.drawCircle(Offset(cx, h * 0.44), 28, Paint()..color = steps[i].$2..style = PaintingStyle.stroke..strokeWidth = 2);
    drawPointDot(canvas, Offset(cx + (i == 0 ? 28 : 0), h * 0.44), t.accent, t, r: 6);
    drawPillLabel(canvas, steps[i].$1, Offset(cx, h * 0.80), t, color: steps[i].$2, fontSize: 10);
    if (i < 2) drawArrow(canvas, Offset(cx + 34, h * 0.44), Offset(cx + w * 0.20, h * 0.44), t.mutedStroke, headLength: 6);
  }
}

void _drawHydraReflex(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  drawPillLabel(canvas, 'Укол иглой\n(раздражитель)', Offset(w * 0.18, h * 0.46), t, color: t.accent, fontSize: 10.5);
  drawArrow(canvas, Offset(w * 0.32, h * 0.46), Offset(w * 0.42, h * 0.46), t.auxStroke, headLength: 6);
  drawPillLabel(canvas, 'Нервная сеть\n(все клетки)', Offset(w * 0.54, h * 0.46), t, color: t.primary, fontSize: 10.5);
  drawArrow(canvas, Offset(w * 0.66, h * 0.46), Offset(w * 0.74, h * 0.46), t.secondaryStroke, headLength: 6);
  drawPillLabel(canvas, 'Гидра сжалась\nв комочек', Offset(w * 0.85, h * 0.46), t, color: t.secondary, fontSize: 10.5);
}

void _drawLiverFlukeCycle(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final nodes = [
    (Offset(w * 0.24, h * 0.24), '1. Корова (осн.)', t.primary),
    (Offset(w * 0.74, h * 0.24), '2. Яйцо → Вода', t.secondary),
    (Offset(w * 0.74, h * 0.76), '3. Прудовик (пром.)', t.accent),
    (Offset(w * 0.24, h * 0.76), '4. Циста на траве', t.primary),
  ];
  for (final n in nodes) {
    drawPillLabel(canvas, n.$2, n.$1, t, color: n.$3, fontSize: 10.5);
  }
  drawArrow(canvas, Offset(w * 0.42, h * 0.24), Offset(w * 0.56, h * 0.24), t.mutedStroke, headLength: 6);
  drawArrow(canvas, Offset(w * 0.74, h * 0.38), Offset(w * 0.74, h * 0.62), t.mutedStroke, headLength: 6);
  drawArrow(canvas, Offset(w * 0.54, h * 0.76), Offset(w * 0.40, h * 0.76), t.mutedStroke, headLength: 6);
  drawArrow(canvas, Offset(w * 0.24, h * 0.62), Offset(w * 0.24, h * 0.38), t.mutedStroke, headLength: 6);
}

void _drawAmnioticEgg(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final c = Offset(w * 0.32, h * 0.50);
  canvas.drawOval(Rect.fromCenter(center: c, width: 120, height: 84), t.fill);
  canvas.drawOval(Rect.fromCenter(center: c, width: 120, height: 84), t.stroke);
  canvas.drawOval(Rect.fromCenter(center: c, width: 88, height: 58), t.secondaryStroke);
  canvas.drawCircle(Offset(c.dx - 12, c.dy - 6), 14, t.auxFill);
  canvas.drawCircle(Offset(c.dx - 12, c.dy - 6), 14, t.auxStroke);
  canvas.drawCircle(Offset(c.dx + 18, c.dy + 10), 12, t.secondaryFill);
  drawPillLabel(canvas, 'Зародыш в амнионе\n(водная оболочка)\n+ желток + скорлупа', Offset(w * 0.73, h * 0.50), t, color: t.accent, fontSize: 10.5);
}

void _drawInfoUnitsLadder(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final units = ['бит', 'байт', 'Кбайт', 'Мбайт', 'Гбайт'];
  final mults = ['×8', '×1024', '×1024', '×1024'];
  final stepX = w * 0.175;
  final startX = w * 0.15;
  for (int i = 0; i < units.length; i++) {
    final cx = startX + i * stepX;
    final cy = h * 0.72 - i * (h * 0.11);
    final box = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset(cx, cy), width: 54, height: 26),
      const Radius.circular(8),
    );
    canvas.drawRRect(box, i == 0 ? t.auxFill : t.fill);
    canvas.drawRRect(box, i == 0 ? t.auxStroke : t.stroke);
    drawPlainText(canvas, units[i], box.center, t, color: i == 0 ? t.accent : t.primary, fontSize: 10.5);
    if (i < units.length - 1) {
      final nx = startX + (i + 1) * stepX;
      final ny = h * 0.72 - (i + 1) * (h * 0.11);
      drawArrow(canvas, Offset(cx + 22, cy - 10), Offset(nx - 22, ny + 10), t.secondaryStroke, headLength: 5);
      drawPlainText(canvas, mults[i], Offset((cx + nx) / 2 + 12, (cy + ny) / 2 + 12), t, color: t.secondary, fontSize: 9.5);
    }
  }
  drawPillLabel(canvas, 'Крупнее → делим (÷) | Мельче → умножаем (×)', Offset(w * 0.50, h * 0.90), t, color: t.accent, fontSize: 10);
}

void _drawRasterVsVector(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  drawPillLabel(canvas, 'Растр (пиксели)', Offset(w * 0.25, h * 0.14), t, color: t.primary, fontSize: 10.5);
  final gridX = w * 0.13, gridY = h * 0.28;
  const cell = 16.0;
  for (int r = 0; r < 4; r++) {
    for (int c = 0; c < 5; c++) {
      final rect = Rect.fromLTWH(gridX + c * cell, gridY + r * cell, cell, cell);
      final filled = (r == 1 && (c >= 1 && c <= 3)) || (r == 2 && c == 2);
      canvas.drawRect(rect, filled ? t.auxFill : t.fill);
      canvas.drawRect(rect, t.mutedStroke);
    }
  }
  drawPlainText(canvas, 'I = M × N × i', Offset(w * 0.25, h * 0.84), t, color: t.primary, fontSize: 10.5);

  drawPillLabel(canvas, 'Вектор (формулы)', Offset(w * 0.74, h * 0.14), t, color: t.secondary, fontSize: 10.5);
  final p0 = Offset(w * 0.60, h * 0.68);
  final p1 = Offset(w * 0.70, h * 0.28);
  final p2 = Offset(w * 0.88, h * 0.64);
  final curve = Path()..moveTo(p0.dx, p0.dy)..quadraticBezierTo(p1.dx, p1.dy, p2.dx, p2.dy);
  canvas.drawPath(curve, t.secondaryStroke..strokeWidth = 2.6);
  canvas.drawLine(p0, p1, t.mutedStroke);
  canvas.drawLine(p1, p2, t.mutedStroke);
  for (final p in [p0, p1, p2]) {
    drawPointDot(canvas, p, t.accent, t, r: 4.5);
  }
  drawPlainText(canvas, 'Масштаб без потерь', Offset(w * 0.74, h * 0.84), t, color: t.secondary, fontSize: 10.5);
}

void _drawSoundSampling(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final baseY = h * 0.56;
  drawArrow(canvas, Offset(w * 0.08, baseY), Offset(w * 0.64, baseY), t.mutedStroke, headLength: 6);
  drawArrow(canvas, Offset(w * 0.12, h * 0.82), Offset(w * 0.12, h * 0.18), t.mutedStroke, headLength: 6);
  final wave = Path();
  for (int i = 0; i <= 40; i++) {
    final x = w * 0.14 + i * (w * 0.46 / 40);
    final y = baseY - math.sin(i * 0.28) * 38;
    if (i == 0) {
      wave.moveTo(x, y);
    } else {
      wave.lineTo(x, y);
    }
  }
  canvas.drawPath(wave, t.stroke);
  for (int k = 0; k < 8; k++) {
    final x = w * 0.16 + k * (w * 0.056);
    final y = baseY - math.sin((k * 5) * 0.28) * 38;
    canvas.drawLine(Offset(x, baseY), Offset(x, y), t.auxStroke);
    drawPointDot(canvas, Offset(x, y), t.accent, t, r: 3.5);
  }
  drawPillLabel(canvas, 'I = f · i · t · k\nf — частота (Гц)\ni — глубина (бит)', Offset(w * 0.80, h * 0.48), t, color: t.primary, fontSize: 10.5);
}

void _drawLogicGates(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final gates = [
    ('НЕ (¬A)', '1', Offset(w * 0.20, h * 0.45), t.accent, true),
    ('И (A & B)', '&', Offset(w * 0.50, h * 0.45), t.primary, false),
    ('ИЛИ (A ∨ B)', '1', Offset(w * 0.80, h * 0.45), t.secondary, false),
  ];
  for (final g in gates) {
    final rect = RRect.fromRectAndRadius(Rect.fromCenter(center: g.$3, width: 46, height: 54), const Radius.circular(6));
    canvas.drawRRect(rect, t.fill);
    canvas.drawRRect(rect, t.stroke..color = g.$4);
    drawPlainText(canvas, g.$2, g.$3, t, color: g.$4, fontSize: 14);
    if (g.$5) {
      canvas.drawLine(Offset(rect.left - 18, g.$3.dy), Offset(rect.left, g.$3.dy), t.mutedStroke);
      canvas.drawCircle(Offset(rect.right + 4, g.$3.dy), 4, t.auxStroke);
      canvas.drawLine(Offset(rect.right + 8, g.$3.dy), Offset(rect.right + 22, g.$3.dy), t.mutedStroke);
    } else {
      canvas.drawLine(Offset(rect.left - 18, g.$3.dy - 12), Offset(rect.left, g.$3.dy - 12), t.mutedStroke);
      canvas.drawLine(Offset(rect.left - 18, g.$3.dy + 12), Offset(rect.left, g.$3.dy + 12), t.mutedStroke);
      canvas.drawLine(Offset(rect.right, g.$3.dy), Offset(rect.right + 18, g.$3.dy), t.mutedStroke);
    }
    drawPillLabel(canvas, g.$1, Offset(g.$3.dx, h * 0.82), t, color: g.$4, fontSize: 10.5);
  }
}

void _drawTruthTableSchema(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final box = RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(w * 0.34, h * 0.50), width: 170, height: 118), const Radius.circular(10));
  canvas.drawRRect(box, t.fill);
  canvas.drawRRect(box, t.stroke);
  final rows = ['A  B | A&B | A∨B', '0  0 |  0  |  0', '0  1 |  0  |  1', '1  0 |  0  |  1', '1  1 |  1  |  1'];
  for (int i = 0; i < rows.length; i++) {
    drawPlainText(canvas, rows[i], Offset(w * 0.34, h * 0.22 + i * 21), t, color: i == 0 ? t.accent : t.text, fontSize: 10.5);
  }
  drawPillLabel(canvas, 'Строк: 2ⁿ\n(n = 2 → 4 строки)\n¬ > & > ∨ > → > ≡', Offset(w * 0.77, h * 0.50), t, color: t.primary, fontSize: 10.5);
}

void _drawGraphShortestPath(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final a = Offset(w * 0.14, h * 0.50);
  final b = Offset(w * 0.38, h * 0.22);
  final c = Offset(w * 0.38, h * 0.78);
  final d = Offset(w * 0.64, h * 0.44);
  final e = Offset(w * 0.86, h * 0.50);
  // Edges (highlighted shortest path A->B->D->E: 2 + 3 + 2 = 7)
  canvas.drawLine(a, c, t.mutedStroke);
  canvas.drawLine(c, d, t.mutedStroke);
  canvas.drawLine(b, c, t.mutedStroke);
  canvas.drawLine(a, b, t.auxStroke..strokeWidth = 3.0);
  canvas.drawLine(b, d, t.auxStroke..strokeWidth = 3.0);
  canvas.drawLine(d, e, t.auxStroke..strokeWidth = 3.0);
  drawPlainText(canvas, '2', Offset(w * 0.23, h * 0.31), t, color: t.accent, fontSize: 11);
  drawPlainText(canvas, '3', Offset(w * 0.53, h * 0.28), t, color: t.accent, fontSize: 11);
  drawPlainText(canvas, '2', Offset(w * 0.75, h * 0.41), t, color: t.accent, fontSize: 11);
  drawPlainText(canvas, '5', Offset(w * 0.23, h * 0.69), t, fontSize: 10.5);
  drawPlainText(canvas, '4', Offset(w * 0.53, h * 0.66), t, fontSize: 10.5);
  for (final n in [(a, 'A'), (b, 'B'), (c, 'C'), (d, 'D'), (e, 'E')]) {
    canvas.drawCircle(n.$1, 13, t.fill);
    canvas.drawCircle(n.$1, 13, t.stroke);
    drawPlainText(canvas, n.$2, n.$1, t, color: t.primary, fontSize: 11.5);
  }
  drawPillLabel(canvas, 'Кратчайший путь A→B→D→E = 7', Offset(w * 0.50, h * 0.90), t, color: t.accent, fontSize: 10.5);
}

void _drawEulerSets(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final c1 = Offset(w * 0.30, h * 0.46);
  final c2 = Offset(w * 0.46, h * 0.46);
  canvas.drawCircle(c1, 46, t.fill);
  canvas.drawCircle(c1, 46, t.stroke);
  canvas.drawCircle(c2, 46, t.auxFill);
  canvas.drawCircle(c2, 46, t.auxStroke);
  drawPlainText(canvas, 'A', Offset(c1.dx - 22, c1.dy), t, color: t.primary, fontSize: 13);
  drawPlainText(canvas, 'B', Offset(c2.dx + 22, c2.dy), t, color: t.accent, fontSize: 13);
  drawPlainText(canvas, 'A&B', Offset((c1.dx + c2.dx) / 2, c1.dy), t, color: t.secondary, fontSize: 10.5);
  drawPillLabel(canvas, 'N(A | B) =\nN(A) + N(B) − N(A & B)', Offset(w * 0.77, h * 0.46), t, color: t.primary, fontSize: 10.5);
}

void _drawExcelRefs(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final items = [
    ('A1', 'Относительная:\nменяются оба', Offset(w * 0.26, h * 0.32), t.primary),
    (r'$A$1', 'Абсолютная:\nничего не меняется', Offset(w * 0.74, h * 0.32), t.accent),
    (r'$A1', 'Смешанная:\nстолбец A закреплён', Offset(w * 0.26, h * 0.72), t.secondary),
    (r'A$1', 'Смешанная:\nстрока 1 закреплена', Offset(w * 0.74, h * 0.72), t.secondary),
  ];
  for (final it in items) {
    drawPillLabel(canvas, '${it.$1}\n${it.$2}', it.$3, t, color: it.$4, fontSize: 10);
  }
}

void _drawFanoTree(Canvas canvas, Size size, TaskPaintTheme t) {
  final w = size.width, h = size.height;
  final root = Offset(w * 0.38, h * 0.16);
  final l1 = Offset(w * 0.20, h * 0.48);
  final r1 = Offset(w * 0.56, h * 0.48);
  final r2l = Offset(w * 0.44, h * 0.80);
  final r2r = Offset(w * 0.68, h * 0.80);
  for (final e in [(root, l1, '0'), (root, r1, '1'), (r1, r2l, '0'), (r1, r2r, '1')]) {
    canvas.drawLine(e.$1, e.$2, t.stroke);
    drawPlainText(canvas, e.$3, Offset((e.$1.dx + e.$2.dx) / 2 - 8, (e.$1.dy + e.$2.dy) / 2 - 6), t, color: t.accent, fontSize: 10.5);
  }
  drawPointDot(canvas, root, t.primary, t, r: 5);
  drawPointDot(canvas, r1, t.primary, t, r: 5);
  drawPillLabel(canvas, 'А (0)', l1, t, color: t.secondary, fontSize: 11);
  drawPillLabel(canvas, 'Б (10)', r2l, t, color: t.secondary, fontSize: 11);
  drawPillLabel(canvas, 'В (11)', r2r, t, color: t.secondary, fontSize: 11);
  drawPillLabel(canvas, 'Условие Фано:\nни один код не является\nначалом другого', Offset(w * 0.84, h * 0.44), t, color: t.primary, fontSize: 9.5);
}
