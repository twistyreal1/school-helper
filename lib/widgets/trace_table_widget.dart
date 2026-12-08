import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/topic_model.dart';

/// Виджет таблицы трассировки алгоритма / кода и блока кода с кнопкой копирования.
class TraceTableWidget extends StatefulWidget {
  final TraceTableData table;
  final Color? accentColor;

  const TraceTableWidget({
    super.key,
    required this.table,
    this.accentColor,
  });

  @override
  State<TraceTableWidget> createState() => _TraceTableWidgetState();
}

class _TraceTableWidgetState extends State<TraceTableWidget> {
  bool _copied = false;

  Future<void> _copyCode(String code) async {
    await Clipboard.setData(ClipboardData(text: code));
    if (!mounted) return;
    setState(() => _copied = true);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Код скопирован в буфер обмена'),
        duration: Duration(seconds: 2),
      ),
    );
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _copied = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final primary = widget.accentColor ?? theme.colorScheme.primary;
    final onSurface = theme.colorScheme.onSurface;
    final borderColor = primary.withValues(alpha: 0.25);
    final hasCode = widget.table.code != null && widget.table.code!.trim().isNotEmpty;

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
                  widget.table.title,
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
          if (!hasCode)
            _buildTable(isDark, primary, onSurface, borderColor)
          else
            LayoutBuilder(
              builder: (context, constraints) {
                final wide = constraints.maxWidth >= 520;
                final tableWidget = _buildTable(isDark, primary, onSurface, borderColor);
                final codeWidget = _buildCodeBox(isDark, primary, onSurface);
                if (wide) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Flexible(flex: 5, child: tableWidget),
                      const SizedBox(width: 12),
                      Expanded(flex: 5, child: codeWidget),
                    ],
                  );
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    tableWidget,
                    const SizedBox(height: 10),
                    codeWidget,
                  ],
                );
              },
            ),
        ],
      ),
    );
  }

  Widget _buildTable(
    bool isDark,
    Color primary,
    Color onSurface,
    Color borderColor,
  ) {
    return SingleChildScrollView(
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
              children: widget.table.headers
                  .map(
                    (h) => Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 11,
                        vertical: 7,
                      ),
                      child: Text(
                        h,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          fontFamily: 'monospace',
                          color: primary,
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
            ...widget.table.rows.asMap().entries.map((entry) {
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
                          horizontal: 11,
                          vertical: 6,
                        ),
                        child: Text(
                          cell,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 12,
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
    );
  }

  Widget _buildCodeBox(bool isDark, Color primary, Color onSurface) {
    final code = widget.table.code!.trim();
    final lang = widget.table.codeLanguage ?? 'Код';
    final successColor = isDark ? const Color(0xFF34D399) : const Color(0xFF059669);

    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF0B1220) : const Color(0xFF0F172A),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: primary.withValues(alpha: 0.35),
          width: 1.0,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.06),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(11)),
            ),
            child: Row(
              children: [
                Icon(Icons.code_rounded, size: 15, color: primary),
                const SizedBox(width: 6),
                Text(
                  lang,
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: Colors.white70,
                  ),
                ),
                const Spacer(),
                InkWell(
                  onTap: () => _copyCode(code),
                  borderRadius: BorderRadius.circular(6),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: (_copied ? successColor : primary).withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _copied ? Icons.check_rounded : Icons.copy_rounded,
                          size: 13,
                          color: _copied ? successColor : Colors.white,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          _copied ? 'Скопировано' : 'Копировать',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: _copied ? successColor : Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.all(10),
            child: SelectableText(
              code,
              style: const TextStyle(
                fontFamily: 'monospace',
                fontSize: 12,
                height: 1.45,
                color: Color(0xFFE2E8F0),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
