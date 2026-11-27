import 'package:aim_track/colors.dart';
import 'package:aim_track/components/session_tile.dart';
import 'package:aim_track/models/session.dart';
import 'package:flutter/material.dart';

class SessionsCard extends StatelessWidget {
  final List<Session> sessions;
  const SessionsCard({super.key, required this.sessions});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.cardFill,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: AppColors.outline),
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