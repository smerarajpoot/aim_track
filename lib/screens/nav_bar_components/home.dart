import 'package:aim_track/colors.dart';
import 'package:aim_track/components/add_session_sheet.dart';
import 'package:aim_track/components/headings.dart';
import 'package:aim_track/components/message_card.dart';
import 'package:aim_track/components/progress_card.dart';
import 'package:aim_track/components/sessions_card.dart';
import 'package:aim_track/components/sessions_stream_builder.dart';
import 'package:aim_track/components/skeletons.dart';
import 'package:aim_track/models/session.dart';
import 'package:aim_track/utils/chart_data.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Stack(
        children: [
          SessionsStreamBuilder(
            builder: (context, snapshot) {
              final sessions = snapshot.data;

              return ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
                children: [
                  const ScreenHeader('Home'),
                  const SizedBox(height: 24),
                  const SectionTitle('Previous sessions'),
                  const SizedBox(height: 8),
                  if (snapshot.hasError)
                    const MessageCard(loadErrorMessage)
                  else if (sessions == null)
                    const SessionsCardSkeleton()
                  else if (sessions.isEmpty)
                    const MessageCard(noSessionsMessage)
                  else
                    SessionsCard(sessions: sessions.take(3).toList()),
                  if (!snapshot.hasError) ...[
                    const SizedBox(height: 20),
                    const SectionTitle('Analytics'),
                    const SizedBox(height: 8),
                    if (sessions == null) ...const [
                      ProgressCardSkeleton(),
                      SizedBox(height: 12),
                      ProgressCardSkeleton(),
                    ] else ...[
                      ProgressCard(
                        title: 'Weekly progress (10m)',
                        data: weeklyChart(sessions, TrackDistance.tenMeter),
                      ),
                      const SizedBox(height: 12),
                      ProgressCard(
                        title: 'Weekly progress (50m)',
                        data: weeklyChart(sessions, TrackDistance.fiftyMeter),
                      ),
                    ],
                  ],
                ],
              );
            },
          ),
          Positioned(
            right: 16,
            bottom: 16,
            child: IconButton(
              iconSize: 56,
              color: AppColors.purple,
              icon: const Icon(Icons.add_circle_outline),
              onPressed: () {
                showModalBottomSheet(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(20.0),
                    ),
                  ),
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.white,
                  builder: (_) => const AddSessionSheet(),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
