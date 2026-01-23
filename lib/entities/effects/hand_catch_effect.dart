import 'package:flame/components.dart';
import 'package:flame/game.dart';

/// Hand catching animation effect that plays when a duck is caught
/// 
/// Displays a sprite animation of a hand catching motion,
/// plays it once, and automatically removes itself from the game.
class HandCatchEffect extends SpriteAnimationComponent with HasGameRef<FlameGame> {
  /// Animation configuration
  static const int frameCount = 3;
  static const double animationDuration = 0.5;
  
  /// Timer to track when to remove the component
  double _elapsedTime = 0.0;

  HandCatchEffect({
    required Vector2 position,
  }) : super(
          position: position,
          size: Vector2.all(192.0),
          anchor: Anchor.center,
          priority: 100,
        );

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    
    try {
      // Load sprite sheet
      final spriteSheet = await gameRef.images.load('hand_catch.png');
      
      // Calculate frame dimensions
      final frameWidth = spriteSheet.width / frameCount;
      final frameHeight = spriteSheet.height.toDouble();
      
      // Update component size to match sprite dimensions
      size = Vector2(frameWidth, frameHeight);
      
      // Create sprites list for each frame
      final sprites = <Sprite>[];
      for (int i = 0; i < frameCount; i++) {
        sprites.add(Sprite(
          spriteSheet,
          srcPosition: Vector2(i * frameWidth, 0),
          srcSize: Vector2(frameWidth, frameHeight),
        ));
      }
      
      // Create non-looping animation
      animation = SpriteAnimation.spriteList(
        sprites,
        stepTime: animationDuration / frameCount,
        loop: false,
      );
    } catch (e) {
      removeFromParent();
    }
  }

  @override
  void update(double dt) {
    super.update(dt);
    
    _elapsedTime += dt;
    
    // Remove after animation completes
    if (_elapsedTime >= animationDuration + 0.1) {
      removeFromParent();
    }
  }
}