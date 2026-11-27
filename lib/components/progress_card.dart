import 'package:aim_track/colors.dart';
import 'package:aim_track/utils/chart_data.dart';
import 'package:flutter/material.dart';

class ProgressCard extends StatelessWidget {
  final String title;
  final ChartData data;

  const ProgressCard({super.key, required this.title, required this.data});

  @override
  Widget build(BuildContext context) {
    final values = data.values;
    final hasData = values.any((v) => v != null);

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.cardFill,
        border: Border.all(color: AppColors.outline),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            height: 90,
            width: double.infinity,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: AppColors.lavender,
              borderRadius: BorderRadius.circular(8),
            ),
            child: hasData
                ? CustomPaint(painter: _AreaChartPainter(values))
                : Center(
                    child: Text(
                      data.emptyMessage,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ),
          ),
          const SizedBox(height: 6),
          LayoutBuilder(
            builder: (context, constraints) {
              final slot = constraints.maxWidth / values.length;
              return SizedBox(
                height: 16,
                child: Stack(
                  children: [
                    for (final entry in data.labels.entries)
                      Positioned(
                        left: slot * entry.key + slot / 2 - 12,
                        width: 24,
                        child: Text(
                          entry.value,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 10,
                            color: AppColors.textMuted,
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _AreaChartPainter extends CustomPainter {
  final List<double?> values;
  _AreaChartPainter(this.values);

  @override
  void paint(Canvas canvas, Size size) {
    final indices = [
      for (int i = 0; i < values.length; i++)
        if (values[i] != null) i,
    ];
    if (indices.isEmpty) return;

    final present = [for (final i in indices) values[i]!];
    final minV = present.reduce((a, b) => a < b ? a : b);
    final maxV = present.reduce((a, b) => a > b ? a : b);
    final spread = maxV - minV;
    final range = spread < 10 ? 10.0 : spread;
    final low = minV - (range - spread) / 2;

    const topPad = 14.0;
    const bottomPad = 4.0;
    final chartH = size.height - topPad - bottomPad;
    final slot = size.width / values.length;

    final points = [
      for (final i in indices)
        Offset(
          slot * i + slot / 2,
          topPad + chartH * (1 - (values[i]! - low) / range),
        ),
    ];

    if (points.length > 1) {
      final line = Path()..moveTo(points.first.dx, points.first.dy);
      for (final p in points.skip(1)) {
        line.lineTo(p.dx, p.dy);
      }

      final area = Path.from(line)
        ..lineTo(points.last.dx, size.height)
        ..lineTo(points.first.dx, size.height)
        ..close();

      canvas.drawPath(
        area,
        Paint()..color = AppColors.purple.withValues(alpha: 0.85),
      );
      canvas.drawPath(
        line,
        Paint()
          ..color = AppColors.purple
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2,
      );
    }

    final best = points[present.indexOf(maxV)];
    canvas.drawCircle(best, 4, Paint()..color = Colors.white);
    canvas.drawCircle(
      best,
      4,
      Paint()
        ..color = AppColors.purple
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(covariant _AreaChartPainter old) => old.values != values;
}