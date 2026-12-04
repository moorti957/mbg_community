// lib/features/training/training_program_details_screen.dart
//
// Training Program details. Reuses the existing, shared EventDetailsScreen
// (no duplicate UI) and feeds it the Training Programs data, so the design
// and behaviour are exactly what Training Programs opened before.

import 'package:flutter/material.dart';
import 'package:mbg_community/features/events/models/event_model.dart';
import 'package:mbg_community/features/events/screens/event_details_screen.dart';
import 'package:mbg_community/features/training/data/training_program_data.dart';

class TrainingProgramDetailsScreen extends StatelessWidget {
  const TrainingProgramDetailsScreen({super.key, this.event});

  /// Defaults to the current Training Program; pass another program later
  /// without touching TrainingScreen or EventDetailsScreen.
  final EventModel? event;

  @override
  Widget build(BuildContext context) {
    return EventDetailsScreen(event: event ?? trainingDetailsEvent);
  }
}
