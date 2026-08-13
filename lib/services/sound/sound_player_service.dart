import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/services.dart';

class SoundPlayerService {
  static final SoundPlayerService _instance =
      SoundPlayerService._internal();

  factory SoundPlayerService() => _instance;

  SoundPlayerService._internal();

  final AudioPlayer _audioPlayer = AudioPlayer();

  bool _isPlaying = false;
  String? _currentSoundId;
  double _currentVolume = 1.0;
  bool _isInitialized = false;

  // Available sounds
  static const Map<String, String> availableSounds = {
    'default': 'assets/sounds/default_alarm.mp3',
    'alarm_1': 'assets/sounds/alarm_1.mp3',
    'alarm_2': 'assets/sounds/alarm_2.mp3',
    'alarm_3': 'assets/sounds/alarm_3.mp3',
    'gentle': 'assets/sounds/gentle.mp3',
    'melodic': 'assets/sounds/melodic.mp3',
    'urgent': 'assets/sounds/urgent.mp3',
    'calm': 'assets/sounds/calm.mp3',
  };

  static const List<String> soundNames = [
    'default',
    'alarm_1',
    'alarm_2',
    'alarm_3',
    'gentle',
    'melodic',
    'urgent',
    'calm',
  ];

  // Initialize audio player
  Future<void> initialize() async {
    if (_isInitialized) return;

    _audioPlayer.onPlayerComplete.listen((event) {
      _isPlaying = false;
      _currentSoundId = null;
    });

    _isInitialized = true;
  }

  // Play sound
  Future<bool> playSound(
    String soundId, {
    double volume = 1.0,
    bool loop = false,
  }) async {
    if (!_isInitialized) {
      await initialize();
    }

    try {
      // Stop currently playing sound
      if (_isPlaying) {
        await stopSound();
      }

      final soundPath = availableSounds[soundId];

      // If sound ID doesn't exist, use default
      if (soundPath == null) {
        return await _playDefaultSound(volume, loop);
      }

      // Check whether asset exists
      try {
        await rootBundle.load(soundPath);
      } catch (e) {
        return await _playDefaultSound(volume, loop);
      }

      _currentVolume = volume.clamp(0.0, 1.0);

      await _audioPlayer.setVolume(_currentVolume);

      // Set release mode BEFORE playing
      if (loop) {
        await _audioPlayer.setReleaseMode(ReleaseMode.loop);
      } else {
        await _audioPlayer.setReleaseMode(ReleaseMode.release);
      }

      await _audioPlayer.play(
        AssetSource(soundPath),
        mode: PlayerMode.lowLatency,
      );

      _isPlaying = true;
      _currentSoundId = soundId;

      return true;
    } catch (e) {
      _isPlaying = false;
      _currentSoundId = null;

      // Try default sound
      if (soundId != 'default') {
        return await _playDefaultSound(volume, loop);
      }

      return false;
    }
  }

  // Play default sound
  Future<bool> _playDefaultSound(
    double volume,
    bool loop,
  ) async {
    try {
      final defaultPath = availableSounds['default']!;

      _currentVolume = volume.clamp(0.0, 1.0);

      await _audioPlayer.setVolume(_currentVolume);

      // Set release mode BEFORE playing
      if (loop) {
        await _audioPlayer.setReleaseMode(ReleaseMode.loop);
      } else {
        await _audioPlayer.setReleaseMode(ReleaseMode.release);
      }

      await _audioPlayer.play(
        AssetSource(defaultPath),
        mode: PlayerMode.lowLatency,
      );

      _isPlaying = true;
      _currentSoundId = 'default';

      return true;
    } catch (e) {
      _isPlaying = false;
      _currentSoundId = null;

      return false;
    }
  }

  // Stop sound
  Future<void> stopSound() async {
    try {
      await _audioPlayer.stop();

      _isPlaying = false;
      _currentSoundId = null;
    } catch (e) {
      // Ignore error
    }
  }

  // Pause sound
  Future<void> pauseSound() async {
    try {
      await _audioPlayer.pause();

      _isPlaying = false;
    } catch (e) {
      // Ignore error
    }
  }

  // Resume sound
  Future<void> resumeSound() async {
    try {
      await _audioPlayer.resume();

      _isPlaying = true;
    } catch (e) {
      // Ignore error
    }
  }

  // Set volume
  Future<void> setVolume(double volume) async {
    _currentVolume = volume.clamp(0.0, 1.0);

    try {
      await _audioPlayer.setVolume(_currentVolume);
    } catch (e) {
      // Ignore error
    }
  }

  // Get current volume
  double get volume => _currentVolume;

  // Check if sound is playing
  bool get isPlaying => _isPlaying;

  // Get currently playing sound ID
  String? get currentSoundId => _currentSoundId;

  // Preview sound
  Future<void> previewSound(
    String soundId, {
    Duration duration = const Duration(seconds: 5),
  }) async {
    final success = await playSound(
      soundId,
      volume: 1.0,
      loop: false,
    );

    if (!success) {
      return;
    }

    Future.delayed(duration, () {
      if (_isPlaying) {
        stopSound();
      }
    });
  }

  // Get display name
  static String getSoundDisplayName(String soundId) {
    const names = {
      'default': 'Default Alarm',
      'alarm_1': 'Alarm 1',
      'alarm_2': 'Alarm 2',
      'alarm_3': 'Alarm 3',
      'gentle': 'Gentle',
      'melodic': 'Melodic',
      'urgent': 'Urgent',
      'calm': 'Calm',
    };

    return names[soundId] ?? 'Default';
  }

  // Check valid sound
  static bool isValidSound(String soundId) {
    return availableSounds.containsKey(soundId);
  }

  // Dispose player
  Future<void> dispose() async {
    try {
      await _audioPlayer.dispose();

      _isPlaying = false;
      _currentSoundId = null;
      _isInitialized = false;
    } catch (e) {
      // Ignore error
    }
  }
}