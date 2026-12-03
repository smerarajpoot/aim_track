enum TrackDistance{tenMeter, fiftyMeter}
class Session {
    final String id;
    final TrackDistance trackDistance;
    final DateTime dateTime;
    final int durationMinutes;
    final num score;
    final int maxScore;
    final String notes;
    const Session({
      required this.id, 
      required this.trackDistance,
      required this.dateTime,
      required this.durationMinutes,
      required this.score,
      required this.maxScore,
      this.notes=""
    });
    // need to create the fromjson factory method, tojson method, understand this class
  factory Session.fromJson(Map<String, dynamic> json) {
    return Session(
      id: json['id'] as String,
      // Enums are stored by name, e.g. "tenMeter"
      trackDistance:
          TrackDistance.values.byName(json['trackDistance'] as String),
      // DateTimes are stored as ISO 8601 strings
      dateTime: DateTime.parse(json['dateTime'] as String),
      durationMinutes: (json['durationMinutes'] as num).toInt(),
      score: (json['score'] as num).toDouble(),
      maxScore: (json['maxScore'] as num).toInt(),
      notes: (json['notes'] as String?) ?? "",
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'trackDistance': trackDistance.name,
      'dateTime': dateTime.toIso8601String(),
      'durationMinutes': durationMinutes,
      'score': score,
      'maxScore': maxScore,
      'notes': notes,
    };
  }
}