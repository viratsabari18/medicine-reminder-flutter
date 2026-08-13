import 'package:medicine_reminder/domain/enums/occurrence_status.dart';

class StatusUtils {
  // Get status color
  static String getStatusColor(OccurrenceStatus status) {
    switch (status) {
      case OccurrenceStatus.pending:
        return '#FFA500'; // Orange
      case OccurrenceStatus.taken:
        return '#4CAF50'; // Green
      case OccurrenceStatus.skipped:
        return '#9E9E9E'; // Grey
      case OccurrenceStatus.missed:
        return '#F44336'; // Red
      case OccurrenceStatus.snoozed:
        return '#2196F3'; // Blue
    }
  }
  
  // Get status icon
  static String getStatusIcon(OccurrenceStatus status) {
    switch (status) {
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
  
  // Get status label
  static String getStatusLabel(OccurrenceStatus status) {
    switch (status) {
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
  
  // Get status description
  static String getStatusDescription(OccurrenceStatus status) {
    switch (status) {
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
  
  // Get status priority (for sorting)
  static int getStatusPriority(OccurrenceStatus status) {
    switch (status) {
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
  
  // Check if status is actionable
  static bool isActionable(OccurrenceStatus status) {
    return status == OccurrenceStatus.pending || 
           status == OccurrenceStatus.snoozed;
  }
  
  // Check if status is completed
  static bool isCompleted(OccurrenceStatus status) {
    return status == OccurrenceStatus.taken || 
           status == OccurrenceStatus.skipped || 
           status == OccurrenceStatus.missed;
  }
  
  // Get completion percentage for status
  static double getCompletionPercentage(OccurrenceStatus status) {
    switch (status) {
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
  
  // Get next status option
  static List<OccurrenceStatus> getNextStatusOptions() {
    return [
      OccurrenceStatus.taken,
      OccurrenceStatus.skipped,
      OccurrenceStatus.snoozed,
    ];
  }
  
  // Check if status transition is valid
  static bool isValidTransition(OccurrenceStatus from, OccurrenceStatus to) {
    if (from == to) return true;
    
    // Can't transition from completed statuses
    if (isCompleted(from)) return false;
    
    // Allowed transitions
    final validTransitions = {
      OccurrenceStatus.pending: [
        OccurrenceStatus.taken,
        OccurrenceStatus.skipped,
        OccurrenceStatus.missed,
        OccurrenceStatus.snoozed,
      ],
      OccurrenceStatus.snoozed: [
        OccurrenceStatus.taken,
        OccurrenceStatus.skipped,
        OccurrenceStatus.missed,
        OccurrenceStatus.snoozed,
      ],
    };
    
    return validTransitions[from]?.contains(to) ?? false;
  }
}