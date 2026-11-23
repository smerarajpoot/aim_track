import 'package:aim_track/components/headings.dart';
import 'package:aim_track/components/progress_card.dart';
import 'package:aim_track/components/sessions_card.dart';
import 'package:aim_track/dummy_data.dart';
import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
        children: [
          const ScreenHeader('Home'),
          const SizedBox(height: 24),
          const SectionTitle('Previous sessions'),
          const SizedBox(height: 8),
          SessionsCard(sessions: dummySessions.take(3).toList()),
          const SizedBox(height: 20),
          const SectionTitle('Analytics'),
          const SizedBox(height: 8),
          const ProgressCard(
            title: 'Weekly progress (10m)',
            values: weekly10m,
            labels: weekLabels,
          ),
          const SizedBox(height: 12),
          const ProgressCard(
            title: 'Weekly progress (50m)',
            values: weekly50m,
            labels: weekLabels,
          ),
        ],
      ),
    );
  }
}
