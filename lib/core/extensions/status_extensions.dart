import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:medicine_reminder/domain/enums/occurrence_status.dart';

extension OccurrenceStatusExtensions on OccurrenceStatus {
  String get displayName {
    switch (this) {
      case OccurrenceStatus.pending:
        return 'Pending';
      case OccurrenceStatus.taken:
        return 'Taken';
      case OccurrenceStatus.skipped:
        return 'Skipped';
      case OccurrenceStatus.missed:
        return 'Missed';
      case OccurrenceStatus.snoozed:
        return 'Snoozed';
    }
  }

  String get shortDisplayName {
    switch (this) {
      case OccurrenceStatus.pending:
        return 'Pending';
      case OccurrenceStatus.taken:
        return '✓ Taken';
      case OccurrenceStatus.skipped:
        return 'Skipped';
      case OccurrenceStatus.missed:
        return '✗ Missed';
      case OccurrenceStatus.snoozed:
        return 'Snoozed';
    }
  }

  String get icon {
    switch (this) {
      case OccurrenceStatus.pending:
        return '⏳';
      case OccurrenceStatus.taken:
        return '✅';
      case OccurrenceStatus.skipped:
        return '⏭️';
      case OccurrenceStatus.missed:
        return '❌';
      case OccurrenceStatus.snoozed:
        return '⏰';
    }
  }

  Color get color {
    switch (this) {
      case OccurrenceStatus.pending:
        return Colors.orange;
      case OccurrenceStatus.taken:
        return Colors.green;
      case OccurrenceStatus.skipped:
        return Colors.grey;
      case OccurrenceStatus.missed:
        return Colors.red;
      case OccurrenceStatus.snoozed:
        return Colors.blue;
    }
  }

  Color get colorWithOpacity {
    return color.withValues(alpha: 0.2);
  }

  bool get isActionable =>
      this == OccurrenceStatus.pending ||
      this == OccurrenceStatus.snoozed;

  bool get isCompleted =>
      this == OccurrenceStatus.taken ||
      this == OccurrenceStatus.skipped ||
      this == OccurrenceStatus.missed;

  bool get isPending => this == OccurrenceStatus.pending;

  bool get isTaken => this == OccurrenceStatus.taken;

  bool get isSkipped => this == OccurrenceStatus.skipped;

  bool get isMissed => this == OccurrenceStatus.missed;

  bool get isSnoozed => this == OccurrenceStatus.snoozed;

  String get description {
    switch (this) {
      case OccurrenceStatus.pending:
        return 'Waiting to be taken';
      case OccurrenceStatus.taken:
        return 'Medicine has been taken';
      case OccurrenceStatus.skipped:
        return 'Skipped by user';
      case OccurrenceStatus.missed:
        return 'Missed - not taken on time';
      case OccurrenceStatus.snoozed:
        return 'Snoozed for later';
    }
  }

  int get priority {
    switch (this) {
      case OccurrenceStatus.missed:
        return 0;
      case OccurrenceStatus.pending:
        return 1;
      case OccurrenceStatus.snoozed:
        return 2;
      case OccurrenceStatus.taken:
        return 3;
      case OccurrenceStatus.skipped:
        return 4;
    }
  }

  double get completionPercentage {
    switch (this) {
      case OccurrenceStatus.taken:
        return 1.0;
      case OccurrenceStatus.skipped:
        return 0.8;
      case OccurrenceStatus.missed:
        return 0.0;
      case OccurrenceStatus.pending:
        return 0.0;
      case OccurrenceStatus.snoozed:
        return 0.3;
    }
  }
}