import 'package:flame/game.dart';
import 'package:flame/components.dart' hide TimerComponent;
import 'package:flutter/material.dart';
import 'dart:math';
import 'components/duck.dart';
import 'components/timer_component.dart';

/// Main game class that manages the Duck Catch Game
class DuckGame extends FlameGame {
  // Game state
  int score = 0;
  bool isGameOver = false;
  
  // Spawn control
  double spawnTimer = 0;
  final double spawnInterval = 1.0; // Spawn duck every 1 second
  
  // Components
  late TimerComponent timerComponent;
  late TextComponent scoreText;
  final Random random = Random();

  @override
  Color backgroundColor() => const Color(0xFF87CEEB); // Sky blue background

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    
    // Add score display
    scoreText = TextComponent(
      text: 'Score: $score',
      position: Vector2(20, 20),
      textRenderer: TextPaint(
        style: const TextStyle(
          color: Colors.white,
          fontSize: 32,
          fontWeight: FontWeight.bold,
          shadows: [
            Shadow(
              offset: Offset(2, 2),
              blurRadius: 3,
              color: Colors.black45,
            ),
          ],
        ),
      ),
    );
    add(scoreText);
    
    // Add timer component
    timerComponent = TimerComponent(
      duration: 30, // 30 seconds game duration
      onTimerEnd: _endGame,
    );
    add(timerComponent);
    
    // Spawn initial ducks
    for (int i = 0; i < 3; i++) {
      _spawnDuck();
    }
  }

  @override
  void update(double dt) {
    super.update(dt);
    
    if (isGameOver) return;
    
    // Spawn new ducks periodically
    spawnTimer += dt;
    if (spawnTimer >= spawnInterval) {
      spawnTimer = 0;
      _spawnDuck();
    }
  }

  /// Spawns a new duck at a random position
  void _spawnDuck() {
    if (isGameOver) return;
    
    final duck = Duck(
      position: _getRandomSpawnPosition(),
      onCaught: _onDuckCaught,
    );
    add(duck);
  }

  /// Returns a random position within game bounds
  Vector2 _getRandomSpawnPosition() {
    final margin = 50.0;
    final x = margin + random.nextDouble() * (size.x - margin * 2);
    final y = margin + 100 + random.nextDouble() * (size.y - margin * 2 - 100);
    return Vector2(x, y);
  }

  /// Called when a duck is caught
  void _onDuckCaught() {
    if (!isGameOver) {
      score++;
      scoreText.text = 'Score: $score';
    }
  }

  /// Ends the game and shows Game Over overlay
  void _endGame() {
    isGameOver = true;
    
    // Remove all ducks
    children.whereType<Duck>().toList().forEach((duck) {
      duck.removeFromParent();
    });
    
    // Show game over overlay
    overlays.add('GameOver');
  }
}
