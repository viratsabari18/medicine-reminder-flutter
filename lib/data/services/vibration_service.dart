import 'package:vibration/vibration.dart';

class VibrationService {
  bool _isVibrating = false;
  bool _hasVibrator = false;
  bool _hasAmplitudeControl = false;
  bool _initialized = false;

  // ===========================================================================
  // VIBRATION PATTERNS
  // ===========================================================================

  static const List<int> patternDefault = [
    0,
    500,
    250,
    500,
  ];

  static const List<int> patternShort = [
    0,
    300,
    150,
    300,
  ];

  static const List<int> patternLong = [
    0,
    1000,
    500,
    1000,
  ];

  static const List<int> patternDouble = [
    0,
    500,
    200,
    500,
    200,
    500,
  ];

  static const List<int> patternTriple = [
    0,
    300,
    150,
    300,
    150,
    300,
    150,
    300,
  ];

  static const List<int> patternPulse = [
    0,
    200,
    100,
    200,
    100,
    200,
  ];

  static const List<int> patternAlert = [
    0,
    1000,
    500,
    1000,
    500,
    1000,
  ];

  // ===========================================================================
  // CONSTRUCTOR
  // ===========================================================================

  VibrationService() {
    _initialize();
  }

  // ===========================================================================
  // INITIALIZE
  // ===========================================================================

  Future<void> _initialize() async {
    if (_initialized) {
      return;
    }

    try {
      // Check whether device has a vibrator.
      _hasVibrator = (await Vibration.hasVibrator())!;

      // Check whether device supports amplitude control.
      _hasAmplitudeControl =
          (await Vibration.hasAmplitudeControl())!;

      _initialized = true;
    } catch (e) {
      _hasVibrator = false;
      _hasAmplitudeControl = false;
      _initialized = true;
    }
  }

  // ===========================================================================
  // VIBRATE
  // ===========================================================================

  Future<void> vibrate({
    Duration? duration,
    List<int>? pattern,
    int? amplitude,
    bool useDefaultPattern = false,
  }) async {
    if (!_initialized) {
      await _initialize();
    }

    if (!_hasVibrator) {
      return;
    }

    try {
      // Stop existing vibration.
      await cancel();

      // -----------------------------------------------------------------------
      // Custom pattern
      // -----------------------------------------------------------------------

      if (pattern != null) {
        if (amplitude != null && _hasAmplitudeControl) {
          final safeAmplitude = amplitude.clamp(1, 255);

          await Vibration.vibrate(
            pattern: pattern,
            amplitude: safeAmplitude,
          );
        } else {
          await Vibration.vibrate(
            pattern: pattern,
          );
        }

        _isVibrating = true;

        _scheduleStopAfterPattern(pattern);

        return;
      }

      // -----------------------------------------------------------------------
      // Fixed duration
      // -----------------------------------------------------------------------

      if (duration != null) {
        if (amplitude != null && _hasAmplitudeControl) {
          final safeAmplitude = amplitude.clamp(1, 255);

          await Vibration.vibrate(
            duration: duration.inMilliseconds,
            amplitude: safeAmplitude,
          );
        } else {
          await Vibration.vibrate(
            duration: duration.inMilliseconds,
          );
        }

        _isVibrating = true;

        Future.delayed(
          duration + const Duration(milliseconds: 100),
          () {
            _isVibrating = false;
          },
        );

        return;
      }

      // -----------------------------------------------------------------------
      // Default pattern
      // -----------------------------------------------------------------------

      if (useDefaultPattern) {
        await Vibration.vibrate(
          pattern: patternDefault,
        );

        _isVibrating = true;

        _scheduleStopAfterPattern(
          patternDefault,
        );

        return;
      }

      // -----------------------------------------------------------------------
      // Default vibration
      // -----------------------------------------------------------------------

      await Vibration.vibrate();

      _isVibrating = true;

      Future.delayed(
        const Duration(milliseconds: 600),
        () {
          _isVibrating = false;
        },
      );
    } catch (e) {
      _isVibrating = false;
    }
  }

  // ===========================================================================
  // AUTO STOP PATTERN
  // ===========================================================================

  void _scheduleStopAfterPattern(
    List<int> pattern,
  ) {
    if (pattern.isEmpty) {
      return;
    }

    final int totalDuration = pattern.fold(
      0,
      (sum, value) => sum + value,
    );

    Future.delayed(
      Duration(milliseconds: totalDuration + 100),
      () {
        _isVibrating = false;
      },
    );
  }

  // ===========================================================================
  // VIBRATE WITH PATTERN ENUM
  // ===========================================================================

  Future<void> vibrateWithPattern(
    VibrationPattern pattern,
  ) async {
    final List<int> patternList =
        _getPatternList(pattern);

    await vibrate(
      pattern: patternList,
    );
  }

  // ===========================================================================
  // DEFAULT
  // ===========================================================================

