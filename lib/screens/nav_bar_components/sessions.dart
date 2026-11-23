import 'package:aim_track/components/headings.dart';
import 'package:aim_track/components/sessions_card.dart';
import 'package:aim_track/dummy_data.dart';
import 'package:flutter/material.dart';

class Sessions extends StatelessWidget {
  const Sessions({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
        children: [
          const ScreenHeader('Sessions'),
          const SizedBox(height: 16),
          const SectionTitle('All sessions'),
          const SizedBox(height: 8),
          SessionsCard(sessions: dummySessions),
        ],
      ),
    );
  }
}
