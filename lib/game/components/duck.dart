// dart
    import 'package:flame/components.dart';
    import 'package:flame/events.dart';
    import 'package:flame/game.dart';
    import 'package:flutter/material.dart';
    import 'dart:math';
    import 'hand_catch_effect.dart';
    import 'package:flutter/foundation.dart';
    import '../models/duck_skin.dart';

    /// Duck component with animation, movement, and tap detection
    /// Now supports multiple skins with different rarities and score values
    class Duck extends SpriteAnimationComponent with TapCallbacks, HasGameRef<FlameGame> {
      // Duck skin containing asset, rarity, and score value
      final DuckSkin skin;
      
      // Callback when duck is caught (now passes score value)
      final Function(int scoreValue) onCaught;

      // Movement properties
      late Vector2 velocity;
      late double speed; // Speed determined by rarity
      final Random random = Random();

      // Size of the duck
      static const double duckSize = 64.0;

      Duck({
        required Vector2 position,
        required this.skin,
        required this.onCaught,
      }) : super(
              position: position,
              size: Vector2.all(duckSize),
              anchor: Anchor.center,
            ) {
        // Set speed based on rarity
        speed = skin.moveSpeed;
        
        // Set random velocity direction
        final angle = random.nextDouble() * 2 * pi;
        velocity = Vector2(cos(angle), sin(angle)) * speed;
        
        // Debug log for spawn
        debugPrint('🦆 Spawned: ${skin.rarity.emoji} ${skin.rarity.displayName} | Speed: ${speed}px/s | Score: ${skin.scoreValue}');
      }

      @override
      Future<void> onLoad() async {
        await super.onLoad();

        // Load duck running animation from sprite sheet
        animation = await _loadDuckAnimation();
      }

      /// Loads the duck running animation from sprite sheet
      /// Uses the skin's asset path to load the correct variant
      Future<SpriteAnimation> _loadDuckAnimation() async {
        // Load the sprite sheet image from skin
        final spriteSheet = await gameRef.images.load(skin.assetPath);
        
        debugPrint('🦆 Loading duck: ${skin.rarity.displayName} (${skin.assetPath})');
        
        // Calculate frame dimensions (1 row, 4 frames)
        const frameCount = 4;
        final frameWidth = spriteSheet.width / frameCount;
        final frameHeight = spriteSheet.height.toDouble();
        
        // Create sprite list by extracting each frame
        final sprites = <Sprite>[];
        for (int i = 0; i < frameCount; i++) {
          final sprite = Sprite(
            spriteSheet,
            srcPosition: Vector2(i * frameWidth, 0), // Frames in horizontal row
            srcSize: Vector2(frameWidth, frameHeight),
          );
          sprites.add(sprite);
        }
        
        // Create looping animation with 0.1s per frame
        return SpriteAnimation.spriteList(
          sprites,
          stepTime: 0.1, // 100ms per frame
          loop: true,    // Continuous running animation
        );
      }

      @override
      void update(double dt) {
        super.update(dt);

        // Update position (frame-rate independent)
        position += velocity * dt;

        // Bounce off screen edges
        if (position.x <= duckSize / 2 || position.x >= gameRef.size.x - duckSize / 2) {
          velocity.x = -velocity.x;
          position.x = position.x.clamp(duckSize / 2, gameRef.size.x - duckSize / 2);
        }

        if (position.y <= duckSize / 2 + 100 || position.y >= gameRef.size.y - duckSize / 2) {
          velocity.y = -velocity.y;
          position.y = position.y.clamp(duckSize / 2 + 100, gameRef.size.y - duckSize / 2);
        }

        // Flip sprite based on direction (scale.x controls facing direction)
        // Negative velocity.x = moving left, positive = moving right
        if (velocity.x < 0) {
          scale.x = -1; // Face left
        } else if (velocity.x > 0) {
          scale.x = 1;  // Face right
        }
        
        // Speed does NOT change during lifetime - set at spawn only
      }

      @override
      void onTapDown(TapDownEvent event) {
        debugPrint('[HAND_DEBUG] ${skin.rarity.emoji} Rarity: ${skin.rarity.displayName}');
        debugPrint('[HAND_DEBUG] 💰 Score Value: ${skin.scoreValue}');
        debugPrint('[HAND_DEBUG] ========================================');
        debugPrint('[HAND_DEBUG] 📍 Duck Info:');
        debugPrint('[HAND_DEBUG]    Position: $position');
        debugPrint('[HAND_DEBUG]    Size: $size');
        debugPrint('[HAND_DEBUG]    Anchor: $anchor');
        debugPrint('[HAND_DEBUG]    Priority: $priority');
        debugPrint('[HAND_DEBUG]    isMounted: $isMounted');
        debugPrint('[HAND_DEBUG]    isLoaded: $isLoaded');
        
        debugPrint('[HAND_DEBUG] 🎮 Game Info:');
        debugPrint('[HAND_DEBUG]    Game size: ${gameRef.size}');
        debugPrint('[HAND_DEBUG]    Game children count BEFORE: ${gameRef.children.length}');
        debugPrint('[HAND_DEBUG]    Game type: ${gameRef.runtimeType}');
        
        // Duck was caught! Pass the score value
        debugPrint('[HAND_DEBUG] 📢 Calling onCaught(${skin.scoreValue})...');
        onCaught(skin.scoreValue);
        debugPrint('[HAND_DEBUG] ✅ onCaught() completed');
        
        // Spawn hand catch effect at the duck's position
        debugPrint('[HAND_DEBUG] 👋 Creating HandCatchEffect...');
        final duckPosClone = position.clone();
        debugPrint('[HAND_DEBUG]    Duck position (cloned): $duckPosClone');
        debugPrint('[HAND_DEBUG]    Position is valid: ${!duckPosClone.isNaN && !duckPosClone.isInfinite}');
        
        final handEffect = HandCatchEffect(
          effectPosition: duckPosClone,
        );
        debugPrint('[HAND_DEBUG] ✅ HandCatchEffect object created');
        debugPrint('[HAND_DEBUG]    HandEffect position: ${handEffect.position}');
        debugPrint('[HAND_DEBUG]    HandEffect size: ${handEffect.size}');
        debugPrint('[HAND_DEBUG]    HandEffect priority: ${handEffect.priority}');
        
        debugPrint('[HAND_DEBUG] 🔗 Adding HandCatchEffect to game...');
        try {
          gameRef.add(handEffect);
          debugPrint('[HAND_DEBUG] ✅ HandCatchEffect added to game successfully');
          debugPrint('[HAND_DEBUG]    Game children count AFTER: ${gameRef.children.length}');
        } catch (e, stackTrace) {
          debugPrint('[HAND_DEBUG] ❌ ERROR adding HandCatchEffect: $e');
          debugPrint('[HAND_DEBUG] ❌ Stack trace: $stackTrace');
        }
        
        // Remove the duck
        debugPrint('[HAND_DEBUG] 🗑️ Removing duck from game...');
        removeFromParent();
        debugPrint('[HAND_DEBUG] ✅ Duck removed');
        debugPrint('[HAND_DEBUG] ========================================');
      }
    }