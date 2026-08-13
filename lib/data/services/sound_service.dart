import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/services.dart';

class SoundService {
  // ===========================================================================
  // AVAILABLE SOUNDS
  // ===========================================================================

  static const List<SoundOption> availableSounds = [
    SoundOption(
      id: 'default',
      name: 'Default Alarm',
      assetPath: 'assets/sounds/default_alarm.mp3',
    ),
    SoundOption(
      id: 'alarm_1',
      name: 'Alarm 1',
      assetPath: 'assets/sounds/alarm_1.mp3',
    ),
    SoundOption(
      id: 'alarm_2',
      name: 'Alarm 2',
      assetPath: 'assets/sounds/alarm_2.mp3',
    ),
    SoundOption(
      id: 'alarm_3',
      name: 'Alarm 3',
      assetPath: 'assets/sounds/alarm_3.mp3',
    ),
    SoundOption(
      id: 'gentle',
      name: 'Gentle',
      assetPath: 'assets/sounds/gentle.mp3',
    ),
    SoundOption(
      id: 'melodic',
      name: 'Melodic',
      assetPath: 'assets/sounds/melodic.mp3',
    ),
    SoundOption(
      id: 'urgent',
      name: 'Urgent',
      assetPath: 'assets/sounds/urgent.mp3',
    ),
    SoundOption(
      id: 'calm',
      name: 'Calm',
      assetPath: 'assets/sounds/calm.mp3',
    ),
  ];

  // ===========================================================================
  // AUDIO PLAYER
  // ===========================================================================

  final AudioPlayer _audioPlayer = AudioPlayer();

  bool _isPlaying = false;

  String? _currentSoundId;

  // Store volume locally because AudioPlayer.getVolume()
  // is not available in your audioplayers version.
  double _currentVolume = 1.0;

  // ===========================================================================
  // CONSTRUCTOR
  // ===========================================================================

  SoundService() {
    _initAudioPlayer();
  }

  // ===========================================================================
  // INITIALIZE AUDIO PLAYER
  // ===========================================================================

  void _initAudioPlayer() {
    _audioPlayer.onPlayerComplete.listen((event) {
      _isPlaying = false;
      _currentSoundId = null;
    });
  }

  // ===========================================================================
  // PLAY SOUND
  // ===========================================================================

  Future<void> playSound(String soundId) async {
    try {
      // Stop currently playing sound.
      await stopSound();

      // Find requested sound.
      final SoundOption soundOption = availableSounds.firstWhere(
        (sound) => sound.id == soundId,
        orElse: () => availableSounds.first,
      );

      // Check whether asset exists.
      final bool exists = await soundExists(soundOption.id);

      if (!exists) {
        // Try default sound.
        if (soundOption.id != 'default') {
          await _playDefaultSound();
        }

        return;
      }

      _currentSoundId = soundOption.id;

      // Restore stored volume.
      await _audioPlayer.setVolume(_currentVolume);

      // Play sound.
      await _audioPlayer.play(
        AssetSource(soundOption.assetPath),
        mode: PlayerMode.lowLatency,
      );

      _isPlaying = true;
    } catch (e) {
      _isPlaying = false;
      _currentSoundId = null;

      // Fallback to default.
      if (soundId != 'default') {
        await _playDefaultSound();
      }
    }
  }

  // ===========================================================================
  // PLAY DEFAULT SOUND
  // ===========================================================================

  Future<void> _playDefaultSound() async {
    try {
      const SoundOption defaultSound = SoundOption(
        id: 'default',
        name: 'Default Alarm',
        assetPath: 'assets/sounds/default_alarm.mp3',
      );

      final bool exists = await soundExists(defaultSound.id);

      if (!exists) {
        _isPlaying = false;
        _currentSoundId = null;
        return;
      }

      _currentSoundId = defaultSound.id;

      await _audioPlayer.setVolume(_currentVolume);

      await _audioPlayer.play(
        AssetSource(defaultSound.assetPath),
        mode: PlayerMode.lowLatency,
      );

      _isPlaying = true;
    } catch (e) {
      _isPlaying = false;
      _currentSoundId = null;
    }
  }

