import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';
import 'dart:math';
import '../../game/duck_game.dart';
import 'duck_rarity.dart';
import '../effects/hand_catch_effect.dart';
import '../../game/game_config.dart';

/// Duck entity - represents a catchable duck in the game
class Duck extends SpriteAnimationComponent with TapCallbacks, HasGameRef<DuckGame> {
  /// Rarity of this duck instance
  final DuckRarity rarity;
  
  /// Callback when duck is caught
  final void Function(int scoreValue) onCaught;
  
  /// Movement velocity
  Vector2 velocity = Vector2.zero();
  
  /// Movement speed (pixels per second)
  late double speed;
  
  /// Whether duck has been caught (prevents double-tap)
  bool isCaught = false;

  Duck({
    required Vector2 position,
    required this.rarity,
    required this.onCaught,
  }) : super(position: position, size: Vector2(64, 64)) {
    speed = rarity.moveSpeed;
    anchor = Anchor.center;
  }

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    
    // Load sprite animation for this rarity
    final spriteSheet = await gameRef.images.load(rarity.assetPath);
    
    // Calculate frame dimensions
    final frameWidth = spriteSheet.width / GameConfig.duckAnimationFrames;
    final frameHeight = spriteSheet.height.toDouble();
    
    // Create animation
    final animationData = SpriteAnimationData.sequenced(
      amount: GameConfig.duckAnimationFrames,
      stepTime: GameConfig.duckAnimationStepTime,
      textureSize: Vector2(frameWidth, frameHeight),
    );
    
    animation = SpriteAnimation.fromFrameData(
      spriteSheet,
      animationData,
    );
    
    // Initialize random movement direction
    _initializeMovement();
    
    debugPrint('[Duck] Spawned: $rarity (${rarity.emoji}) | Speed: $speed px/s | Score: ${rarity.scoreValue}');
  }

  /// Initialize random movement direction
  void _initializeMovement() {
    final random = Random();
    final angle = random.nextDouble() * 2 * pi;
    velocity = Vector2(cos(angle), sin(angle)) * speed;
  }

  @override
  void update(double dt) {
    super.update(dt);
    
    if (isCaught) return;
    
    // Update position based on velocity
    position += velocity * dt;
    
    // Flip sprite based on movement direction
    scale.x = velocity.x < 0 ? -1 : 1;
    
    // Bounce off screen edges
    _handleScreenBounds();
  }

  /// Handle collision with screen boundaries
  void _handleScreenBounds() {
    final bounds = gameRef.size;
    
    // Left/right boundaries
    if (position.x <= 0 || position.x >= bounds.x) {
      velocity.x *= -1;
      position.x = position.x.clamp(0, bounds.x);
    }
    
    // Top/bottom boundaries
    if (position.y <= 0 || position.y >= bounds.y) {
      velocity.y *= -1;
      position.y = position.y.clamp(0, bounds.y);
    }
  }

  @override
  void onTapDown(TapDownEvent event) {
    if (isCaught) return;
    
    isCaught = true;
    
    // Trigger catch effect
    final effect = HandCatchEffect(
      // effectPosition: position.clone(),
      position: position.clone(),
    );
    gameRef.add(effect);
    
    // Notify game of catch
    onCaught(rarity.scoreValue);
    
    // Remove duck from game
    removeFromParent();
  }
}
