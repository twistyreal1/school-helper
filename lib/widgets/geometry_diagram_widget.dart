import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Виджет для векторной отрисовки геометрических фигур
class GeometryDiagramWidget extends StatelessWidget {
  final String figureType;
  final String? caption;

  const GeometryDiagramWidget({
    super.key,
    required this.figureType,
    this.caption,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final primary = theme.colorScheme.primary;
    final onSurface = theme.colorScheme.onSurface;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF131B2E) : const Color(0xFFF3F7FC),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: primary.withValues(alpha: 0.35),
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: primary.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(Icons.architecture_rounded, color: primary, size: 18),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  _getFigureTitle(figureType),
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w800,
                    color: primary,
                    letterSpacing: 0.2,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 190,
            child: CustomPaint(
              painter: _GeometryPainter(
                figureType: figureType,
                primaryColor: primary,
                textColor: onSurface,
                accentColor: Colors.deepOrange,
                isDark: isDark,
              ),
              child: const SizedBox.expand(),
            ),
          ),
          if (caption != null && caption!.isNotEmpty) ...[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: primary.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                caption!,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: onSurface.withValues(alpha: 0.9),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  static String _getFigureTitle(String type) {
    switch (type) {
      case 'parallelogram':
        return 'Параллелограмм: стороны, углы и диагонали';
      case 'trapezoid':
        return 'Трапеция: основания a, b, высота h и средняя линия';
      case 'rectangle':
        return 'Прямоугольник: прямые углы и равные диагонали';
      case 'rhombus':
        return 'Ромб: равные стороны и перпендикулярные диагонали';
      case 'square':
        return 'Квадрат: все стороны равны, углы 90°';
      case 'right_triangle':
        return 'Прямоугольный треугольник и теорема Пифагора';
      case 'similar_triangles':
        return 'Подобные треугольники: соответственные углы и стороны';
      case 'triangle_midline':
        return 'Средняя линия треугольника: MN = ½ AC, MN ∥ AC';
      case 'trig_triangle':
        return 'Тригонометрические функции острого угла (sin, cos, tg)';
      case 'circle_tangent':
        return 'Касательная к окружности: радиус перпендикулярен касательной';
      case 'circle_angles':
        return 'Вписанный и центральный углы окружности';
      case 'inscribed_quad':
        return 'Вписанный четырехугольник (сумма противоположных углов 180°)';
      case 'circumscribed_quad':
        return 'Описанный четырехугольник (суммы противоположных сторон равны)';
      case 'adjacent_vertical_angles':
        return 'Смежные и вертикальные углы: α + β = 180°, вертикальные равны';
      case 'isosceles_triangle':
        return 'Равнобедренный треугольник: боковые стороны и углы при основании равны';
      case 'parallel_lines_angles':
        return 'Параллельные прямые и секущая: накрест лежащие, соответственные, односторонние углы';
      case 'triangle_congruence':
        return 'Признаки равенства треугольников: СУС, УСУ, ССС';
      case 'vector_addition':
        return 'Сложение векторов: правило треугольника и параллелограмма';
      case 'unit_semicircle':
        return 'Единичная полуокружность: sin α = y, cos α = x';
      case 'circle_equation':
        return 'Уравнение окружности: (x−x₀)² + (y−y₀)² = R²';
      case 'circle_sector':
        return 'Длина дуги и площадь сектора круга';
      case 'regular_polygon':
        return 'Правильный многоугольник: вписанная r и описанная R окружности';
      default:
        return 'Геометрический чертёж';
    }
  }
}

class _GeometryPainter extends CustomPainter {
  final String figureType;
  final Color primaryColor;
  final Color textColor;
  final Color accentColor;
  final bool isDark;

