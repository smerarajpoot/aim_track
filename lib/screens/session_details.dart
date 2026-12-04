import 'package:aim_track/colors.dart';
import 'package:aim_track/models/session.dart';
import 'package:aim_track/utils/formatters.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SessionDetails extends StatelessWidget {
  final Session session;
  const SessionDetails({super.key, required this.session});

  @override
  Widget build(BuildContext context) {
    final rows = [
      ('Track', trackLabel(session.trackDistance)),
      ('Date', formatFullDate(session.dateTime)),
      ('Time', formatTime(session.dateTime)),
      ('Duration', '${session.durationMinutes} min'),
      ('Score', '${session.score.toStringAsFixed(1)} / ${session.maxScore}'),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        foregroundColor: AppColors.purple,
        elevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        title: const Text(
          'Session Details',
          style: TextStyle(fontSize: 28, color: AppColors.purple),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          _InfoCard(
            title: 'Session details',
            child: Column(
              children: [
                for (int i = 0; i < rows.length; i++) ...[
                  _InfoRow(label: rows[i].$1, value: rows[i].$2),
                  if (i != rows.length - 1)
                    const Divider(height: 1, color: AppColors.divider),
                ],
              ],
            ),
          ),
          const SizedBox(height: 16),
          _InfoCard(
            title: 'Session notes',
            child: Text(
              session.notes.isEmpty ? 'No notes for this session.' : session.notes,
              style: TextStyle(
                fontSize: 14,
                height: 1.4,
                color: session.notes.isEmpty
                    ? AppColors.textMuted
                    : Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String title;
  final Widget child;
  const _InfoCard({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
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
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 13, color: AppColors.textMuted),
          ),
          const SizedBox(width: 16),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
