import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';

/// Timer component that counts down from a specified duration
class TimerComponent extends TextComponent with HasGameRef<FlameGame> {
  final int duration; // Duration in seconds
  final VoidCallback onTimerEnd;
  
  double elapsedTime = 0;
  
  TimerComponent({
    required this.duration,
    required this.onTimerEnd,
  }) : super(
          text: 'Time: $duration',
          position: Vector2(0, 20),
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
          anchor: Anchor.topCenter,
        );

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    // Position at top center using gameRef
    position = Vector2(gameRef.size.x / 2, 20);
  }

  @override
  void update(double dt) {
    super.update(dt);
    
    elapsedTime += dt;
    final remainingTime = (duration - elapsedTime).ceil();
    
    if (remainingTime <= 0) {
      text = 'Time: 0';
      onTimerEnd();
      removeFromParent();
    } else {
      text = 'Time: $remainingTime';
      
      // Change color when time is running out
      if (remainingTime <= 5) {
        textRenderer = TextPaint(
          style: const TextStyle(
            color: Colors.red,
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
        );
      } else if (remainingTime <= 10) {
        textRenderer = TextPaint(
          style: const TextStyle(
            color: Colors.yellow,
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
        );
      }
    }
  }

  /// Reset the timer to start from the beginning
  void resetTimer() {
    elapsedTime = 0;
    text = 'Time: $duration';
    
    // Reset color to white
    textRenderer = TextPaint(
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
    );
  }
}