  // ===========================================================================
  // STOP SOUND
  // ===========================================================================

  Future<void> stopSound() async {
    try {
      await _audioPlayer.stop();

      _isPlaying = false;
      _currentSoundId = null;
    } catch (e) {
      _isPlaying = false;
      _currentSoundId = null;
    }
  }

  // ===========================================================================
  // PAUSE SOUND
  // ===========================================================================

  Future<void> pauseSound() async {
    try {
      await _audioPlayer.pause();

      _isPlaying = false;
    } catch (e) {
      // Ignore error.
    }
  }

  // ===========================================================================
  // RESUME SOUND
  // ===========================================================================

  Future<void> resumeSound() async {
    try {
      await _audioPlayer.resume();

      _isPlaying = true;
    } catch (e) {
      // Ignore error.
    }
  }

  // ===========================================================================
  // PREVIEW SOUND
  // ===========================================================================

  Future<void> previewSound(
    String soundId, {
    Duration duration = const Duration(seconds: 5),
  }) async {
    await playSound(soundId);

    Future.delayed(duration, () {
      if (_isPlaying) {
        stopSound();
      }
    });
  }

  // ===========================================================================
  // STOP PREVIEW
  // ===========================================================================

  Future<void> stopPreview() async {
    await stopSound();
  }

  // ===========================================================================
  // SET VOLUME
  // ===========================================================================

  Future<void> setVolume(double volume) async {
    // Clamp between 0.0 and 1.0.
    _currentVolume = volume.clamp(0.0, 1.0);

    try {
      await _audioPlayer.setVolume(_currentVolume);
    } catch (e) {
      // Ignore error.
    }
  }

  // ===========================================================================
  // GET VOLUME
  // ===========================================================================

  Future<double> getVolume() async {
    // AudioPlayer.getVolume() does not exist in your version.
    // Return the locally stored value instead.
    return _currentVolume;
  }

  // ===========================================================================
  // GET VOLUME SYNCHRONOUSLY
  // ===========================================================================

  double get volume => _currentVolume;

  // ===========================================================================
  // STATUS
  // ===========================================================================

  bool get isPlaying => _isPlaying;

  String? get currentSoundId => _currentSoundId;

  // ===========================================================================
  // GET SOUND OPTION
  // ===========================================================================

  static SoundOption? getSoundOption(String id) {
    try {
      return availableSounds.firstWhere(
        (sound) => sound.id == id,
      );
    } catch (e) {
      return null;
    }
  }

  // ===========================================================================
  // GET SOUND NAME
  // ===========================================================================

  static String getSoundName(String id) {
    final SoundOption? option = getSoundOption(id);

    return option?.name ?? 'Default';
  }

  // ===========================================================================
  // CHECK SOUND EXISTS
  // ===========================================================================

  static Future<bool> soundExists(String soundId) async {
    try {
      final SoundOption? option = getSoundOption(soundId);

      if (option == null) {
        return false;
      }

      try {
        await rootBundle.load(option.assetPath);

        return true;
      } catch (e) {
        return false;
      }
    } catch (e) {
      return false;
    }
  }

  // ===========================================================================
  // DISPOSE
  // ===========================================================================

  Future<void> dispose() async {
    try {
      await _audioPlayer.dispose();

      _isPlaying = false;
      _currentSoundId = null;
    } catch (e) {
      // Ignore error.
    }
  }
}

// =============================================================================
// SOUND OPTION
// =============================================================================

class SoundOption {
  final String id;
  final String name;
  final String assetPath;

  const SoundOption({
    required this.id,
    required this.name,
    required this.assetPath,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    return other is SoundOption &&
        other.id == id &&
        other.name == name &&
        other.assetPath == assetPath;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      name,
      assetPath,
    );
  }
}