  Future<void> vibrateDefault() async {
    await vibrate(
      useDefaultPattern: true,
    );
  }

  // ===========================================================================
  // SHORT
  // ===========================================================================

  Future<void> vibrateShort() async {
    await vibrate(
      pattern: patternShort,
    );
  }

  // ===========================================================================
  // LONG
  // ===========================================================================

  Future<void> vibrateLong() async {
    await vibrate(
      pattern: patternLong,
    );
  }

  // ===========================================================================
  // DOUBLE
  // ===========================================================================

  Future<void> vibrateDouble() async {
    await vibrate(
      pattern: patternDouble,
    );
  }

  // ===========================================================================
  // TRIPLE
  // ===========================================================================

  Future<void> vibrateTriple() async {
    await vibrate(
      pattern: patternTriple,
    );
  }

  // ===========================================================================
  // ALERT
  // ===========================================================================

  Future<void> vibrateAlert() async {
    await vibrate(
      pattern: patternAlert,
    );
  }

  // ===========================================================================
  // PULSE
  // ===========================================================================

  Future<void> vibratePulse() async {
    await vibrate(
      pattern: patternPulse,
    );
  }

  // ===========================================================================
  // NOTIFICATION
  // ===========================================================================

  Future<void> vibrateForNotification() async {
    await vibrate(
      pattern: patternDouble,
    );
  }

  // ===========================================================================
  // REMINDER
  // ===========================================================================

  Future<void> vibrateForReminder() async {
    await vibrate(
      pattern: patternPulse,
    );
  }

  // ===========================================================================
  // ALARM
  // ===========================================================================

  Future<void> vibrateForAlarm() async {
    await vibrate(
      pattern: patternAlert,
    );
  }

  // ===========================================================================
  // CANCEL
  // ===========================================================================

  Future<void> cancel() async {
    try {
      if (_isVibrating) {
        await Vibration.cancel();
      }

      _isVibrating = false;
    } catch (e) {
      _isVibrating = false;
    }
  }

  // ===========================================================================
  // GETTERS
  // ===========================================================================

  bool get isVibrating => _isVibrating;

  bool get hasVibrator => _hasVibrator;

  bool get hasAmplitudeControl =>
      _hasAmplitudeControl;

  // Kept for compatibility with existing code.
  // Custom patterns are supported through Vibration.vibrate(pattern: ...).
  bool get hasCustomVibration => _hasVibrator;

  bool get isAvailable =>
      _hasVibrator && _initialized;

  // ===========================================================================
  // CHECK VIBRATION SUPPORT
  // ===========================================================================

  static Future<bool?> isVibrationSupported() async {
    try {
      return await Vibration.hasVibrator();
    } catch (e) {
      return false;
    }
  }

  // ===========================================================================
  // GET PATTERN
  // ===========================================================================

  List<int> _getPatternList(
    VibrationPattern pattern,
  ) {
    switch (pattern) {
      case VibrationPattern.default_:
        return patternDefault;

      case VibrationPattern.short:
        return patternShort;

      case VibrationPattern.long:
        return patternLong;

      case VibrationPattern.double_:
        return patternDouble;

      case VibrationPattern.triple:
        return patternTriple;

      case VibrationPattern.pulse:
        return patternPulse;

      case VibrationPattern.alert:
        return patternAlert;
    }
  }

  // ===========================================================================
  // DISPOSE
  // ===========================================================================

  Future<void> dispose() async {
    await cancel();
  }
}

// =============================================================================
// VIBRATION PATTERN ENUM
// =============================================================================

enum VibrationPattern {
  default_,
  short,
  long,
  double_,
  triple,
  pulse,
  alert,
}

// =============================================================================
// VIBRATION PATTERN EXTENSION
// =============================================================================

extension VibrationPatternExtension
    on VibrationPattern {
  String get name {
    switch (this) {
      case VibrationPattern.default_:
        return 'Default';

      case VibrationPattern.short:
        return 'Short';

      case VibrationPattern.long:
        return 'Long';

      case VibrationPattern.double_:
        return 'Double';

      case VibrationPattern.triple:
        return 'Triple';

      case VibrationPattern.pulse:
        return 'Pulse';

      case VibrationPattern.alert:
        return 'Alert';
    }
  }

  List<int> get pattern {
    switch (this) {
      case VibrationPattern.default_:
        return VibrationService.patternDefault;

      case VibrationPattern.short:
        return VibrationService.patternShort;

      case VibrationPattern.long:
        return VibrationService.patternLong;

      case VibrationPattern.double_:
        return VibrationService.patternDouble;

      case VibrationPattern.triple:
        return VibrationService.patternTriple;

      case VibrationPattern.pulse:
        return VibrationService.patternPulse;

      case VibrationPattern.alert:
        return VibrationService.patternAlert;
    }
  }
}