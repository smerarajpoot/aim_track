import 'package:aim_track/components/headings.dart';
import 'package:aim_track/components/message_card.dart';
import 'package:aim_track/components/sessions_card.dart';
import 'package:aim_track/components/sessions_stream_builder.dart';
import 'package:aim_track/components/skeletons.dart';
import 'package:flutter/material.dart';

class Sessions extends StatelessWidget {
  const Sessions({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SessionsStreamBuilder(
        builder: (context, snapshot) {
          final sessions = snapshot.data;

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
            children: [
              const ScreenHeader('Sessions'),
              const SizedBox(height: 16),
              const SectionTitle('All sessions'),
              const SizedBox(height: 8),
              if (snapshot.hasError)
                const MessageCard(loadErrorMessage)
              else if (sessions == null)
                const SessionsCardSkeleton(count: 8)
              else if (sessions.isEmpty)
                const MessageCard(noSessionsMessage)
              else
                SessionsCard(sessions: sessions),
            ],
          );
        },
      ),
    );
  }
}
