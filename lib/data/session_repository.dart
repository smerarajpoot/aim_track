import 'package:aim_track/models/session.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

class SessionRepository {
  SessionRepository._();

  static Stream<List<Session>> watchSessions() {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return Stream.value(const <Session>[]);

    return FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .collection('sessions')
        .orderBy('dateTime', descending: true)
        .snapshots()
        .map((snapshot) {
      final sessions = <Session>[];
      for (final doc in snapshot.docs) {
        try {
          sessions.add(Session.fromJson({...doc.data(), 'id': doc.id}));
        } catch (_) {
          debugPrint('Skipping malformed session ${doc.id}');
        }
      }
      return sessions;
    });
  }
}
