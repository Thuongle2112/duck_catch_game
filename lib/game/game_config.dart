/// Global game configuration and tuning values
/// All game-wide constants should be defined here for easy balancing
class GameConfig {
  // Prevent instantiation
  GameConfig._();

  // ============================================================
  // GAME TIMING
  // ============================================================
  
  /// Total game duration in seconds
  static const int gameDurationSeconds = 30;
  
  /// Interval between duck spawns in seconds
  static const double spawnInterval = 1.0;
  
  /// Initial number of ducks to spawn at game start
  static const int initialDuckCount = 3;

  // ============================================================
  // DUCK MOVEMENT SPEEDS (pixels per second)
  // ============================================================
  
  static const double speedCommon = 120.0;
  static const double speedRare = 220.0;
  static const double speedEpic = 320.0;
  static const double speedLegendary = 500.0;
  static const double speedFlash = 800.0;

  // ============================================================
  // DUCK SCORE VALUES
  // ============================================================
  
  static const int scoreCommon = 1;
  static const int scoreRare = 2;
  static const int scoreEpic = 3;
  static const int scoreLegendary = 5;
  static const int scoreFlash = 10;

  // ============================================================
  // DUCK SPAWN WEIGHTS (for weighted random selection)
  // ============================================================
  
  static const int weightCommon = 60;
  static const int weightRare = 25;
  static const int weightEpic = 10;
  static const int weightLegendary = 5;
  static const int weightFlash = 1;

  // ============================================================
  // DUCK ANIMATION
  // ============================================================
  
  /// Number of frames in duck sprite sheet
  static const int duckAnimationFrames = 4;
  
  /// Time per frame in duck animation (seconds)
  static const double duckAnimationStepTime = 0.1;

  // ============================================================
  // VISUAL EFFECTS
  // ============================================================
  
  /// Number of frames in hand catch effect sprite sheet
  static const int handCatchFrames = 3;
  
  /// Time per frame in hand catch animation (seconds)
  static const double handCatchStepTime = 0.1;
  
  /// Display size for hand catch effect
  static const double handCatchDisplaySize = 192.0;

  // ============================================================
  // SPAWN BOUNDARIES
  // ============================================================
  
  /// Margin from screen edges for duck spawning
  static const double spawnMargin = 50.0;
  
  /// Top offset to account for UI elements
  static const double spawnTopOffset = 100.0;

  // ============================================================
  // COLORS
  // ============================================================
  
  /// Background color (sky blue)
  static const int backgroundColorValue = 0xFF87CEEB;
}
