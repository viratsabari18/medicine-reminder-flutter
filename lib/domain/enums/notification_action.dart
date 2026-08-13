enum NotificationAction {
  taken,
  snooze,
  skip,
  dismiss,
}

extension NotificationActionExtension on NotificationAction {
  String get value {
    switch (this) {
      case NotificationAction.taken:
        return 'TAKEN';
      case NotificationAction.snooze:
        return 'SNOOZE';
      case NotificationAction.skip:
        return 'SKIP';
      case NotificationAction.dismiss:
        return 'DISMISS';
    }
  }

  String get displayName {
    switch (this) {
      case NotificationAction.taken:
        return '✓ Taken';
      case NotificationAction.snooze:
        return 'Snooze';
      case NotificationAction.skip:
        return 'Skip';
      case NotificationAction.dismiss:
        return 'Dismiss';
    }
  }

  String get icon {
    switch (this) {
      case NotificationAction.taken:
        return '✅';
      case NotificationAction.snooze:
        return '⏰';
      case NotificationAction.skip:
        return '⏭️';
      case NotificationAction.dismiss:
        return '❌';
    }
  }

  static NotificationAction fromValue(String value) {
    switch (value) {
      case 'TAKEN':
        return NotificationAction.taken;
      case 'SNOOZE':
        return NotificationAction.snooze;
      case 'SKIP':
        return NotificationAction.skip;
      case 'DISMISS':
        return NotificationAction.dismiss;
      default:
        return NotificationAction.dismiss;
    }
  }
}