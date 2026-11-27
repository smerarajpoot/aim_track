import 'package:aim_track/models/session.dart';
import 'package:flutter/material.dart';

class ChartData {
  final List<double?> values;
  final Map<int, String> labels;
  final String emptyMessage;

  const ChartData({
    required this.values,
    required this.labels,
    required this.emptyMessage,
  });
}

const _weekInitials = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

void _keepBest(List<double?> values, int index, int score) {
  final current = values[index];
  if (current == null || score > current) values[index] = score.toDouble();
}

ChartData weeklyChart(List<Session> sessions, TrackDistance distance) {
  final now = DateTime.now();
  final monday = DateTime.utc(now.year, now.month, now.day - (now.weekday - 1));
  final values = List<double?>.filled(7, null);

  for (final s in sessions) {
    if (s.trackDistance != distance) continue;
    final day = DateTime.utc(s.dateTime.year, s.dateTime.month, s.dateTime.day);
    final index = day.difference(monday).inDays;
    if (index < 0 || index > 6) continue;
    _keepBest(values, index, s.score);
  }

  return ChartData(
    values: values,
    labels: {for (int i = 0; i < 7; i++) i: _weekInitials[i]},
    emptyMessage: 'No sessions this week',
  );
}

ChartData monthlyChart(List<Session> sessions, TrackDistance distance) {
  final now = DateTime.now();
  final days = DateUtils.getDaysInMonth(now.year, now.month);
  final values = List<double?>.filled(days, null);

  for (final s in sessions) {
    if (s.trackDistance != distance) continue;
    if (s.dateTime.year != now.year || s.dateTime.month != now.month) continue;
    _keepBest(values, s.dateTime.day - 1, s.score);
  }

  return ChartData(
    values: values,
    labels: {
      for (final d in const [1, 5, 10, 15, 20, 25]) d - 1: '$d',
      days - 1: '$days',
    },
    emptyMessage: 'No sessions this month',
  );
}
