

import 'package:duck_catch_gm/game/game_config.dart';

/// Rarity tiers for ducks
/// Higher rarity = more valuable, faster, and less common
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

  /// Get movement speed in pixels per second
  double get moveSpeed {
    switch (this) {
      case DuckRarity.common:
        return GameConfig.speedCommon;
      case DuckRarity.rare:
        return GameConfig.speedRare;
      case DuckRarity.epic:
        return GameConfig.speedEpic;
      case DuckRarity.legendary:
        return GameConfig.speedLegendary;
      case DuckRarity.flash:
        return GameConfig.speedFlash;
    }
  }

  /// Get score value when caught
  int get scoreValue {
    switch (this) {
      case DuckRarity.common:
        return GameConfig.scoreCommon;
      case DuckRarity.rare:
        return GameConfig.scoreRare;
      case DuckRarity.epic:
        return GameConfig.scoreEpic;
      case DuckRarity.legendary:
        return GameConfig.scoreLegendary;
      case DuckRarity.flash:
        return GameConfig.scoreFlash;
    }
  }

  /// Get spawn weight for weighted random selection
  int get spawnWeight {
    switch (this) {
      case DuckRarity.common:
        return GameConfig.weightCommon;
      case DuckRarity.rare:
        return GameConfig.weightRare;
      case DuckRarity.epic:
        return GameConfig.weightEpic;
      case DuckRarity.legendary:
        return GameConfig.weightLegendary;
      case DuckRarity.flash:
        return GameConfig.weightFlash;
    }
  }

  /// Get asset path for sprite sheet
  String get assetPath {
    switch (this) {
      case DuckRarity.common:
        return 'duck_run_common.png';
      case DuckRarity.rare:
        return 'duck_run_rare.png';
      case DuckRarity.epic:
        return 'duck_run_epic.png';
      case DuckRarity.legendary:
        return 'duck_run_legendary.png';
      case DuckRarity.flash:
        return 'duck_run_flash.png';
    }
  }
}
