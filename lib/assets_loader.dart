import 'package:flame/game.dart';
import 'package:flame_audio/flame_audio.dart';

/// Centralized asset preloader
/// Loads all game assets at startup for smooth gameplay
class AssetsLoader {
  final FlameGame game;

  AssetsLoader(this.game);

  /// Load all game assets
  Future<void> loadAll() async {
    await Future.wait([
      _loadImages(),
      _loadAudio(),
    ]);
  }

  /// Load all image assets
  Future<void> _loadImages() async {
    final images = [
      // Duck sprites
      'duck_run_common.png',
      'duck_run_rare.png',
      'duck_run_epic.png',
      'duck_run_legendary.png',
      
      // Effects
      'hand_catch.png',
    ];

    await Future.wait(
      images.map((path) => game.images.load(path)),
    );
  }

  /// Load all audio assets
  Future<void> _loadAudio() async {
    await FlameAudio.audioCache.loadAll([
      'sfx/duck_catch.wav',
      'sfx/game_over.wav',
      'music/background.mp3',
    ]);
  }
}
