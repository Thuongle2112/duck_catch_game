import 'dart:math';

/// Rarity tiers for duck skins
/// Higher rarity = more valuable + less common
enum DuckRarity {
  common,
  rare,
  epic,
  legendary,
  flash;

  /// Get display name for UI
  String get displayName {
    switch (this) {
      case DuckRarity.common:
        return 'Common';
      case DuckRarity.rare:
        return 'Rare';
      case DuckRarity.epic:
        return 'Epic';
      case DuckRarity.legendary:
        return 'Legendary';
      case DuckRarity.flash:
        return 'Flash';
    }
  }

  /// Get emoji for visual feedback
  String get emoji {
    switch (this) {
      case DuckRarity.common:
        return '🟢';
      case DuckRarity.rare:
        return '🔵';
      case DuckRarity.epic:
        return '🟣';
      case DuckRarity.legendary:
        return '🟡';
      case DuckRarity.flash:
        return '⚡';
    }
  }
}

/// Duck skin model containing asset path, rarity, and gameplay properties
class DuckSkin {
  final String assetPath;
  final DuckRarity rarity;
  final int scoreValue;
  final int spawnWeight;
  final double moveSpeed; // Movement speed in pixels per second

  const DuckSkin({
    required this.assetPath,
    required this.rarity,
    required this.scoreValue,
    required this.spawnWeight,
    required this.moveSpeed,
  });

  /// All available duck skins in the game
  static const List<DuckSkin> allSkins = [
    DuckSkin(
      assetPath: 'duck_run_common.png',
      rarity: DuckRarity.common,
      scoreValue: 1,
      spawnWeight: 60, // 60% spawn rate
      moveSpeed: 120.0, // Normal speed - easy to catch
    ),
    DuckSkin(
      assetPath: 'duck_run_rare.png',
      rarity: DuckRarity.rare,
      scoreValue: 2,
      spawnWeight: 25, // 25% spawn rate
      moveSpeed: 180.0, // Fast - challenging
    ),
    DuckSkin(
      assetPath: 'duck_run_epic.png',
      rarity: DuckRarity.epic,
      scoreValue: 3,
      spawnWeight: 10, // 10% spawn rate
      moveSpeed: 240.0, // Very fast - hard to catch
    ),
    DuckSkin(
      assetPath: 'duck_run_legendary.png',
      rarity: DuckRarity.legendary,
      scoreValue: 5,
      spawnWeight: 5, // 5% spawn rate
      moveSpeed: 500.0, // Ultra fast - extreme challenge
    ),
    DuckSkin(
      assetPath: 'duck_run_flash.png',
      rarity: DuckRarity.flash,
      scoreValue: 10,
      spawnWeight: 1, // 1% spawn rate
      moveSpeed: 800.0, // Lightning fast - nearly impossible to catch
    ),
  ];

  /// Select a random duck skin using weighted probability
  static DuckSkin selectRandom() {
    final random = Random();
    
    // Calculate total weight
    final totalWeight = allSkins.fold(0, (sum, skin) => sum + skin.spawnWeight);
    
    // Generate random number
    final randomValue = random.nextInt(totalWeight);
    
    // Select skin based on weight
    int currentWeight = 0;
    for (final skin in allSkins) {
      currentWeight += skin.spawnWeight;
      if (randomValue < currentWeight) {
        return skin;
      }
    }
    
    // Fallback to common (should never happen)
    return allSkins.first;
  }

  /// Get skin by rarity (useful for testing or special events)
  static DuckSkin getByRarity(DuckRarity rarity) {
    return allSkins.firstWhere((skin) => skin.rarity == rarity);
  }

  @override
  String toString() {
    return 'DuckSkin(rarity: ${rarity.displayName}, score: $scoreValue, speed: ${moveSpeed}px/s, weight: $spawnWeight)';
  }
}
