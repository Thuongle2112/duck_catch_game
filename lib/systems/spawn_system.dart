import 'package:flame/components.dart';
import 'dart:math';
import '../entities/duck/duck_factory.dart';
import '../game/game_config.dart';

/// System responsible for spawning ducks at regular intervals
/// Handles duck creation and positioning logic
class SpawnSystem extends Component {
  /// Factory for creating ducks
  final DuckFactory duckFactory;
  
  /// Reference to game size for boundary calculations
  final Vector2 gameSize;
  
  /// Callback when a duck is caught
  final void Function(int scoreValue) onDuckCaught;
  
  /// Random number generator
  final Random _random = Random();
  
  /// Timer for spawn interval
  double _spawnTimer = 0;
  
  /// Whether spawning is active
  bool isActive = true;

  SpawnSystem({
    required this.duckFactory,
    required this.gameSize,
    required this.onDuckCaught,
  });

  @override
  void update(double dt) {
    super.update(dt);
    
    if (!isActive) return;
    
    _spawnTimer += dt;
    
    if (_spawnTimer >= GameConfig.spawnInterval) {
      _spawnTimer = 0;
      spawnDuck();
    }
  }

  /// Spawn a duck at a random position
  void spawnDuck() {
    if (!isActive || parent == null) return;
    
    final duck = duckFactory.createRandomDuck(
      position: _getRandomSpawnPosition(),
      onCaught: onDuckCaught,
    );
    
    parent!.add(duck);
  }

  /// Spawn multiple ducks at once (used for game start)
  void spawnInitialDucks() {
    for (int i = 0; i < GameConfig.initialDuckCount; i++) {
      spawnDuck();
    }
  }

  /// Calculate a random spawn position within game bounds
  Vector2 _getRandomSpawnPosition() {
    final margin = GameConfig.spawnMargin;
    final topOffset = GameConfig.spawnTopOffset;
    
    final x = margin + _random.nextDouble() * (gameSize.x - margin * 2);
    final y = margin + topOffset + _random.nextDouble() * (gameSize.y - margin * 2 - topOffset);
    
    return Vector2(x, y);
  }

  /// Stop spawning new ducks
  void stopSpawning() {
    isActive = false;
  }

  /// Resume spawning ducks
  void resumeSpawning() {
    isActive = true;
  }
}
