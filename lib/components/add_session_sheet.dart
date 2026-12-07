import 'package:aim_track/colors.dart';
import 'package:aim_track/models/session.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

// import your Session / TrackDistance and AppColors here

class AddSessionSheet extends StatefulWidget {
  const AddSessionSheet({super.key});

  @override
  State<AddSessionSheet> createState() => _AddSessionSheetState();
}

class _AddSessionSheetState extends State<AddSessionSheet> {
  final _formKey = GlobalKey<FormState>();
  final _durationCtrl = TextEditingController();
  final _scoreCtrl = TextEditingController();
  final _maxScoreCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();

  TrackDistance _distance = TrackDistance.tenMeter;
  DateTime _dateTime = DateTime.now();
  bool _saving = false;

  @override
  void dispose() {
    _durationCtrl.dispose();
    _scoreCtrl.dispose();
    _maxScoreCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDateTime() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _dateTime,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (date == null || !mounted) return;

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_dateTime),
    );
    if (time == null) return;

    setState(() {
      _dateTime = DateTime(
        date.year,
        date.month,
        date.day,
        time.hour,
        time.minute,
      );
    });
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    setState(() => _saving = true);
    try {
      // doc() with no argument generates a unique id up front
      final doc = FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .collection('sessions')
          .doc();

      final session = Session(
        id: doc.id,
        trackDistance: _distance,
        dateTime: _dateTime,
        durationMinutes: int.parse(_durationCtrl.text),
        score: int.parse(_scoreCtrl.text),
        maxScore: int.parse(_maxScoreCtrl.text),
        notes: _notesCtrl.text.trim(),
      );

      await doc.set(session.toJson());
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      setState(() => _saving = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Could not save session: $e')));
    }
  }

  String? _requiredInt(String? v) {
    if (v == null || v.trim().isEmpty) return 'Required';
    if (int.tryParse(v) == null) return 'Enter a whole number';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData.light(useMaterial3: true).copyWith(
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.purple,
          brightness: Brightness.light,
        ),
      ),
      child: Container(
        padding: EdgeInsets.fromLTRB(
          16,
          16,
          16,
          MediaQuery.of(context).viewInsets.bottom + 16,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white,
        ),

        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Add a session',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: AppColors.purple,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 16),

                SegmentedButton<TrackDistance>(
                  segments: const [
                    ButtonSegment(
                      value: TrackDistance.tenMeter,
                      label: Text('10m'),
                    ),
                    ButtonSegment(
                      value: TrackDistance.fiftyMeter,
                      label: Text('50m'),
                    ),
                  ],
                  selected: {_distance},
                  onSelectionChanged: (s) =>
                      setState(() => _distance = s.first),
                ),
                const SizedBox(height: 12),

                OutlinedButton.icon(
                  onPressed: _pickDateTime,
                  icon: const Icon(Icons.calendar_today),
                  label: Text(
                    '${_dateTime.day}/${_dateTime.month}/${_dateTime.year}  '
                    '${TimeOfDay.fromDateTime(_dateTime).format(context)}',
                  ),
                ),
                const SizedBox(height: 12),

                TextFormField(
                  controller: _durationCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Duration (minutes)',
                    border: OutlineInputBorder(),
                  ),
                  validator: _requiredInt,
                ),
                const SizedBox(height: 12),

                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _scoreCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                         decoration: const InputDecoration(
                          labelText: 'Max score',
                          border: OutlineInputBorder(),
                         ),
                        validator: (v) {
                          final value = double.tryParse(v ?? '');
                          if (value == null) return 'Enter a valid score';
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        controller: _maxScoreCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Max score',
                          border: OutlineInputBorder(),
                        ),
                        validator: (v) {
                          final base = _requiredInt(v);
                          if (base != null) return base;
                          final score = double.tryParse(_scoreCtrl.text);
                          if (score != null && score > int.parse(v!)) {
                            return 'Must be ≥ score';
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                TextFormField(
                  controller: _notesCtrl,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Notes (optional)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),

                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.purple,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: _saving ? null : _save,
                    child: _saving
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text('Save session'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
