import 'package:duck_catch_gm/game/components/duck.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import '../entities/duck/duck_factory.dart';
import '../systems/spawn_system.dart';
import '../systems/scoring_system.dart';
import '../game/components/timer_component.dart';
import '../game/game_config.dart';
import '../game/game_state.dart';
import '../audio/audio_manager.dart';

/// Main game class - orchestrates game systems and manages game state
class DuckGame extends FlameGame {
  // Game state
  GameState _gameState = GameState.playing;
  GameState get gameState => _gameState;
  
  // Systems
  late SpawnSystem _spawnSystem;
  late ScoringSystem _scoringSystem;
  late TimerComponent _timerComponent;
  
  // Audio
  final AudioManager _audioManager = AudioManager();
  
  // Factory
  late DuckFactory _duckFactory;
  
  // Public getters
  int get score => _scoringSystem.score;
  bool get isGameOver => _gameState == GameState.gameOver;

  @override
  Color backgroundColor() => Color(GameConfig.backgroundColorValue);

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    
    // Initialize audio
    await _audioManager.initialize();
    _audioManager.playMusic('sfx/background.mp3');
    
    // Initialize factory
    _duckFactory = DuckFactory();
    
    // Initialize systems
    _scoringSystem = ScoringSystem(
      onScoreChanged: (newScore) {
        // TODO: Update UI when score changes
        debugPrint('[DuckGame] Score updated: $newScore');
      },
    );
    add(_scoringSystem);
    
    _spawnSystem = SpawnSystem(
      duckFactory: _duckFactory,
      gameSize: size,
      onDuckCaught: _onDuckCaught,
    );
    add(_spawnSystem);
    
    // Initialize timer
    _timerComponent = TimerComponent(
      duration: GameConfig.gameDurationSeconds,
      onTimerEnd: _endGame,
    );
    add(_timerComponent);
    
    // Spawn initial ducks
    _spawnSystem.spawnInitialDucks();
    
    debugPrint('[DuckGame] Loaded successfully');
  }

  /// Called when a duck is caught
  void _onDuckCaught(int scoreValue) {
    if (_gameState != GameState.playing) return;
    
    _scoringSystem.addScore(scoreValue);
    _audioManager.playSfx('sfx/duck_catch.wav');
  }

  /// End the game
  void _endGame() {
    if (_gameState == GameState.gameOver) return;
    
    _gameState = GameState.gameOver;
    _spawnSystem.stopSpawning();
    
    // Remove all ducks
    children.whereType<Duck>().toList().forEach((duck) {
      duck.removeFromParent();
    });
    
    // Show game over overlay
    overlays.add('GameOver');
    
    // Play game over sound
    _audioManager.playSfx('sfx/game_over.wav');
    
    debugPrint('[DuckGame] Game Over - Final Score: $score');
  }

  /// Pause the game
  void pauseGame() {
    if (_gameState == GameState.playing) {
      _gameState = GameState.paused;
      _spawnSystem.stopSpawning();
      _audioManager.pauseMusic();
      debugPrint('[DuckGame] Paused');
    }
  }

  /// Resume the game
  void resumeGame() {
    if (_gameState == GameState.paused) {
      _gameState = GameState.playing;
      _spawnSystem.resumeSpawning();
      _audioManager.resumeMusic();
      debugPrint('[DuckGame] Resumed');
    }
  }

  /// Restart the game
  void restartGame() {
    _gameState = GameState.playing;
    _scoringSystem.resetScore();
    _spawnSystem.resumeSpawning();
    _timerComponent.resetTimer();
    _spawnSystem.spawnInitialDucks();
    debugPrint('[DuckGame] Restarted');
  }

  @override
  void onDetach() {
    // Pause music when game is detached
    if (_audioManager.isMusicEnabled) {
      _audioManager.pauseMusic();
    }
    super.onDetach();
  }

  @override
  void onAttach() {
    super.onAttach();
    // Resume music when game is attached back
    if (_audioManager.isMusicEnabled && _gameState == GameState.playing) {
      _audioManager.resumeMusic();
    }
  }
}
