import 'package:flutter/material.dart';
import '../models/topic_model.dart';

/// Виджет таблицы трассировки алгоритма / кода (изменение переменных по шагам).
class TraceTableWidget extends StatelessWidget {
  final TraceTableData table;
  final Color? accentColor;

  const TraceTableWidget({
    super.key,
    required this.table,
    this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final primary = accentColor ?? theme.colorScheme.primary;
    final onSurface = theme.colorScheme.onSurface;
    final borderColor = primary.withValues(alpha: 0.25);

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
                child: Icon(Icons.table_rows_rounded, color: primary, size: 18),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  table.title,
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
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Table(
                defaultColumnWidth: const IntrinsicColumnWidth(),
                border: TableBorder.all(color: borderColor, width: 1.0),
                children: [
                  TableRow(
                    decoration: BoxDecoration(
                      color: primary.withValues(alpha: isDark ? 0.22 : 0.12),
                    ),
                    children: table.headers
                        .map(
                          (h) => Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 7,
                            ),
                            child: Text(
                              h,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w800,
                                fontFamily: 'monospace',
                                color: primary,
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                  ...table.rows.asMap().entries.map((entry) {
                    final idx = entry.key;
                    final row = entry.value;
                    final rowBg = idx.isEven
                        ? (isDark
                            ? const Color(0xFF0B1220).withValues(alpha: 0.65)
                            : Colors.white.withValues(alpha: 0.9))
                        : (isDark
                            ? const Color(0xFF0F172A).withValues(alpha: 0.65)
                            : const Color(0xFFF8FAFC));
                    return TableRow(
                      decoration: BoxDecoration(color: rowBg),
                      children: row
                          .map(
                            (cell) => Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              child: Text(
                                cell,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                  fontFamily: 'monospace',
                                  color: onSurface.withValues(alpha: 0.9),
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    );
                  }),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
