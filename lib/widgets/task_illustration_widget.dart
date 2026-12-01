import 'package:flutter/material.dart';
import 'task_diagrams/algebra_prob_task_painters.dart';
import 'task_diagrams/geometry_task_painters.dart';
import 'task_diagrams/physics_task_painters.dart';
import 'task_diagrams/science_info_task_painters.dart';
import 'task_diagrams/task_paint_helpers.dart';

/// Универсальный виджет иллюстрации к примеру задачи:
/// отображает либо растровую иллюстрацию из `assets`, либо векторную схему/чертёж `CustomPaint`.
class TaskIllustrationWidget extends StatelessWidget {
  final String? diagramType;
  final String? imageAsset;
  final String? caption;
  final Color accentColor;

  const TaskIllustrationWidget({
    super.key,
    this.diagramType,
    this.imageAsset,
    this.caption,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    if (diagramType == null && imageAsset == null) {
      return const SizedBox.shrink();
    }

    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final primary = accentColor;
    final onSurface = theme.colorScheme.onSurface;
    final hasImage = imageAsset != null && imageAsset!.isNotEmpty;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF131B2E) : const Color(0xFFF4F7FC),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: primary.withValues(alpha: 0.28),
          width: 1.2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: primary.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(7),
                ),
                child: Icon(
                  hasImage ? Icons.image_rounded : Icons.schema_rounded,
                  color: primary,
                  size: 15,
                ),
              ),
              const SizedBox(width: 7),
              Expanded(
                child: Text(
                  hasImage ? 'Иллюстрация к задаче' : 'Наглядная схема к задаче',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: primary,
                    letterSpacing: 0.2,
                  ),
                ),
              ),
              if (hasImage)
                Icon(
                  Icons.zoom_in_rounded,
                  size: 16,
                  color: onSurface.withValues(alpha: 0.45),
                ),
            ],
          ),
          const SizedBox(height: 10),
          if (hasImage)
            GestureDetector(
              onTap: () => _openImagePreview(context),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 200),
                  child: Image.asset(
                    imageAsset!,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ),
              ),
            )
          else
            RepaintBoundary(
              child: SizedBox(
                height: 168,
                child: CustomPaint(
                  painter: _TaskDiagramPainter(
                    diagramType: diagramType!,
                    themeData: TaskPaintTheme(
                      primary: primary,
                      accent: isDark ? const Color(0xFFFB923C) : const Color(0xFFEA580C),
                      secondary: isDark ? const Color(0xFF34D399) : const Color(0xFF059669),
                      text: onSurface,
                      surface: theme.colorScheme.surface,
                      isDark: isDark,
                    ),
                  ),
                  child: const SizedBox.expand(),
                ),
              ),
            ),
          if (caption != null && caption!.trim().isNotEmpty) ...[
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: primary.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(9),
              ),
              child: Text(
                caption!,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: onSurface.withValues(alpha: 0.86),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  void _openImagePreview(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.all(16),
        child: Stack(
          alignment: Alignment.topRight,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: InteractiveViewer(
                child: Image.asset(imageAsset!, fit: BoxFit.contain),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: CircleAvatar(
                backgroundColor: Colors.black54,
                child: IconButton(
                  icon: const Icon(Icons.close_rounded, color: Colors.white),
                  onPressed: () => Navigator.of(ctx).pop(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TaskDiagramPainter extends CustomPainter {
  final String diagramType;
  final TaskPaintTheme themeData;

  const _TaskDiagramPainter({
    required this.diagramType,
    required this.themeData,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (paintGeometryTaskDiagram(canvas, size, diagramType, themeData)) return;
    if (paintPhysicsTaskDiagram(canvas, size, diagramType, themeData)) return;
    if (paintAlgebraProbTaskDiagram(canvas, size, diagramType, themeData)) return;
    paintScienceInfoTaskDiagram(canvas, size, diagramType, themeData);
  }

  @override
  bool shouldRepaint(covariant _TaskDiagramPainter oldDelegate) {
    return oldDelegate.diagramType != diagramType ||
        oldDelegate.themeData.primary != themeData.primary ||
        oldDelegate.themeData.isDark != themeData.isDark;
  }
}