  _GeometryPainter({
    required this.figureType,
    required this.primaryColor,
    required this.textColor,
    required this.accentColor,
    required this.isDark,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final strokePaint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final fillPaint = Paint()
      ..color = primaryColor.withValues(alpha: isDark ? 0.15 : 0.1)
      ..style = PaintingStyle.fill;

    final auxPaint = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round;

    switch (figureType) {
      case 'parallelogram':
        _drawParallelogram(canvas, size, strokePaint, fillPaint, auxPaint);
        break;
      case 'trapezoid':
        _drawTrapezoid(canvas, size, strokePaint, fillPaint, auxPaint);
        break;
      case 'rectangle':
        _drawRectangle(canvas, size, strokePaint, fillPaint, auxPaint);
        break;
      case 'rhombus':
        _drawRhombus(canvas, size, strokePaint, fillPaint, auxPaint);
        break;
      case 'square':
        _drawSquare(canvas, size, strokePaint, fillPaint, auxPaint);
        break;
      case 'right_triangle':
        _drawRightTriangle(canvas, size, strokePaint, fillPaint, auxPaint);
        break;
      case 'similar_triangles':
        _drawSimilarTriangles(canvas, size, strokePaint, fillPaint, auxPaint);
        break;
      case 'triangle_midline':
        _drawTriangleMidline(canvas, size, strokePaint, fillPaint, auxPaint);
        break;
      case 'trig_triangle':
        _drawTrigTriangle(canvas, size, strokePaint, fillPaint, auxPaint);
        break;
      case 'circle_tangent':
        _drawCircleTangent(canvas, size, strokePaint, fillPaint, auxPaint);
        break;
      case 'circle_angles':
        _drawCircleAngles(canvas, size, strokePaint, fillPaint, auxPaint);
        break;
      case 'inscribed_quad':
        _drawInscribedQuad(canvas, size, strokePaint, fillPaint, auxPaint);
        break;
      case 'circumscribed_quad':
        _drawCircumscribedQuad(canvas, size, strokePaint, fillPaint, auxPaint);
        break;
      case 'adjacent_vertical_angles':
        _drawAdjacentVerticalAngles(canvas, size, strokePaint, fillPaint, auxPaint);
        break;
      case 'isosceles_triangle':
        _drawIsoscelesTriangle(canvas, size, strokePaint, fillPaint, auxPaint);
        break;
      case 'parallel_lines_angles':
        _drawParallelLinesAngles(canvas, size, strokePaint, fillPaint, auxPaint);
        break;
      case 'triangle_congruence':
        _drawTriangleCongruence(canvas, size, strokePaint, fillPaint, auxPaint);
        break;
      case 'vector_addition':
        _drawVectorAddition(canvas, size, strokePaint, fillPaint, auxPaint);
        break;
      case 'unit_semicircle':
        _drawUnitSemicircle(canvas, size, strokePaint, fillPaint, auxPaint);
        break;
      case 'circle_equation':
        _drawCircleEquation(canvas, size, strokePaint, fillPaint, auxPaint);
        break;
      case 'circle_sector':
        _drawCircleSector(canvas, size, strokePaint, fillPaint, auxPaint);
        break;
      case 'regular_polygon':
        _drawRegularPolygon(canvas, size, strokePaint, fillPaint, auxPaint);
        break;
      default:
        _drawParallelogram(canvas, size, strokePaint, fillPaint, auxPaint);
    }
  }

  void _drawParallelogram(Canvas canvas, Size size, Paint stroke, Paint fill, Paint aux) {
    final w = size.width;
    final h = size.height;

    final pA = Offset(w * 0.18, h * 0.82);
    final pB = Offset(w * 0.38, h * 0.22);
    final pC = Offset(w * 0.86, h * 0.22);
    final pD = Offset(w * 0.66, h * 0.82);

    final path = Path()
      ..moveTo(pA.dx, pA.dy)
      ..lineTo(pB.dx, pB.dy)
      ..lineTo(pC.dx, pC.dy)
      ..lineTo(pD.dx, pD.dy)
      ..close();

    canvas.drawPath(path, fill);
    canvas.drawPath(path, stroke);

    // Диагонали
    final dashPaint = Paint()
      ..color = primaryColor.withValues(alpha: 0.5)
      ..strokeWidth = 1.4
      ..style = PaintingStyle.stroke;
    canvas.drawLine(pA, pC, dashPaint);
    canvas.drawLine(pB, pD, dashPaint);

    // Высота
    final pH = Offset(pB.dx, pA.dy);
    canvas.drawLine(pB, pH, aux);
    _drawRightAngle(canvas, pH, true, aux);

    // Подписи
    _drawLabel(canvas, 'A', Offset(pA.dx - 16, pA.dy - 6));
    _drawLabel(canvas, 'B', Offset(pB.dx - 14, pB.dy - 18));
    _drawLabel(canvas, 'C', Offset(pC.dx + 6, pC.dy - 18));
    _drawLabel(canvas, 'D', Offset(pD.dx + 6, pD.dy - 6));
    _drawLabel(canvas, 'h', Offset(pB.dx + 4, (pB.dy + pH.dy) / 2 - 8), color: accentColor);
    _drawLabel(canvas, 'a', Offset((pA.dx + pD.dx) / 2, pA.dy + 4));
    _drawLabel(canvas, 'b', Offset((pA.dx + pB.dx) / 2 - 16, (pA.dy + pB.dy) / 2 - 8));
  }

  void _drawTrapezoid(Canvas canvas, Size size, Paint stroke, Paint fill, Paint aux) {
    final w = size.width;
    final h = size.height;

    final pA = Offset(w * 0.12, h * 0.82);
    final pB = Offset(w * 0.32, h * 0.24);
    final pC = Offset(w * 0.72, h * 0.24);
    final pD = Offset(w * 0.88, h * 0.82);

    final path = Path()
      ..moveTo(pA.dx, pA.dy)
      ..lineTo(pB.dx, pB.dy)
      ..lineTo(pC.dx, pC.dy)
      ..lineTo(pD.dx, pD.dy)
      ..close();

    canvas.drawPath(path, fill);
    canvas.drawPath(path, stroke);

    // Высота
    final pH = Offset(pB.dx, pA.dy);
    canvas.drawLine(pB, pH, aux);
    _drawRightAngle(canvas, pH, true, aux);

    // Средняя линия MN
    final pM = Offset((pA.dx + pB.dx) / 2, (pA.dy + pB.dy) / 2);
    final pN = Offset((pC.dx + pD.dx) / 2, (pC.dy + pD.dy) / 2);
    final midPaint = Paint()
      ..color = Colors.teal
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;
    canvas.drawLine(pM, pN, midPaint);

    // Подписи
    _drawLabel(canvas, 'A', Offset(pA.dx - 16, pA.dy - 6));
    _drawLabel(canvas, 'B', Offset(pB.dx - 14, pB.dy - 18));
    _drawLabel(canvas, 'C', Offset(pC.dx + 6, pC.dy - 18));
    _drawLabel(canvas, 'D', Offset(pD.dx + 6, pD.dy - 6));
    _drawLabel(canvas, 'b (верхнее)', Offset((pB.dx + pC.dx) / 2 - 32, pB.dy - 18));
    _drawLabel(canvas, 'a (нижнее)', Offset((pA.dx + pD.dx) / 2 - 30, pA.dy + 4));
    _drawLabel(canvas, 'h', Offset(pB.dx + 4, (pB.dy + pH.dy) / 2 - 8), color: accentColor);
    _drawLabel(canvas, 'm = (a+b)/2', Offset((pM.dx + pN.dx) / 2 - 30, pM.dy - 16), color: Colors.teal);
  }

  void _drawRectangle(Canvas canvas, Size size, Paint stroke, Paint fill, Paint aux) {
    final w = size.width;
    final h = size.height;

    final pA = Offset(w * 0.18, h * 0.8);
    final pB = Offset(w * 0.18, h * 0.22);
    final pC = Offset(w * 0.82, h * 0.22);
    final pD = Offset(w * 0.82, h * 0.8);

    final rect = Rect.fromPoints(pB, pD);
    canvas.drawRect(rect, fill);
    canvas.drawRect(rect, stroke);

    // Диагонали
    final diagPaint = Paint()
      ..color = primaryColor.withValues(alpha: 0.5)
      ..strokeWidth = 1.4;
    canvas.drawLine(pA, pC, diagPaint);
    canvas.drawLine(pB, pD, diagPaint);

    // Прямой угол в А
    _drawRightAngle(canvas, pA, false, aux, flipY: true);

    _drawLabel(canvas, 'A', Offset(pA.dx - 16, pA.dy - 6));
    _drawLabel(canvas, 'B', Offset(pB.dx - 16, pB.dy - 16));
    _drawLabel(canvas, 'C', Offset(pC.dx + 6, pC.dy - 16));
    _drawLabel(canvas, 'D', Offset(pD.dx + 6, pD.dy - 6));
    _drawLabel(canvas, 'a', Offset((pA.dx + pD.dx) / 2, pA.dy + 4));
    _drawLabel(canvas, 'b', Offset(pA.dx - 16, (pA.dy + pB.dy) / 2 - 8));
    _drawLabel(canvas, 'd₁ = d₂', Offset((pA.dx + pC.dx) / 2 - 20, (pA.dy + pC.dy) / 2 - 16), color: accentColor);
  }

  void _drawRhombus(Canvas canvas, Size size, Paint stroke, Paint fill, Paint aux) {
    final w = size.width;
    final h = size.height;

    final pTop = Offset(w * 0.5, h * 0.15);
    final pRight = Offset(w * 0.86, h * 0.52);
    final pBottom = Offset(w * 0.5, h * 0.88);
    final pLeft = Offset(w * 0.14, h * 0.52);

    final path = Path()
      ..moveTo(pTop.dx, pTop.dy)
      ..lineTo(pRight.dx, pRight.dy)
      ..lineTo(pBottom.dx, pBottom.dy)
      ..lineTo(pLeft.dx, pLeft.dy)
      ..close();

    canvas.drawPath(path, fill);
    canvas.drawPath(path, stroke);

    // Диагонали (взаимно перпендикулярны)
    canvas.drawLine(pTop, pBottom, aux);
    canvas.drawLine(pLeft, pRight, aux);

    final pO = Offset(w * 0.5, h * 0.52);
    _drawRightAngle(canvas, pO, false, stroke);

    _drawLabel(canvas, 'B', Offset(pTop.dx - 6, pTop.dy - 18));
    _drawLabel(canvas, 'C', Offset(pRight.dx + 6, pRight.dy - 8));
    _drawLabel(canvas, 'D', Offset(pBottom.dx - 6, pBottom.dy + 4));
    _drawLabel(canvas, 'A', Offset(pLeft.dx - 16, pLeft.dy - 8));
    _drawLabel(canvas, 'd₁ ⊥ d₂', Offset(pO.dx + 6, pO.dy + 6), color: accentColor);
  }

  void _drawSquare(Canvas canvas, Size size, Paint stroke, Paint fill, Paint aux) {
    final w = size.width;
    final h = size.height;

    final side = math.min(w * 0.55, h * 0.7);
    final left = (w - side) / 2;
    final top = (h - side) / 2;

    final rect = Rect.fromLTWH(left, top, side, side);
    canvas.drawRect(rect, fill);
    canvas.drawRect(rect, stroke);

    // Диагонали
    canvas.drawLine(rect.topLeft, rect.bottomRight, aux);
    canvas.drawLine(rect.bottomLeft, rect.topRight, aux);

    _drawLabel(canvas, 'a', Offset(rect.center.dx - 6, rect.bottom + 8));
    _drawLabel(canvas, 'a', Offset(rect.left - 24, rect.center.dy - 8));
    _drawLabel(canvas, 'S = a²', Offset(rect.center.dx - 24, rect.center.dy - 8), color: accentColor);
  }

  void _drawRightTriangle(Canvas canvas, Size size, Paint stroke, Paint fill, Paint aux) {
    final w = size.width;
    final h = size.height;

    final pC = Offset(w * 0.22, h * 0.82); // Прямой угол
    final pA = Offset(w * 0.84, h * 0.82);
    final pB = Offset(w * 0.22, h * 0.2);

    final path = Path()
      ..moveTo(pC.dx, pC.dy)
      ..lineTo(pA.dx, pA.dy)
      ..lineTo(pB.dx, pB.dy)
      ..close();

    canvas.drawPath(path, fill);
    canvas.drawPath(path, stroke);

    // Прямой угол в С
    _drawRightAngle(canvas, pC, true, aux);

    // Высота к гипотенузе
    // Проекция точки С на АВ
    final abVec = pA - pB;
    final cbVec = pC - pB;
    final t = (cbVec.dx * abVec.dx + cbVec.dy * abVec.dy) / (abVec.dx * abVec.dx + abVec.dy * abVec.dy);
    final pH = Offset(pB.dx + abVec.dx * t, pB.dy + abVec.dy * t);

    final dashPaint = Paint()
      ..color = Colors.teal
      ..strokeWidth = 1.8;
    canvas.drawLine(pC, pH, dashPaint);

    _drawLabel(canvas, 'C (90°)', Offset(pC.dx - 24, pC.dy + 8));
    _drawLabel(canvas, 'A', Offset(pA.dx + 8, pA.dy - 6));
    _drawLabel(canvas, 'B', Offset(pB.dx - 16, pB.dy - 20));
    _drawLabel(canvas, 'a (катет)', Offset(pC.dx - 68, (pC.dy + pB.dy) / 2 - 8));
    _drawLabel(canvas, 'b (катет)', Offset((pC.dx + pA.dx) / 2 - 24, pC.dy + 8));
    _drawLabel(canvas, 'c (гипотенуза)', Offset((pA.dx + pB.dx) / 2 + 10, (pA.dy + pB.dy) / 2 - 12), color: accentColor);
    _drawLabel(canvas, 'h_c', Offset((pC.dx + pH.dx) / 2 + 8, (pC.dy + pH.dy) / 2 - 8), color: Colors.teal);
  }

  void _drawSimilarTriangles(Canvas canvas, Size size, Paint stroke, Paint fill, Paint aux) {
    final w = size.width;
    final h = size.height;

    // Первый треугольник ABC (меньший)
    final pA1 = Offset(w * 0.08, h * 0.82);
    final pB1 = Offset(w * 0.22, h * 0.35);
    final pC1 = Offset(w * 0.38, h * 0.82);

    final path1 = Path()
      ..moveTo(pA1.dx, pA1.dy)
      ..lineTo(pB1.dx, pB1.dy)
      ..lineTo(pC1.dx, pC1.dy)
      ..close();
    canvas.drawPath(path1, fill);
    canvas.drawPath(path1, stroke);

    // Второй треугольник A'B'C' (больший, подобный с коэффициентом k)
    final pA2 = Offset(w * 0.48, h * 0.82);
    final pB2 = Offset(w * 0.7, h * 0.16);
    final pC2 = Offset(w * 0.94, h * 0.82);

    final path2 = Path()
      ..moveTo(pA2.dx, pA2.dy)
      ..lineTo(pB2.dx, pB2.dy)
      ..lineTo(pC2.dx, pC2.dy)
      ..close();
    canvas.drawPath(path2, fill);
    canvas.drawPath(path2, stroke);

    _drawLabel(canvas, 'A', Offset(pA1.dx - 14, pA1.dy - 6));
    _drawLabel(canvas, 'B', Offset(pB1.dx - 6, pB1.dy - 18));
    _drawLabel(canvas, 'C', Offset(pC1.dx + 4, pC1.dy - 6));

    _drawLabel(canvas, 'A₁', Offset(pA2.dx - 16, pA2.dy - 6));
    _drawLabel(canvas, 'B₁', Offset(pB2.dx - 6, pB2.dy - 18));
    _drawLabel(canvas, 'C₁', Offset(pC2.dx + 4, pC2.dy - 6));

    _drawLabel(canvas, '△ABC ~ △A₁B₁C₁', Offset(w * 0.35, h * 0.06), color: accentColor);
    _drawLabel(canvas, 'k = A₁B₁/AB', Offset(w * 0.38, h * 0.9), color: primaryColor);
  }

  void _drawTriangleMidline(Canvas canvas, Size size, Paint stroke, Paint fill, Paint aux) {
    final w = size.width;
    final h = size.height;

    final pA = Offset(w * 0.14, h * 0.82);
    final pB = Offset(w * 0.46, h * 0.18);
    final pC = Offset(w * 0.86, h * 0.82);

    final path = Path()
      ..moveTo(pA.dx, pA.dy)
      ..lineTo(pB.dx, pB.dy)
      ..lineTo(pC.dx, pC.dy)
      ..close();
    canvas.drawPath(path, fill);
    canvas.drawPath(path, stroke);

    // Средняя линия MN
    final pM = Offset((pA.dx + pB.dx) / 2, (pA.dy + pB.dy) / 2);
    final pN = Offset((pB.dx + pC.dx) / 2, (pB.dy + pC.dy) / 2);

    canvas.drawLine(pM, pN, aux);

    _drawLabel(canvas, 'A', Offset(pA.dx - 16, pA.dy - 6));
    _drawLabel(canvas, 'B', Offset(pB.dx - 6, pB.dy - 18));
    _drawLabel(canvas, 'C', Offset(pC.dx + 6, pC.dy - 6));
    _drawLabel(canvas, 'M', Offset(pM.dx - 18, pM.dy - 8), color: accentColor);
    _drawLabel(canvas, 'N', Offset(pN.dx + 6, pN.dy - 8), color: accentColor);
    _drawLabel(canvas, 'MN = ½ AC', Offset((pM.dx + pN.dx) / 2 - 28, pM.dy - 16), color: accentColor);
  }

  void _drawTrigTriangle(Canvas canvas, Size size, Paint stroke, Paint fill, Paint aux) {
    final w = size.width;
    final h = size.height;

    final pC = Offset(w * 0.2, h * 0.82);
    final pA = Offset(w * 0.82, h * 0.82);
    final pB = Offset(w * 0.2, h * 0.22);

    final path = Path()
      ..moveTo(pC.dx, pC.dy)
      ..lineTo(pA.dx, pA.dy)
      ..lineTo(pB.dx, pB.dy)
      ..close();
    canvas.drawPath(path, fill);
    canvas.drawPath(path, stroke);

    _drawRightAngle(canvas, pC, true, aux);

    // Дуга угла альфа при вершине А
    final arcPaint = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;
    canvas.drawArc(
      Rect.fromCircle(center: pA, radius: 32),
      math.pi,
      math.atan2(pB.dy - pA.dy, pB.dx - pA.dx) - math.pi,
      false,
      arcPaint,
    );

    _drawLabel(canvas, 'α', Offset(pA.dx - 44, pA.dy - 16), color: accentColor);
    _drawLabel(canvas, 'противолежащий катет (a)', Offset(pC.dx - 90, (pC.dy + pB.dy) / 2 - 8));
    _drawLabel(canvas, 'прилежащий катет (b)', Offset((pC.dx + pA.dx) / 2 - 40, pC.dy + 4));
    _drawLabel(canvas, 'гипотенуза (c)', Offset((pA.dx + pB.dx) / 2 + 10, (pA.dy + pB.dy) / 2 - 12), color: primaryColor);
  }

  void _drawCircleTangent(Canvas canvas, Size size, Paint stroke, Paint fill, Paint aux) {
    final w = size.width;
    final h = size.height;

    final center = Offset(w * 0.44, h * 0.46);
    final radius = h * 0.36;

    // Окружность
    canvas.drawCircle(center, radius, fill);
    canvas.drawCircle(center, radius, stroke);

    // Центр О
    canvas.drawCircle(center, 3.5, Paint()..color = primaryColor);
    _drawLabel(canvas, 'O', Offset(center.dx - 16, center.dy - 14));

    // Точка касания А (снизу)
    final pA = Offset(center.dx, center.dy + radius);
    canvas.drawCircle(pA, 3.5, Paint()..color = accentColor);

    // Радиус OA
    canvas.drawLine(center, pA, aux);

    // Касательная прямая l
    final pLeft = Offset(w * 0.1, pA.dy);
    final pRight = Offset(w * 0.9, pA.dy);
    final linePaint = Paint()
      ..color = Colors.teal
      ..strokeWidth = 2.2;
    canvas.drawLine(pLeft, pRight, linePaint);

    // Прямой угол между радиусом и касательной
    _drawRightAngle(canvas, pA, true, aux, flipY: true);

    _drawLabel(canvas, 'A', Offset(pA.dx + 6, pA.dy + 4), color: accentColor);
    _drawLabel(canvas, 'R', Offset(center.dx + 4, center.dy + radius / 2 - 8), color: accentColor);
    _drawLabel(canvas, 'касательная прямая l', Offset(w * 0.58, pA.dy + 6), color: Colors.teal);
    _drawLabel(canvas, 'R ⊥ l', Offset(w * 0.65, center.dy - 10), color: accentColor);
  }

  void _drawCircleAngles(Canvas canvas, Size size, Paint stroke, Paint fill, Paint aux) {
    final w = size.width;
    final h = size.height;

    final center = Offset(w * 0.5, h * 0.5);
    final radius = h * 0.38;

    canvas.drawCircle(center, radius, fill);
    canvas.drawCircle(center, radius, stroke);

    final pO = center;
    canvas.drawCircle(pO, 3.5, Paint()..color = primaryColor);

    // Точки дуги A и C
    final pA = Offset(pO.dx - radius * 0.8, pO.dy + radius * 0.6);
    final pC = Offset(pO.dx + radius * 0.8, pO.dy + radius * 0.6);

    // Точка В на окружности сверху (вписанный угол)
    final pB = Offset(pO.dx - radius * 0.3, pO.dy - radius * 0.95);

    // Центральный угол AOC
    canvas.drawLine(pO, pA, aux);
    canvas.drawLine(pO, pC, aux);

    // Вписанный угол ABC
    final inscribedPaint = Paint()
      ..color = Colors.teal
      ..strokeWidth = 2.0;
    canvas.drawLine(pB, pA, inscribedPaint);
    canvas.drawLine(pB, pC, inscribedPaint);

    _drawLabel(canvas, 'O', Offset(pO.dx - 8, pO.dy - 20));
    _drawLabel(canvas, 'A', Offset(pA.dx - 22, pA.dy + 4));
    _drawLabel(canvas, 'C', Offset(pC.dx + 8, pC.dy + 4));
    _drawLabel(canvas, 'B', Offset(pB.dx - 6, pB.dy - 20), color: Colors.teal);

    _drawLabel(canvas, '2α (центр.)', Offset(pO.dx - 36, pO.dy + radius * 0.24), color: accentColor);
    _drawLabel(canvas, 'α (впис.)', Offset(pB.dx - 26, pB.dy + 22), color: Colors.teal);
  }

  void _drawInscribedQuad(Canvas canvas, Size size, Paint stroke, Paint fill, Paint aux) {
    final w = size.width;
    final h = size.height;

    final center = Offset(w * 0.5, h * 0.5);
    final radius = h * 0.38;

    canvas.drawCircle(center, radius, fill);
    canvas.drawCircle(center, radius, Paint()..color = primaryColor.withValues(alpha: 0.4)..style = PaintingStyle.stroke..strokeWidth = 1.5);

    final pA = Offset(center.dx - radius * 0.9, center.dy + radius * 0.4);
    final pB = Offset(center.dx - radius * 0.5, center.dy - radius * 0.86);
    final pC = Offset(center.dx + radius * 0.8, center.dy - radius * 0.6);
    final pD = Offset(center.dx + radius * 0.7, center.dy + radius * 0.7);

    final path = Path()
      ..moveTo(pA.dx, pA.dy)
      ..lineTo(pB.dx, pB.dy)
      ..lineTo(pC.dx, pC.dy)
      ..lineTo(pD.dx, pD.dy)
      ..close();

    canvas.drawPath(path, stroke);

    _drawLabel(canvas, 'A', Offset(pA.dx - 16, pA.dy));
    _drawLabel(canvas, 'B', Offset(pB.dx - 6, pB.dy - 18));
    _drawLabel(canvas, 'C', Offset(pC.dx + 6, pC.dy - 12));
    _drawLabel(canvas, 'D', Offset(pD.dx + 6, pD.dy + 4));

    _drawLabel(canvas, '∠A + ∠C = 180°', Offset(center.dx - 42, center.dy - 14), color: accentColor);
    _drawLabel(canvas, '∠B + ∠D = 180°', Offset(center.dx - 42, center.dy + 6), color: primaryColor);
  }

  void _drawCircumscribedQuad(Canvas canvas, Size size, Paint stroke, Paint fill, Paint aux) {
    final w = size.width;
    final h = size.height;

    final center = Offset(w * 0.5, h * 0.5);
    final radius = h * 0.32;

    // Вписанная окружность
    canvas.drawCircle(center, radius, fill);
    canvas.drawCircle(center, radius, Paint()..color = Colors.teal..style = PaintingStyle.stroke..strokeWidth = 1.8);

    // Четырехугольник вокруг
    final pA = Offset(w * 0.16, h * 0.84);
    final pB = Offset(w * 0.26, h * 0.18);
    final pC = Offset(w * 0.78, h * 0.18);
    final pD = Offset(w * 0.84, h * 0.84);

    final path = Path()
      ..moveTo(pA.dx, pA.dy)
      ..lineTo(pB.dx, pB.dy)
      ..lineTo(pC.dx, pC.dy)
      ..lineTo(pD.dx, pD.dy)
      ..close();

    canvas.drawPath(path, stroke);

    _drawLabel(canvas, 'a + c = b + d', Offset(center.dx - 36, center.dy - 8), color: accentColor);
    _drawLabel(canvas, 'a', Offset((pA.dx + pD.dx) / 2, pA.dy + 4));
    _drawLabel(canvas, 'b', Offset(pA.dx - 14, (pA.dy + pB.dy) / 2));
    _drawLabel(canvas, 'c', Offset((pB.dx + pC.dx) / 2, pB.dy - 18));
    _drawLabel(canvas, 'd', Offset(pD.dx + 6, (pC.dy + pD.dy) / 2));
  }

  void _drawAdjacentVerticalAngles(Canvas canvas, Size size, Paint stroke, Paint fill, Paint aux) {
    final w = size.width;
    final h = size.height;
    final o = Offset(w * 0.42, h * 0.52);

    // Горизонтальная прямая и секущая
    final pL = Offset(w * 0.08, o.dy);
    final pR = Offset(w * 0.76, o.dy);
    final dx = w * 0.24;
    final dy = h * 0.36;
    final pBL = Offset(o.dx - dx, o.dy + dy);
    final pTR = Offset(o.dx + dx, o.dy - dy);

    final tealPaint = Paint()
      ..color = Colors.teal
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(pL, pR, stroke);
    canvas.drawLine(pBL, pTR, stroke);

    // Заливка и дуги углов: α (острый справа-сверху и слева-снизу), β (тупой слева-сверху)
    _drawArcBetween(canvas, o, pR, pTR, aux, radius: 28, count: 1);
    _drawArcBetween(canvas, o, pL, pBL, aux, radius: 28, count: 1);
    _drawArcBetween(canvas, o, pTR, pL, tealPaint, radius: 22, count: 2);

    canvas.drawCircle(o, 3.6, Paint()..color = primaryColor);

    _drawLabelCentered(canvas, 'O', Offset(o.dx, o.dy + 16));
    _drawLabelCentered(canvas, 'α', Offset(o.dx + 38, o.dy - 16), color: accentColor);
    _drawLabelCentered(canvas, 'α', Offset(o.dx - 38, o.dy + 16), color: accentColor);
    _drawLabelCentered(canvas, 'β', Offset(o.dx - 24, o.dy - 26), color: Colors.teal);

    _drawLabelCentered(canvas, 'α + β = 180°', Offset(w * 0.84, h * 0.34), color: primaryColor);
    _drawLabelCentered(canvas, 'верт. α = α', Offset(w * 0.84, h * 0.62), color: accentColor);
  }

  void _drawIsoscelesTriangle(Canvas canvas, Size size, Paint stroke, Paint fill, Paint aux) {
    final w = size.width;
    final h = size.height;

    final pA = Offset(w * 0.18, h * 0.80);
    final pB = Offset(w * 0.44, h * 0.16);
    final pC = Offset(w * 0.70, h * 0.80);
    final pH = Offset(pB.dx, pA.dy);

    final path = Path()
      ..moveTo(pA.dx, pA.dy)
      ..lineTo(pB.dx, pB.dy)
      ..lineTo(pC.dx, pC.dy)
      ..close();
    canvas.drawPath(path, fill);
    canvas.drawPath(path, stroke);

    // Высота-медиана-биссектриса BH
    _drawDashed(canvas, pB, pH, aux);
    _drawRightAngle(canvas, pH, true, aux);

    // Засечки на боковых сторонах
    _drawTick(canvas, pA, pB, aux, count: 1);
    _drawTick(canvas, pB, pC, aux, count: 1);

    // Дуги равных углов при основании
    final tealPaint = Paint()
      ..color = Colors.teal
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;
    _drawArcBetween(canvas, pA, pC, pB, tealPaint, radius: 24);
    _drawArcBetween(canvas, pC, pB, pA, tealPaint, radius: 24);

    _drawLabelCentered(canvas, 'A', Offset(pA.dx - 14, pA.dy + 4));
    _drawLabelCentered(canvas, 'B', Offset(pB.dx, pB.dy - 12));
    _drawLabelCentered(canvas, 'C', Offset(pC.dx + 14, pC.dy + 4));
    _drawLabelCentered(canvas, 'H', Offset(pH.dx, pH.dy + 13), color: accentColor);

    _drawLabelCentered(canvas, 'AB = BC', Offset(w * 0.84, h * 0.28), color: accentColor);
    _drawLabelCentered(canvas, '∠A = ∠C', Offset(w * 0.84, h * 0.50), color: Colors.teal);
    _drawLabelCentered(canvas, 'BH: h, m, l', Offset(w * 0.84, h * 0.72), color: primaryColor);
  }

  void _drawParallelLinesAngles(Canvas canvas, Size size, Paint stroke, Paint fill, Paint aux) {
    final w = size.width;
    final h = size.height;

    final y1 = h * 0.32;
    final y2 = h * 0.72;
    final aL = Offset(w * 0.08, y1);
    final aR = Offset(w * 0.64, y1);
    final bL = Offset(w * 0.08, y2);
    final bR = Offset(w * 0.64, y2);

    // Секущая c
    final cBot = Offset(w * 0.22, h * 0.90);
    final cTop = Offset(w * 0.52, h * 0.12);

    canvas.drawLine(aL, aR, stroke);
    canvas.drawLine(bL, bR, stroke);
    final tealPaint = Paint()
      ..color = Colors.teal
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.1;
    canvas.drawLine(cBot, cTop, tealPaint);

    // Точки пересечения
    final t1 = (y1 - cBot.dy) / (cTop.dy - cBot.dy);
    final p1 = Offset(cBot.dx + (cTop.dx - cBot.dx) * t1, y1);
    final t2 = (y2 - cBot.dy) / (cTop.dy - cBot.dy);
    final p2 = Offset(cBot.dx + (cTop.dx - cBot.dx) * t2, y2);

    // Дуги углов: 1 (низ-лево от p1), 3 (верх-право от p1), 4 (верх-право от p2), 5 (верх-лево от p2)
    _drawArcBetween(canvas, p1, aL, cBot, aux, radius: 18);
    _drawArcBetween(canvas, p1, aR, cTop, tealPaint, radius: 18);
    _drawArcBetween(canvas, p2, bR, cTop, aux, radius: 18);
    _drawArcBetween(canvas, p2, cTop, bL, Paint()..color = primaryColor..style = PaintingStyle.stroke..strokeWidth = 1.8, radius: 22, count: 2);

    _drawLabelCentered(canvas, 'a', Offset(w * 0.06, y1 - 12));
    _drawLabelCentered(canvas, 'b', Offset(w * 0.06, y2 - 12));
    _drawLabelCentered(canvas, '1', Offset(p1.dx - 22, p1.dy + 13), color: accentColor);
    _drawLabelCentered(canvas, '3', Offset(p1.dx + 22, p1.dy - 13), color: Colors.teal);
    _drawLabelCentered(canvas, '4', Offset(p2.dx + 22, p2.dy - 13), color: accentColor);
    _drawLabelCentered(canvas, '5', Offset(p2.dx - 26, p2.dy - 15), color: primaryColor);

    _drawLabelCentered(canvas, 'a ∥ b', Offset(w * 0.82, h * 0.22), color: primaryColor);
    _drawLabelCentered(canvas, '∠1 = ∠4 (накр.)', Offset(w * 0.82, h * 0.44), color: accentColor);
    _drawLabelCentered(canvas, '∠3 = ∠4 (соотв.)', Offset(w * 0.82, h * 0.64), color: Colors.teal);
    _drawLabelCentered(canvas, '∠1 + ∠5 = 180°', Offset(w * 0.82, h * 0.84), color: primaryColor);
  }

  void _drawTriangleCongruence(Canvas canvas, Size size, Paint stroke, Paint fill, Paint aux) {
    final w = size.width;
    final h = size.height;

    final a1 = Offset(w * 0.08, h * 0.74);
    final b1 = Offset(w * 0.20, h * 0.22);
    final c1 = Offset(w * 0.42, h * 0.74);
    final p1 = Path()..moveTo(a1.dx, a1.dy)..lineTo(b1.dx, b1.dy)..lineTo(c1.dx, c1.dy)..close();
    canvas.drawPath(p1, fill);
    canvas.drawPath(p1, stroke);

    final a2 = Offset(w * 0.54, h * 0.74);
    final b2 = Offset(w * 0.66, h * 0.22);
    final c2 = Offset(w * 0.88, h * 0.74);
    final p2 = Path()..moveTo(a2.dx, a2.dy)..lineTo(b2.dx, b2.dy)..lineTo(c2.dx, c2.dy)..close();
    canvas.drawPath(p2, fill);
    canvas.drawPath(p2, stroke);

    // Равные стороны и углы
    _drawTick(canvas, a1, b1, aux, count: 1);
    _drawTick(canvas, a2, b2, aux, count: 1);
    _drawTick(canvas, a1, c1, aux, count: 2);
    _drawTick(canvas, a2, c2, aux, count: 2);
    _drawArcBetween(canvas, a1, c1, b1, aux, radius: 20);
    _drawArcBetween(canvas, a2, c2, b2, aux, radius: 20);

    final tealPaint = Paint()
      ..color = Colors.teal
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;
    _drawArcBetween(canvas, c1, b1, a1, tealPaint, radius: 20, count: 2);
    _drawArcBetween(canvas, c2, b2, a2, tealPaint, radius: 20, count: 2);

    _drawLabelCentered(canvas, 'A', Offset(a1.dx - 10, a1.dy + 4));
    _drawLabelCentered(canvas, 'B', Offset(b1.dx, b1.dy - 12));
    _drawLabelCentered(canvas, 'C', Offset(c1.dx + 10, c1.dy + 4));
    _drawLabelCentered(canvas, 'A₁', Offset(a2.dx - 10, a2.dy + 4));
    _drawLabelCentered(canvas, 'B₁', Offset(b2.dx, b2.dy - 12));
    _drawLabelCentered(canvas, 'C₁', Offset(c2.dx + 12, c2.dy + 4));

    _drawLabelCentered(canvas, '=', Offset(w * 0.48, h * 0.48), color: accentColor);
    _drawLabelCentered(canvas, '△ABC = △A₁B₁C₁:  1) СУС   2) УСУ   3) ССС', Offset(w * 0.50, h * 0.90), color: primaryColor);
  }

  void _drawVectorAddition(Canvas canvas, Size size, Paint stroke, Paint fill, Paint aux) {
    final w = size.width;
    final h = size.height;

    final tealPaint = Paint()
      ..color = Colors.teal
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round;

    // Слева: правило треугольника
    final tA = Offset(w * 0.08, h * 0.74);
    final tB = Offset(w * 0.24, h * 0.28);
    final tC = Offset(w * 0.44, h * 0.64);
    _drawArrowVec(canvas, tA, tB, stroke);
    _drawArrowVec(canvas, tB, tC, tealPaint);
    _drawArrowVec(canvas, tA, tC, aux..strokeWidth = 2.5);

    _drawLabelCentered(canvas, 'Правило треугольника', Offset(w * 0.26, h * 0.12), color: primaryColor);
    _drawLabelCentered(canvas, 'a', Offset((tA.dx + tB.dx) / 2 - 12, (tA.dy + tB.dy) / 2), color: primaryColor);
    _drawLabelCentered(canvas, 'b', Offset((tB.dx + tC.dx) / 2 + 12, (tB.dy + tC.dy) / 2 - 4), color: Colors.teal);
    _drawLabelCentered(canvas, 'a + b', Offset((tA.dx + tC.dx) / 2, tA.dy + 12), color: accentColor);

    // Справа: правило параллелограмма
    final pO = Offset(w * 0.56, h * 0.74);
    final pA = Offset(w * 0.68, h * 0.30);
    final pB = Offset(w * 0.80, h * 0.74);
    final pC = Offset(pA.dx + (pB.dx - pO.dx), pA.dy);

    _drawDashed(canvas, pA, pC, Paint()..color = primaryColor.withValues(alpha: 0.45)..strokeWidth = 1.4..style = PaintingStyle.stroke);
    _drawDashed(canvas, pB, pC, Paint()..color = Colors.teal.withValues(alpha: 0.45)..strokeWidth = 1.4..style = PaintingStyle.stroke);
    _drawArrowVec(canvas, pO, pA, stroke);
    _drawArrowVec(canvas, pO, pB, tealPaint);
    _drawArrowVec(canvas, pO, pC, aux..strokeWidth = 2.5);

    _drawLabelCentered(canvas, 'Правило параллелограмма', Offset(w * 0.74, h * 0.12), color: primaryColor);
    _drawLabelCentered(canvas, 'a', Offset((pO.dx + pA.dx) / 2 - 12, (pO.dy + pA.dy) / 2), color: primaryColor);
    _drawLabelCentered(canvas, 'b', Offset((pO.dx + pB.dx) / 2, pO.dy + 13), color: Colors.teal);
    _drawLabelCentered(canvas, 'a + b', Offset(pC.dx + 8, pC.dy - 12), color: accentColor);
  }

  void _drawUnitSemicircle(Canvas canvas, Size size, Paint stroke, Paint fill, Paint aux) {
    final w = size.width;
    final h = size.height;

    final o = Offset(w * 0.42, h * 0.78);
    final r = math.min(w * 0.30, h * 0.58);

    final axisPaint = Paint()
      ..color = textColor.withValues(alpha: 0.55)
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round;

    // Оси Ox и Oy
    _drawArrowVec(canvas, Offset(o.dx - r - 24, o.dy), Offset(o.dx + r + 28, o.dy), axisPaint, headLen: 7);
    _drawArrowVec(canvas, Offset(o.dx, o.dy + 14), Offset(o.dx, o.dy - r - 24), axisPaint, headLen: 7);

    // Полуокружность
    final arcRect = Rect.fromCircle(center: o, radius: r);
    canvas.drawArc(arcRect, math.pi, math.pi, false, fill);
    canvas.drawArc(arcRect, math.pi, math.pi, false, stroke);

    // Точка M под углом 52°
    const alpha = 52 * math.pi / 180;
    final m = Offset(o.dx + r * math.cos(alpha), o.dy - r * math.sin(alpha));
    final mx = Offset(m.dx, o.dy);
    final my = Offset(o.dx, m.dy);

    final tealPaint = Paint()
      ..color = Colors.teal
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    canvas.drawLine(o, m, stroke);
    _drawDashed(canvas, m, mx, tealPaint);
    _drawDashed(canvas, m, my, aux);
    _drawArcBetween(canvas, o, Offset(o.dx + r, o.dy), m, aux, radius: 26);

    canvas.drawCircle(m, 4.0, Paint()..color = accentColor);
    canvas.drawCircle(o, 3.2, Paint()..color = primaryColor);

    _drawLabelCentered(canvas, 'x', Offset(o.dx + r + 34, o.dy));
    _drawLabelCentered(canvas, 'y', Offset(o.dx + 14, o.dy - r - 22));
    _drawLabelCentered(canvas, '-1', Offset(o.dx - r, o.dy + 14));
    _drawLabelCentered(canvas, '0', Offset(o.dx - 10, o.dy + 14));
    _drawLabelCentered(canvas, '1', Offset(o.dx + r, o.dy + 14));
    _drawLabelCentered(canvas, 'α', Offset(o.dx + 34, o.dy - 14), color: accentColor);
    _drawLabelCentered(canvas, 'M(x; y)', Offset(m.dx + 28, m.dy - 12), color: primaryColor);
    _drawLabelCentered(canvas, 'sin α = y', Offset(w * 0.83, h * 0.30), color: accentColor);
    _drawLabelCentered(canvas, 'cos α = x', Offset(w * 0.83, h * 0.52), color: Colors.teal);
  }

  void _drawCircleEquation(Canvas canvas, Size size, Paint stroke, Paint fill, Paint aux) {
    final w = size.width;
    final h = size.height;

    final origin = Offset(w * 0.16, h * 0.80);
    final axisPaint = Paint()
      ..color = textColor.withValues(alpha: 0.55)
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round;

    _drawArrowVec(canvas, Offset(origin.dx - 18, origin.dy), Offset(w * 0.66, origin.dy), axisPaint, headLen: 7);
    _drawArrowVec(canvas, Offset(origin.dx, origin.dy + 16), Offset(origin.dx, h * 0.10), axisPaint, headLen: 7);

    final c = Offset(w * 0.39, h * 0.44);
    final r = math.min(w * 0.18, h * 0.28);

    canvas.drawCircle(c, r, fill);
    canvas.drawCircle(c, r, stroke);

    // Проекции центра C(x0; y0)
    final cx = Offset(c.dx, origin.dy);
    final cy = Offset(origin.dx, c.dy);
    final dashPaint = Paint()
      ..color = primaryColor.withValues(alpha: 0.5)
      ..strokeWidth = 1.4
      ..style = PaintingStyle.stroke;
    _drawDashed(canvas, c, cx, dashPaint);
    _drawDashed(canvas, c, cy, dashPaint);

    // Радиус к точке M(x; y)
    final m = Offset(c.dx + r * 0.80, c.dy - r * 0.60);
    canvas.drawLine(c, m, aux..strokeWidth = 2.2);
    canvas.drawCircle(c, 3.6, Paint()..color = primaryColor);
    canvas.drawCircle(m, 3.6, Paint()..color = accentColor);

    _drawLabelCentered(canvas, 'x', Offset(w * 0.69, origin.dy));
    _drawLabelCentered(canvas, 'y', Offset(origin.dx + 12, h * 0.10));
    _drawLabelCentered(canvas, 'x₀', Offset(cx.dx, origin.dy + 13));
    _drawLabelCentered(canvas, 'y₀', Offset(origin.dx - 16, cy.dy));
    _drawLabelCentered(canvas, 'C(x₀; y₀)', Offset(c.dx - 8, c.dy + 16), color: primaryColor);
    _drawLabelCentered(canvas, 'R', Offset((c.dx + m.dx) / 2 - 8, (c.dy + m.dy) / 2 - 10), color: accentColor);
    _drawLabelCentered(canvas, 'M(x; y)', Offset(m.dx + 22, m.dy - 12), color: accentColor);

    _drawLabelCentered(canvas, '(x−x₀)² + (y−y₀)² = R²', Offset(w * 0.80, h * 0.44), color: primaryColor);
  }

  void _drawCircleSector(Canvas canvas, Size size, Paint stroke, Paint fill, Paint aux) {
    final w = size.width;
    final h = size.height;

    final o = Offset(w * 0.34, h * 0.52);
    final r = h * 0.36;

    // Окружность
    canvas.drawCircle(o, r, Paint()..color = primaryColor.withValues(alpha: 0.06)..style = PaintingStyle.fill);
    canvas.drawCircle(o, r, Paint()..color = primaryColor.withValues(alpha: 0.45)..style = PaintingStyle.stroke..strokeWidth = 1.6);

    // Сектор от -65° до +15° (угол α = 80°)
    const startA = -65 * math.pi / 180;
    const sweepA = 80 * math.pi / 180;
    final rect = Rect.fromCircle(center: o, radius: r);
    final sectorPath = Path()
      ..moveTo(o.dx, o.dy)
      ..arcTo(rect, startA, sweepA, false)
      ..close();
    canvas.drawPath(sectorPath, Paint()..color = accentColor.withValues(alpha: isDark ? 0.24 : 0.18)..style = PaintingStyle.fill);
    canvas.drawPath(sectorPath, stroke);

    // Дуга сектора выделена акцентом
    canvas.drawArc(rect, startA, sweepA, false, aux..strokeWidth = 3.0);

    // Дуга угла α
    final p1 = Offset(o.dx + r * math.cos(startA), o.dy + r * math.sin(startA));
    final p2 = Offset(o.dx + r * math.cos(startA + sweepA), o.dy + r * math.sin(startA + sweepA));
    _drawArcBetween(canvas, o, p1, p2, aux..strokeWidth = 1.8, radius: 22);
    canvas.drawCircle(o, 3.5, Paint()..color = primaryColor);

    _drawLabelCentered(canvas, 'O', Offset(o.dx - 13, o.dy));
    _drawLabelCentered(canvas, 'α', Offset(o.dx + 28, o.dy - 10), color: accentColor);
    _drawLabelCentered(canvas, 'R', Offset((o.dx + p2.dx) / 2, (o.dy + p2.dy) / 2 + 13), color: primaryColor);
    _drawLabelCentered(canvas, 'l', Offset(o.dx + r + 14, o.dy - 14), color: accentColor);

    _drawLabelCentered(canvas, 'l = πRα / 180°', Offset(w * 0.78, h * 0.34), color: accentColor);
    _drawLabelCentered(canvas, 'S = πR²α / 360°', Offset(w * 0.78, h * 0.62), color: primaryColor);
  }

  void _drawRegularPolygon(Canvas canvas, Size size, Paint stroke, Paint fill, Paint aux) {
    final w = size.width;
    final h = size.height;

    final o = Offset(w * 0.34, h * 0.52);
    final R = h * 0.38;
    final r = R * math.cos(math.pi / 6);

    // Описанная окружность
    canvas.drawCircle(o, R, Paint()..color = primaryColor.withValues(alpha: 0.38)..style = PaintingStyle.stroke..strokeWidth = 1.5);

    // Правильный шестиугольник
    final pts = List.generate(6, (i) {
      final a = -math.pi / 2 + i * math.pi / 3;
      return Offset(o.dx + R * math.cos(a), o.dy + R * math.sin(a));
    });
    final poly = Path()..moveTo(pts[0].dx, pts[0].dy);
    for (int i = 1; i < 6; i++) {
      poly.lineTo(pts[i].dx, pts[i].dy);
    }
    poly.close();
    canvas.drawPath(poly, fill);
    canvas.drawPath(poly, stroke);

    // Вписанная окружность
    final tealPaint = Paint()
      ..color = Colors.teal
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8;
    canvas.drawCircle(o, r, tealPaint);

    // Радиус R к вершине pts[1] и радиус r к середине стороны pts[1]-pts[2]
    canvas.drawLine(o, pts[1], aux..strokeWidth = 2.0);
    final midRight = Offset((pts[1].dx + pts[2].dx) / 2, (pts[1].dy + pts[2].dy) / 2);
    canvas.drawLine(o, midRight, tealPaint);
    _drawRightAngle(canvas, midRight, false, tealPaint);
    canvas.drawCircle(o, 3.5, Paint()..color = primaryColor);

    _drawLabelCentered(canvas, 'O', Offset(o.dx - 13, o.dy));
    _drawLabelCentered(canvas, 'R', Offset((o.dx + pts[1].dx) / 2 - 4, (o.dy + pts[1].dy) / 2 - 12), color: accentColor);
    _drawLabelCentered(canvas, 'r', Offset((o.dx + midRight.dx) / 2, midRight.dy + 12), color: Colors.teal);

    _drawLabelCentered(canvas, 'aₙ = 2R·sin(180°/n)', Offset(w * 0.78, h * 0.28), color: primaryColor);
    _drawLabelCentered(canvas, 'r = R·cos(180°/n)', Offset(w * 0.78, h * 0.50), color: Colors.teal);
    _drawLabelCentered(canvas, 'S = ½ P·r', Offset(w * 0.78, h * 0.72), color: accentColor);
  }

  void _drawDashed(Canvas canvas, Offset p1, Offset p2, Paint paint, {double dash = 5, double gap = 4}) {
    final d = p2 - p1;
    final len = d.distance;
    if (len < 1) return;
    final u = d / len;
    double cur = 0;
    while (cur < len) {
      final end = math.min(cur + dash, len);
      canvas.drawLine(p1 + u * cur, p1 + u * end, paint);
      cur += dash + gap;
    }
  }

  void _drawArrowVec(Canvas canvas, Offset p1, Offset p2, Paint paint, {double headLen = 9}) {
    canvas.drawLine(p1, p2, paint);
    final ang = math.atan2(p2.dy - p1.dy, p2.dx - p1.dx);
    const ha = 0.45;
    final l = Offset(p2.dx - headLen * math.cos(ang - ha), p2.dy - headLen * math.sin(ang - ha));
    final r = Offset(p2.dx - headLen * math.cos(ang + ha), p2.dy - headLen * math.sin(ang + ha));
    final head = Path()..moveTo(l.dx, l.dy)..lineTo(p2.dx, p2.dy)..lineTo(r.dx, r.dy);
    canvas.drawPath(head, paint);
  }

  void _drawArcBetween(Canvas canvas, Offset vertex, Offset pA, Offset pB, Paint paint, {double radius = 22, int count = 1}) {
    final a1 = math.atan2(pA.dy - vertex.dy, pA.dx - vertex.dx);
    final a2 = math.atan2(pB.dy - vertex.dy, pB.dx - vertex.dx);
    var sweep = a2 - a1;
    while (sweep > math.pi) {
      sweep -= 2 * math.pi;
    }
    while (sweep < -math.pi) {
      sweep += 2 * math.pi;
    }
    for (int i = 0; i < count; i++) {
      canvas.drawArc(Rect.fromCircle(center: vertex, radius: radius + i * 4.0), a1, sweep, false, paint);
    }
  }

  void _drawTick(Canvas canvas, Offset p1, Offset p2, Paint paint, {int count = 1}) {
    final mid = Offset((p1.dx + p2.dx) / 2, (p1.dy + p2.dy) / 2);
    final d = p2 - p1;
    final len = d.distance;
    if (len < 1) return;
    final u = d / len;
    final perp = Offset(-u.dy, u.dx) * 5.5;
    for (int i = 0; i < count; i++) {
      final shift = u * ((i - (count - 1) / 2) * 4.5);
      canvas.drawLine(mid + shift - perp, mid + shift + perp, paint);
    }
  }

  void _drawLabelCentered(Canvas canvas, String text, Offset center, {Color? color}) {
    final tp = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          color: color ?? textColor,
          fontSize: 11.5,
          fontWeight: FontWeight.w700,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    _drawLabel(canvas, text, Offset(center.dx - tp.width / 2, center.dy - tp.height / 2), color: color);
  }

  void _drawRightAngle(Canvas canvas, Offset p, bool toRight, Paint paint, {bool flipY = false}) {
    const s = 10.0;
    final dx = toRight ? s : -s;
    final dy = flipY ? s : -s;

    final path = Path()
      ..moveTo(p.dx, p.dy + dy)
      ..lineTo(p.dx + dx, p.dy + dy)
      ..lineTo(p.dx + dx, p.dy);
    canvas.drawPath(path, paint);
  }

  void _drawLabel(Canvas canvas, String text, Offset offset, {Color? color}) {
    final labelColor = color ?? textColor;
    final subSupRegex = RegExp(r'(_\{([^\}]+)\}|_([a-zA-Zа-яА-Я0-9]+)|\^\{([^\}]+)\}|\^([a-zA-Zа-яА-Я0-9]+))');

    InlineSpan span;
    if (subSupRegex.hasMatch(text)) {
      final children = <InlineSpan>[];
      int lastIndex = 0;
      for (final match in subSupRegex.allMatches(text)) {
        if (match.start > lastIndex) {
          children.add(TextSpan(
            text: text.substring(lastIndex, match.start),
            style: TextStyle(
              color: labelColor,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ));
        }

        final raw = match.group(2) ?? match.group(3) ?? match.group(4) ?? match.group(5) ?? '';
        children.add(TextSpan(
          text: raw,
          style: TextStyle(
            color: labelColor,
            fontSize: 8.5,
            fontWeight: FontWeight.w800,
          ),
        ));
        lastIndex = match.end;
      }
      if (lastIndex < text.length) {
        children.add(TextSpan(
          text: text.substring(lastIndex),
          style: TextStyle(
            color: labelColor,
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ));
      }
      span = TextSpan(children: children);
    } else {
      span = TextSpan(
        text: text,
        style: TextStyle(
          color: labelColor,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      );
    }

    final tp = TextPainter(
      text: span,
      textDirection: TextDirection.ltr,
    );
    tp.layout();

    const padH = 5.0;
    const padV = 2.0;
    final pillRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        offset.dx - padH,
        offset.dy - padV,
        tp.width + padH * 2,
        tp.height + padV * 2,
      ),
      const Radius.circular(5.0),
    );
    final pillBgPaint = Paint()
      ..color = (isDark ? const Color(0xFF131726) : Colors.white).withValues(alpha: 0.94)
      ..style = PaintingStyle.fill;
    final pillBorderPaint = Paint()
      ..color = (isDark ? const Color(0xFF283048) : const Color(0xFFCBD5E1)).withValues(alpha: 0.7)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8;
    canvas.drawRRect(pillRect, pillBgPaint);
    canvas.drawRRect(pillRect, pillBorderPaint);

    tp.paint(canvas, offset);
  }

  @override
  bool shouldRepaint(covariant _GeometryPainter oldDelegate) {
    return oldDelegate.figureType != figureType ||
        oldDelegate.primaryColor != primaryColor ||
        oldDelegate.isDark != isDark;
  }
}
