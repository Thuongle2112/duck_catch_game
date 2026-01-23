import 'package:flame_audio/flame_audio.dart';
import 'package:flutter/foundation.dart';

/// Centralized audio manager for game sounds and music
/// Handles sound effects, background music, and volume control
class AudioManager {
  // Singleton pattern
  static final AudioManager _instance = AudioManager._internal();
  factory AudioManager() => _instance;
  AudioManager._internal();

  /// Whether sound effects are enabled
  bool _sfxEnabled = true;
  
  /// Whether background music is enabled
  bool _musicEnabled = true;
  
  /// Current music volume (0.0 to 1.0)
  double _musicVolume = 0.5;
  
  /// Current SFX volume (0.0 to 1.0)
  double _sfxVolume = 0.7;

  // Getters
  bool get isSfxEnabled => _sfxEnabled;
  bool get isMusicEnabled => _musicEnabled;
  double get musicVolume => _musicVolume;
  double get sfxVolume => _sfxVolume;

  /// Initialize audio manager (preload audio files)
  Future<void> initialize() async {
    try {
      // Preload sound effects
      await FlameAudio.audioCache.loadAll([
        'sfx/duck_catch.wav',
        'sfx/game_over.wav',
        'sfx/background.mp3',
      ]);
      debugPrint('[AudioManager] Initialized successfully');
    } catch (e) {
      debugPrint('[AudioManager] Failed to initialize: $e');
    }
  }

  /// Play a sound effect
  Future<void> playSfx(String fileName) async {
    if (!_sfxEnabled) return;
    
    try {
      await FlameAudio.play(fileName, volume: _sfxVolume);
    } catch (e) {
      debugPrint('[AudioManager] Failed to play SFX $fileName: $e');
    }
  }

  /// Play background music (looping)
  Future<void> playMusic(String fileName) async {
    if (!_musicEnabled) return;
    
    try {
      await FlameAudio.bgm.play(fileName, volume: _musicVolume);
    } catch (e) {
      debugPrint('[AudioManager] Failed to play music $fileName: $e');
    }
  }

  /// Stop background music
  void stopMusic() {
    FlameAudio.bgm.stop();
  }

  /// Pause background music
  void pauseMusic() {
    FlameAudio.bgm.pause();
  }

  /// Resume background music
  void resumeMusic() {
    FlameAudio.bgm.resume();
  }

  /// Toggle sound effects on/off
  void toggleSfx() {
    _sfxEnabled = !_sfxEnabled;
    debugPrint('[AudioManager] SFX: ${_sfxEnabled ? "ON" : "OFF"}');
  }

  /// Toggle music on/off
  void toggleMusic() {
    _musicEnabled = !_musicEnabled;
    if (_musicEnabled) {
      resumeMusic();
    } else {
      pauseMusic();
    }
    debugPrint('[AudioManager] Music: ${_musicEnabled ? "ON" : "OFF"}');
  }

  /// Set music volume (0.0 to 1.0)
  void setMusicVolume(double volume) {
    _musicVolume = volume.clamp(0.0, 1.0);
    FlameAudio.bgm.audioPlayer.setVolume(_musicVolume);
  }

  /// Set SFX volume (0.0 to 1.0)
  void setSfxVolume(double volume) {
    _sfxVolume = volume.clamp(0.0, 1.0);
  }

  /// Dispose resources
  void dispose() {
    FlameAudio.bgm.dispose();
  }
}
