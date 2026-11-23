import 'package:aim_track/colors.dart';
import 'package:aim_track/components/session_tile.dart';
import 'package:aim_track/models/session.dart';
import 'package:flutter/material.dart';

class SessionsCard extends StatelessWidget {
  final List<Session> sessions;
  const SessionsCard({super.key, required this.sessions});

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.cardFill,
        border: Border.all(color: AppColors.outline),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          for (int i = 0; i < sessions.length; i++) ...[
            SessionTile(session: sessions[i]),
            if (i != sessions.length - 1)
              const Divider(height: 1, color: AppColors.divider),
          ],
        ],
      ),
    );
  }
}
