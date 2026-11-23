import 'package:aim_track/models/session.dart';

final List<Session> dummySessions = [
  Session(
    id: '1',
    trackDistance: TrackDistance.tenMeter,
    dateTime: DateTime(2026, 11, 21, 12, 30),
    durationMinutes: 45,
    score: 618,
    maxScore: 654,
    notes: 'Held position well through the second series.',
  ),
  Session(
    id: '2',
    trackDistance: TrackDistance.fiftyMeter,
    dateTime: DateTime(2026, 11, 19, 16, 15),
    durationMinutes: 60,
    score: 562,
    maxScore: 600,
  ),
  Session(
    id: '3',
    trackDistance: TrackDistance.tenMeter,
    dateTime: DateTime(2026, 11, 17, 9, 0),
    durationMinutes: 40,
    score: 612,
    maxScore: 654,
  ),
  Session(
    id: '4',
    trackDistance: TrackDistance.tenMeter,
    dateTime: DateTime(2026, 11, 14, 10, 0),
    durationMinutes: 50,
    score: 609,
    maxScore: 654,
    notes: 'Focused on breathing before each shot.',
  ),
  Session(
    id: '5',
    trackDistance: TrackDistance.fiftyMeter,
    dateTime: DateTime(2026, 11, 12, 18, 30),
    durationMinutes: 60,
    score: 558,
    maxScore: 600,
  ),
  Session(
    id: '6',
    trackDistance: TrackDistance.tenMeter,
    dateTime: DateTime(2026, 11, 10, 7, 45),
    durationMinutes: 45,
    score: 604,
    maxScore: 654,
  ),
  Session(
    id: '7',
    trackDistance: TrackDistance.tenMeter,
    dateTime: DateTime(2026, 11, 7, 17, 0),
    durationMinutes: 35,
    score: 607,
    maxScore: 654,
  ),
  Session(
    id: '8',
    trackDistance: TrackDistance.fiftyMeter,
    dateTime: DateTime(2026, 11, 5, 11, 15),
    durationMinutes: 60,
    score: 551,
    maxScore: 600,
  ),
  Session(
    id: '9',
    trackDistance: TrackDistance.tenMeter,
    dateTime: DateTime(2026, 11, 3, 15, 30),
    durationMinutes: 40,
    score: 598,
    maxScore: 654,
  ),
  Session(
    id: '10',
    trackDistance: TrackDistance.tenMeter,
    dateTime: DateTime(2026, 10, 31, 9, 30),
    durationMinutes: 45,
    score: 601,
    maxScore: 654,
  ),
];

const List<double> weekly10m = [590, 594, 592, 599, 601, 598, 604];
const List<double> weekly50m = [548, 552, 551, 557, 560, 558, 563];

final List<double> monthly10m =
    List.generate(30, (i) => 596 + i * 0.7 + (i * 7 % 5));
final List<double> monthly50m =
    List.generate(30, (i) => 545 + i * 0.6 + (i * 3 % 4));

const Map<int, String> weekLabels = {
  0: 'M',
  1: 'T',
  2: 'W',
  3: 'T',
  4: 'F',
  5: 'S',
  6: 'S',
};

const Map<int, String> monthLabels = {
  0: '1',
  4: '5',
  9: '10',
  14: '15',
  19: '20',
  24: '25',
  29: '30',
};
