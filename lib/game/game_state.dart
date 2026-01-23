/// Represents the current state of the game
enum GameState {
  /// Showing start menu / main menu
  menu,
  
  /// Game is actively being played
  playing,
  
  /// Game is paused
  paused,
  
  /// Game has ended (time up or player quit)
  gameOver,
}

/// Extension methods for GameState
extension GameStateExtensions on GameState {
  /// Check if game is in an active playing state
  bool get isPlaying => this == GameState.playing;
  
  /// Check if game logic should be paused
  bool get shouldPauseGameLogic => this == GameState.paused || 
                                    this == GameState.gameOver ||
                                    this == GameState.menu;
  
  /// Check if player can interact with game entities
  bool get canInteract => this == GameState.playing;
}
