import 'package:aim_track/components/headings.dart';
import 'package:aim_track/components/message_card.dart';
import 'package:aim_track/components/progress_card.dart';
import 'package:aim_track/components/sessions_stream_builder.dart';
import 'package:aim_track/components/skeletons.dart';
import 'package:aim_track/models/session.dart';
import 'package:aim_track/utils/chart_data.dart';
import 'package:flutter/material.dart';

class Analytics extends StatelessWidget {
  const Analytics({super.key});

  List<Widget> _section(
    String title,
    TrackDistance distance,
    List<Session>? sessions,
  ) {
    return [
      SectionTitle(title),
      const SizedBox(height: 8),
      if (sessions == null) ...const [
        ProgressCardSkeleton(),
        SizedBox(height: 12),
        ProgressCardSkeleton(),
      ] else ...[
        ProgressCard(
          title: 'Weekly progress',
          data: weeklyChart(sessions, distance),
        ),
        const SizedBox(height: 12),
        ProgressCard(
          title: 'Monthly progress',
          data: monthlyChart(sessions, distance),
        ),
      ],
    ];
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SessionsStreamBuilder(
        builder: (context, snapshot) {
          final sessions = snapshot.data;

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
            children: [
              const ScreenHeader('Analytics'),
              const SizedBox(height: 16),
              if (snapshot.hasError)
                const MessageCard(loadErrorMessage)
              else ...[
                ..._section('10m Air Rifle', TrackDistance.tenMeter, sessions),
                const SizedBox(height: 20),
                ..._section(
                  '50m Small Bore (3P)',
                  TrackDistance.fiftyMeter,
                  sessions,
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}
