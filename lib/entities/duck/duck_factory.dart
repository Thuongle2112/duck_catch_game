import 'package:flame/components.dart';
import 'dart:math';
import 'duck.dart';
import 'duck_rarity.dart';
import '../../utils/random_utils.dart';

/// Factory for creating Duck entities with proper configuration
class DuckFactory {
  final Random _random;

  DuckFactory({Random? random}) : _random = random ?? Random();

  /// Create a duck at the specified position with a random rarity
  Duck createRandomDuck({
    required Vector2 position,
    required void Function(int scoreValue) onCaught,
  }) {
    final rarity = _selectRandomRarity();
    return createDuck(
      position: position,
      rarity: rarity,
      onCaught: onCaught,
    );
  }

  /// Create a duck with a specific rarity
  Duck createDuck({
    required Vector2 position,
    required DuckRarity rarity,
    required void Function(int scoreValue) onCaught,
  }) {
    return Duck(
      position: position,
      rarity: rarity,
      onCaught: onCaught,
    );
  }

  /// Select a random rarity using weighted probability
  DuckRarity _selectRandomRarity() {
    return RandomUtils.weightedChoice(
      DuckRarity.values,
      (rarity) => rarity.spawnWeight,
      random: _random,
    );
  }
}
