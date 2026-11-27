import 'package:aim_track/colors.dart';
import 'package:flutter/material.dart';

const loadErrorMessage =
    'Could not load your sessions. Check your connection and try again.';
const noSessionsMessage = 'No sessions yet. Tap + to add your first one.';

class MessageCard extends StatelessWidget {
  final String text;
  const MessageCard(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardFill,
        border: Border.all(color: AppColors.outline),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 13, color: AppColors.textMuted),
      ),
    );
  }
}
