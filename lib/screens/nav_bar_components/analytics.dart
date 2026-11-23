import 'package:aim_track/components/headings.dart';
import 'package:aim_track/components/progress_card.dart';
import 'package:aim_track/dummy_data.dart';
import 'package:flutter/material.dart';

class Analytics extends StatelessWidget {
  const Analytics({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
        children: [
          const ScreenHeader('Analytics'),
          const SizedBox(height: 16),
          const SectionTitle('10m Air Rifle'),
          const SizedBox(height: 8),
          const ProgressCard(
            title: 'Weekly progress',
            values: weekly10m,
            labels: weekLabels,
          ),
          const SizedBox(height: 12),
          ProgressCard(
            title: 'Monthly progress',
            values: monthly10m,
            labels: monthLabels,
          ),
          const SizedBox(height: 20),
          const SectionTitle('50m Small Bore (3P)'),
          const SizedBox(height: 8),
          const ProgressCard(
            title: 'Weekly progress',
            values: weekly50m,
            labels: weekLabels,
          ),
          const SizedBox(height: 12),
          ProgressCard(
            title: 'Monthly progress',
            values: monthly50m,
            labels: monthLabels,
          ),
        ],
      ),
    );
  }
}
