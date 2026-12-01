import 'package:flutter/material.dart';
import '../models/topic_model.dart';
import 'math_formula_widget.dart';

/// Виджет классического школьного оформления задачи по физике и химии:
/// Дано | СИ | Решение / Найти / Ответ
class ProblemDanoWidget extends StatelessWidget {
  final ProblemDano dano;
  final Color? accentColor;
  final bool isChemistry;

  const ProblemDanoWidget({
    super.key,
    required this.dano,
    this.accentColor,
    this.isChemistry = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final primary = accentColor ?? theme.colorScheme.primary;
    final onSurface = theme.colorScheme.onSurface;
    final lineColor = isDark
        ? const Color(0xFF60A5FA).withValues(alpha: 0.55)
        : const Color(0xFF3B82F6).withValues(alpha: 0.65);

    final baseStyle = TextStyle(
      fontSize: 13,
      fontWeight: FontWeight.w600,
      height: 1.4,
      color: onSurface.withValues(alpha: 0.92),
    );

    final headerStyle = TextStyle(
      fontSize: 13,
      fontWeight: FontWeight.w800,
      color: isDark ? const Color(0xFF93C5FD) : const Color(0xFF1D4ED8),
    );

    return Container(
      margin: const EdgeInsets.only(top: 12),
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
                child: Icon(Icons.edit_note_rounded, color: primary, size: 18),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Оформление задачи: Дано / Найти / Решение',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: primary,
                    letterSpacing: 0.2,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: isDark
                  ? const Color(0xFF0B1220).withValues(alpha: 0.7)
                  : Colors.white.withValues(alpha: 0.85),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: lineColor.withValues(alpha: 0.35),
              ),
            ),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Левая колонка: Дано / Найти
                  Expanded(
                    flex: dano.si.isNotEmpty ? 4 : 5,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(right: 8, bottom: 8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Дано:', style: headerStyle),
                              const SizedBox(height: 4),
                              ...dano.given.map(
                                (item) => Padding(
                                  padding: const EdgeInsets.only(bottom: 2),
                                  child: _buildFormattedLine(
                                    item,
                                    baseStyle: baseStyle,
                                    indexColor: onSurface,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(height: 1.5, color: lineColor),
                        Padding(
                          padding: const EdgeInsets.only(top: 8, right: 8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Найти:', style: headerStyle),
                              const SizedBox(height: 4),
                              _buildFormattedLine(
                                dano.find,
                                baseStyle: baseStyle,
                                indexColor: onSurface,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Первая вертикальная тетрадная линия
                  Container(width: 1.5, color: lineColor),

                  // Средняя колонка: СИ (если есть перевод единиц)
                  if (dano.si.isNotEmpty) ...[
                    Expanded(
                      flex: 3,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('СИ', style: headerStyle),
                            const SizedBox(height: 4),
                            ...dano.si.map(
                              (item) => Padding(
                                padding: const EdgeInsets.only(bottom: 2),
                                child: _buildFormattedLine(
                                  item,
                                  baseStyle: baseStyle,
                                  indexColor: onSurface,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    // Вторая вертикальная тетрадная линия
                    Container(width: 1.5, color: lineColor),
                  ],

                  // Правая колонка: Решение и Ответ
                  Expanded(
                    flex: dano.si.isNotEmpty ? 6 : 7,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Решение:', style: headerStyle),
                              const SizedBox(height: 4),
                              ...dano.solution.map(
                                (line) => Padding(
                                  padding: const EdgeInsets.only(bottom: 3),
                                  child: _buildFormattedLine(
                                    line,
                                    baseStyle: baseStyle,
                                    indexColor: onSurface,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Ответ:',
                                  style: headerStyle.copyWith(
                                    color: isDark
                                        ? const Color(0xFF34D399)
                                        : const Color(0xFF047857),
                                  ),
                                ),
                                const SizedBox(height: 2),
                                _buildFormattedLine(
                                  dano.answer,
                                  baseStyle: baseStyle.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                  indexColor: onSurface,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFormattedLine(
    String raw, {
    required TextStyle baseStyle,
    required Color indexColor,
  }) {
    final formatted = prettifyMathSymbols(
      formatChemistryAndSubscripts(
        raw,
        isChemistry: isChemistry,
      ),
      stripBraces: false,
    );
    final spans = buildMathSubSupSpans(
      formatted,
      baseStyle: baseStyle,
      indexColor: indexColor,
    );
    return RichText(text: TextSpan(children: spans));
  }
}
