import 'package:flame/components.dart';
import 'package:flutter/widgets.dart';

/// System responsible for tracking and managing game score
class ScoringSystem extends Component {
  /// Current game score
  int _score = 0;
  
  /// Callback when score changes (for UI updates)
  final void Function(int newScore)? onScoreChanged;

  ScoringSystem({this.onScoreChanged});

  /// Get current score
  int get score => _score;

  /// Add points to the score
  void addScore(int points) {
    if (points <= 0) return;
    
    _score += points;
    onScoreChanged?.call(_score);
    
    debugPrint('[ScoringSystem] Score: $_score (+$points)');
  }

  /// Reset score to zero
  void resetScore() {
    _score = 0;
    onScoreChanged?.call(_score);
  }

  /// Set score to a specific value (useful for testing)
  void setScore(int value) {
    _score = value;
    onScoreChanged?.call(_score);
  }
}
