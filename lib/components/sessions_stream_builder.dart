import 'package:aim_track/data/session_repository.dart';
import 'package:aim_track/models/session.dart';
import 'package:flutter/material.dart';

class SessionsStreamBuilder extends StatefulWidget {
  final Widget Function(
    BuildContext context,
    AsyncSnapshot<List<Session>> snapshot,
  ) builder;

  const SessionsStreamBuilder({super.key, required this.builder});

  @override
  State<SessionsStreamBuilder> createState() => _SessionsStreamBuilderState();
}

class _SessionsStreamBuilderState extends State<SessionsStreamBuilder> {
  late final Stream<List<Session>> _stream = SessionRepository.watchSessions();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<Session>>(
      stream: _stream,
      builder: widget.builder,
    );
  }
}
