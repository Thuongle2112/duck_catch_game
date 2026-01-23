import 'dart:math';
import 'package:flame/components.dart';

/// Utility functions for random number generation and weighted selection
class RandomUtils {
  // Prevent instantiation
  RandomUtils._();

  /// Select a random item from a list using weighted probability
  /// 
  /// Example:
  /// ```dart
  /// final rarities = [DuckRarity.common, DuckRarity.rare];
  /// final selected = RandomUtils.weightedChoice(
  ///   rarities,
  ///   (r) => r.spawnWeight,
  /// );
  /// ```
  static T weightedChoice<T>(
    List<T> items,
    int Function(T) weightFunction, {
    Random? random,
  }) {
    final rng = random ?? Random();
    
    // Calculate total weight
    final totalWeight = items.fold(0, (sum, item) => sum + weightFunction(item));
    
    // Generate random value
    final randomValue = rng.nextInt(totalWeight);
    
    // Select item based on cumulative weight
    int cumulativeWeight = 0;
    for (final item in items) {
      cumulativeWeight += weightFunction(item);
      if (randomValue < cumulativeWeight) {
        return item;
      }
    }
    
    // Fallback (should never happen)
    return items.first;
  }

  /// Generate a random position within bounds
  static Vector2 randomPosition({
    required double minX,
    required double maxX,
    required double minY,
    required double maxY,
    Random? random,
  }) {
    final rng = random ?? Random();
    final x = minX + rng.nextDouble() * (maxX - minX);
    final y = minY + rng.nextDouble() * (maxY - minY);
    return Vector2(x, y);
  }

  /// Generate a random angle in radians
  static double randomAngle({Random? random}) {
    final rng = random ?? Random();
    return rng.nextDouble() * 2 * pi;
  }
}
