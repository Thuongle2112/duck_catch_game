import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flutter/foundation.dart';
import 'dart:ui';

/// Hand catching animation effect that plays when a duck is caught.
/// 
/// This component displays a sprite animation of a hand catching motion,
/// plays it once, and then automatically removes itself from the game.
class HandCatchEffect extends SpriteAnimationComponent with HasGameRef<FlameGame> {
  // Position where the hand effect should appear
  final Vector2 effectPosition;
  
  // Size will be set dynamically based on sprite sheet
  static const double frameSize = 64.0; // Fallback size for component bounds
  
  // Animation configuration
  static const int frameCount = 3;
  static const double animationDuration = 0.5; // Extended to 0.5s for better visibility
  
  // Track actual sprite dimensions
  late double actualSpriteWidth;
  late double actualSpriteHeight;
  
  // Timer to track when to remove the component
  double _elapsedTime = 0.0;
  bool _shouldRemove = false;

  HandCatchEffect({
    required this.effectPosition,
  }) : super(
          position: effectPosition,
          size: Vector2.all(frameSize),
          anchor: Anchor.center,
          priority: 100, // High priority to render above ducks
        ) {
    debugPrint('[HAND_DEBUG] 🏗️ Constructor called');
    debugPrint('[HAND_DEBUG]    Position: $effectPosition');
    debugPrint('[HAND_DEBUG]    Size: ${Vector2.all(frameSize)}');
    debugPrint('[HAND_DEBUG]    Anchor: ${Anchor.center}');
    debugPrint('[HAND_DEBUG]    Priority: 100');
    debugPrint('[HAND_DEBUG]    Timestamp: ${DateTime.now().toIso8601String()}');
  }

  @override
  Future<void> onLoad() async {
    debugPrint('[HAND_DEBUG] 📋 onLoad() START');
    debugPrint('[HAND_DEBUG]    Has parent: ${parent != null}');
    debugPrint('[HAND_DEBUG]    Parent type: ${parent.runtimeType}');
    debugPrint('[HAND_DEBUG]    isMounted: $isMounted');
    
    await super.onLoad();
    
    try {
      debugPrint('[HAND_DEBUG] 🔄 Loading animation...');
      // Load the sprite sheet and create animation
      animation = await _loadHandCatchAnimation();
      
      debugPrint('[HAND_DEBUG] ✅ Animation loaded successfully');
      debugPrint('[HAND_DEBUG]    Animation not null: ${animation != null}');
      debugPrint('[HAND_DEBUG]    Frame count: ${animation?.frames.length}');
      
      // Update component size to match actual sprite dimensions
      size = Vector2(actualSpriteWidth, actualSpriteHeight);
      debugPrint('[HAND_DEBUG]    Component size updated to: $size');
      
      // Set animation to play once (non-looping)
      animation!.loop = false;
      debugPrint('[HAND_DEBUG]    Loop set to: ${animation!.loop}');
      // debugPrint('[HAND_DEBUG]    Step time: ${animation!.stepTime}');
      
      debugPrint('[HAND_DEBUG] 📋 onLoad() COMPLETE');
      debugPrint('[HAND_DEBUG]    Final position: $position');
      debugPrint('[HAND_DEBUG]    Final size: $size');
      debugPrint('[HAND_DEBUG]    Final scale: $scale');
      debugPrint('[HAND_DEBUG]    isLoaded: $isLoaded');
    } catch (e, stackTrace) {
      debugPrint('[HAND_DEBUG] ❌ ERROR in onLoad(): $e');
      debugPrint('[HAND_DEBUG] ❌ Stack trace: $stackTrace');
      // Remove component if loading fails
      removeFromParent();
    }
  }
  
  @override
  void onMount() {
    super.onMount();
    debugPrint('[HAND_DEBUG] 🔗 onMount() called');
    debugPrint('[HAND_DEBUG]    isMounted: $isMounted');
    debugPrint('[HAND_DEBUG]    Parent: ${parent.runtimeType}');
    debugPrint('[HAND_DEBUG]    Game size: ${gameRef.size}');
    debugPrint('[HAND_DEBUG]    Position relative to game: $position');
    debugPrint('[HAND_DEBUG]    Is position in bounds: ${_isInBounds()}');
  }
  
  @override
  void onRemove() {
    debugPrint('[HAND_DEBUG] 🗑️ onRemove() called');
    debugPrint('[HAND_DEBUG]    Elapsed time: $_elapsedTime');
    debugPrint('[HAND_DEBUG]    Should remove flag: $_shouldRemove');
    super.onRemove();
  }
  
  bool _isInBounds() {
    final gameSize = gameRef.size;
    return position.x >= 0 && 
           position.x <= gameSize.x && 
           position.y >= 0 && 
           position.y <= gameSize.y;
  }

