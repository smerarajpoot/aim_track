import 'package:aim_track/colors.dart';
import 'package:flutter/material.dart';

class ProgressCard extends StatelessWidget {
  final String title;
  final List<double> values;
  final Map<int, String> labels;

  const ProgressCard({
    super.key,
    required this.title,
    required this.values,
    required this.labels,
  });

  @override
  Widget build(BuildContext context) {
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
            child: CustomPaint(painter: _AreaChartPainter(values)),
          ),
          const SizedBox(height: 6),
          LayoutBuilder(
            builder: (context, constraints) {
              final slot = constraints.maxWidth / values.length;
              return SizedBox(
                height: 16,
                child: Stack(
                  children: [
                    for (final entry in labels.entries)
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
  final List<double> values;
  _AreaChartPainter(this.values);

  @override
  void paint(Canvas canvas, Size size) {
    if (values.length < 2) return;

    final minV = values.reduce((a, b) => a < b ? a : b);
    final maxV = values.reduce((a, b) => a > b ? a : b);
    final range = (maxV - minV) == 0 ? 1.0 : (maxV - minV);

    const topPad = 14.0;
    const bottomPad = 4.0;
    final chartH = size.height - topPad - bottomPad;
    final slot = size.width / values.length;

    final points = <Offset>[
      for (int i = 0; i < values.length; i++)
        Offset(
          slot * i + slot / 2,
          topPad + chartH * (1 - (values[i] - minV) / range),
        ),
    ];

    final line = Path()..moveTo(0, points.first.dy);
    for (final p in points) {
      line.lineTo(p.dx, p.dy);
    }
    line.lineTo(size.width, points.last.dy);

    final area = Path.from(line)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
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

    final best = points[values.indexOf(maxV)];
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
