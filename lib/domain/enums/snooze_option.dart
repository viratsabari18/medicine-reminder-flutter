enum SnoozeOption {
  minutes5,
  minutes10,
  minutes15,
  minutes30;

  /// All available snooze options.
  static const List<SnoozeOption> all = [
    SnoozeOption.minutes5,
    SnoozeOption.minutes10,
    SnoozeOption.minutes15,
    SnoozeOption.minutes30,
  ];
}

extension SnoozeOptionExtension on SnoozeOption {
  /// Snooze duration in minutes.
  int get minutes {
    switch (this) {
      case SnoozeOption.minutes5:
        return 5;

      case SnoozeOption.minutes10:
        return 10;

      case SnoozeOption.minutes15:
        return 15;

      case SnoozeOption.minutes30:
        return 30;
    }
  }

  /// Display name.
  String get displayName {
    return '$minutes minutes';
  }

  /// Short display name.
  String get shortName {
    return '${minutes}m';
  }

  /// Snooze duration.
  Duration get duration {
    return Duration(minutes: minutes);
  }

  /// Convert minutes to SnoozeOption.
  static SnoozeOption fromMinutes(int minutes) {
    switch (minutes) {
      case 5:
        return SnoozeOption.minutes5;

      case 10:
        return SnoozeOption.minutes10;

      case 15:
        return SnoozeOption.minutes15;

      case 30:
        return SnoozeOption.minutes30;

      default:
        return SnoozeOption.minutes10;
    }
  }
}