  /// Loads the hand catch sprite sheet and creates the animation
  Future<SpriteAnimation> _loadHandCatchAnimation() async {
    debugPrint('[HAND_DEBUG] 📥 _loadHandCatchAnimation() START');
    debugPrint('[HAND_DEBUG]    Asset path: hand_catch.png');
    
    // Load the sprite sheet image
    final spriteSheet = await gameRef.images.load('hand_catch.png');
    
    debugPrint('[HAND_DEBUG] 📏 Sprite sheet loaded!');
    debugPrint('[HAND_DEBUG]    Actual size: ${spriteSheet.width}x${spriteSheet.height}');
    debugPrint('[HAND_DEBUG]    Image not null: $spriteSheet');
    
    assert(spriteSheet.width > 0, 'Sprite sheet width is 0!');
    assert(spriteSheet.height > 0, 'Sprite sheet height is 0!');
    
    // AUTO-CALCULATE frame size from sprite sheet (1 row, 3 frames)
    final actualFrameWidth = spriteSheet.width / frameCount;
    final actualFrameHeight = spriteSheet.height.toDouble();
    
    // Store actual dimensions for component sizing
    actualSpriteWidth = actualFrameWidth;
    actualSpriteHeight = actualFrameHeight;
    
    debugPrint('[HAND_DEBUG] 📐 Calculated frame dimensions:');
    debugPrint('[HAND_DEBUG]    Frame width: $actualFrameWidth px');
    debugPrint('[HAND_DEBUG]    Frame height: $actualFrameHeight px');
    debugPrint('[HAND_DEBUG]    Total frames: $frameCount');
    
    // Create sprites list for each frame
    final sprites = <Sprite>[];
    
    debugPrint('[HAND_DEBUG] 🖼️ Extracting $frameCount frames...');
    // Extract each frame from the sprite sheet (1 row, 3 frames)
    for (int i = 0; i < frameCount; i++) {
      final srcX = i * actualFrameWidth;
      final srcY = 0.0;
      debugPrint('[HAND_DEBUG]    Frame $i: srcPos=($srcX, $srcY), srcSize=($actualFrameWidth, $actualFrameHeight)');
      
      final sprite = Sprite(
        spriteSheet,
        srcPosition: Vector2(srcX, srcY),
        srcSize: Vector2(actualFrameWidth, actualFrameHeight),
      );
      sprites.add(sprite);
      
      assert(sprite.image != null, 'Sprite $i image is null!');
    }
    
    debugPrint('[HAND_DEBUG]    Total sprites created: ${sprites.length}');
    assert(sprites.length == frameCount, 'Sprite count mismatch!');
    
    // Create animation with equal time per frame
    final stepTime = animationDuration / frameCount;
    debugPrint('[HAND_DEBUG] ⏱️ Creating animation');
    debugPrint('[HAND_DEBUG]    Total duration: ${animationDuration}s');
    debugPrint('[HAND_DEBUG]    Step time per frame: ${stepTime}s');
    debugPrint('[HAND_DEBUG]    Loop: false');
    
    final spriteAnimation = SpriteAnimation.spriteList(
      sprites,
      stepTime: stepTime,
      loop: false,
    );
    
    debugPrint('[HAND_DEBUG] 📥 _loadHandCatchAnimation() COMPLETE');
    return spriteAnimation;
  }
  
  int _renderCallCount = 0;
  
  @override
  void render(Canvas canvas) {
    _renderCallCount++;
    
    if (_renderCallCount == 1) {
      debugPrint('[HAND_DEBUG] 🎨 render() FIRST CALL');
      debugPrint('[HAND_DEBUG]    Position: $position');
      debugPrint('[HAND_DEBUG]    Size: $size');
      debugPrint('[HAND_DEBUG]    Scale: $scale');
      debugPrint('[HAND_DEBUG]    Anchor: $anchor');
      debugPrint('[HAND_DEBUG]    Priority: $priority');
      debugPrint('[HAND_DEBUG]    Has animation: ${animation != null}');
      if (animation != null) {
        debugPrint('[HAND_DEBUG]    Current frame index: ${animationTicker?.currentIndex}');
        debugPrint('[HAND_DEBUG]    Animation elapsed: ${animationTicker?.elapsed}');
      }
    }
    
    if (_renderCallCount % 30 == 0) {
      debugPrint('[HAND_DEBUG] 🎨 render() call #$_renderCallCount');
      if (animation != null && animationTicker != null) {
        debugPrint('[HAND_DEBUG]    Current frame: ${animationTicker!.currentIndex}');
        debugPrint('[HAND_DEBUG]    Elapsed: ${animationTicker!.elapsed}s');
      }
    }
    
    super.render(canvas);
    
    // DEBUG: Draw a colored rectangle to confirm component is rendering
    final debugPaint = Paint()
      ..color = const Color(0xFF00FF00) // Bright green
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;
    
    canvas.drawRect(
      Rect.fromCenter(
        center: Offset.zero,
        width: size.x,
        height: size.y,
      ),
      debugPaint,
    );
    
    // Draw a red circle at center
    final centerPaint = Paint()..color = const Color(0xFFFF0000);
    canvas.drawCircle(Offset.zero, 5, centerPaint);
  }

  int _updateCallCount = 0;
  
  @override
  void update(double dt) {
    super.update(dt);
    
    _updateCallCount++;
    
    if (_updateCallCount == 1) {
      debugPrint('[HAND_DEBUG] 🔄 update() FIRST CALL');
      debugPrint('[HAND_DEBUG]    dt: $dt');
      debugPrint('[HAND_DEBUG]    isMounted: $isMounted');
      debugPrint('[HAND_DEBUG]    isLoaded: $isLoaded');
    }
    
    // Track elapsed time since component was created
    _elapsedTime += dt;
    
    if (_updateCallCount % 30 == 0) {
      debugPrint('[HAND_DEBUG] 🔄 update() call #$_updateCallCount');
      debugPrint('[HAND_DEBUG]    Elapsed time: $_elapsedTime');
      debugPrint('[HAND_DEBUG]    Time until removal: ${animationDuration + 0.1 - _elapsedTime}');
    }
    
    // Remove component after animation duration + small buffer
    // This ensures the last frame is visible
    if (_elapsedTime >= animationDuration + 0.1 && !_shouldRemove) {
      _shouldRemove = true;
      debugPrint('[HAND_DEBUG] 🎬 Animation complete! Removing component...');
      debugPrint('[HAND_DEBUG]    Total elapsed: $_elapsedTime');
      debugPrint('[HAND_DEBUG]    Total updates: $_updateCallCount');
      debugPrint('[HAND_DEBUG]    Total renders: $_renderCallCount');
      removeFromParent();
    }
  }
}
