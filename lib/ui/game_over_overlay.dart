import 'package:flutter/material.dart';

/// Game Over overlay widget that displays the final score and restart button
class GameOverOverlay extends StatelessWidget {
  final int score;
  final VoidCallback onRestart;

  const GameOverOverlay({
    super.key,
    required this.score,
    required this.onRestart,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black54,
      child: Center(
        child: Card(
          margin: const EdgeInsets.all(32),
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(32.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Game Over Title
                const Text(
                  '🦆 GAME OVER 🦆',
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Colors.orange,
                  ),
                  textAlign: TextAlign.center,
                ),
                
                const SizedBox(height: 24),
                
                // Score Display
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Colors.blue.shade200,
                      width: 2,
                    ),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'Final Score',
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '$score',
                        style: TextStyle(
                          fontSize: 64,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue.shade700,
                        ),
                      ),
                      Text(
                        score == 1 ? 'Duck Caught' : 'Ducks Caught',
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 32),
                
                // Restart Button
                ElevatedButton.icon(
                  onPressed: onRestart,
                  icon: const Icon(Icons.replay, size: 28),
                  label: const Text(
                    'PLAY AGAIN',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 4,
                  ),
                ),
                
                const SizedBox(height: 16),
                
                // Performance message
                Text(
                  _getPerformanceMessage(score),
                  style: TextStyle(
                    fontSize: 16,
                    fontStyle: FontStyle.italic,
                    color: Colors.grey.shade600,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Returns a performance message based on the score
  String _getPerformanceMessage(int score) {
    if (score >= 25) {
      return '🏆 Amazing! You\'re a duck catching master!';
    } else if (score >= 20) {
      return '⭐ Excellent! Great reflexes!';
    } else if (score >= 15) {
      return '👍 Well done! Keep practicing!';
    } else if (score >= 10) {
      return '😊 Good job! You\'re getting better!';
    } else if (score >= 5) {
      return '💪 Not bad! Try again!';
    } else {
      return '🎯 Keep trying! You\'ll get better!';
    }
  }
}
