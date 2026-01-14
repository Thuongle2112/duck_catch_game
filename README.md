# Duck Catch Game 🦆

A fun and addictive Flutter mini game built with the Flame engine. Test your reflexes by catching as many ducks as possible in 30 seconds!

## 🎮 Game Features

- **Tap-to-Catch Gameplay**: Tap on moving ducks to catch them
- **Animated Ducks**: 4-frame sprite animation for duck movement
- **Random Movement**: Ducks move randomly and bounce off screen edges
- **30-Second Challenge**: Race against time to catch as many ducks as possible
- **Score Tracking**: Real-time score updates
- **Game Over Screen**: View your final score with performance feedback
- **Responsive Design**: Works on all mobile screen sizes

## 📋 Requirements

- Flutter SDK (3.0.0 or higher)
- Dart SDK (3.0.0 or higher)
- iOS Simulator / Android Emulator or Physical Device

## 🚀 How to Run

1. **Navigate to the project directory:**
   ```bash
   cd duck_catch_game
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run the game:**
   ```bash
   flutter run
   ```

   For specific platforms:
   - iOS: `flutter run -d ios`
   - Android: `flutter run -d android`
   - Chrome: `flutter run -d chrome`

## 🎨 Assets Setup (Optional Enhancement)

Currently, the game uses programmatically generated placeholder graphics. To use custom assets:

1. **Add your duck sprite sheet** to `assets/images/duck_run.png`
   - Format: 1 row, 4 frames
   - Each frame: 64x64 pixels
   - Total image size: 256x64 pixels

2. **Add background image** (optional) to `assets/images/background.png`

3. **Add sound effects** (optional) to `assets/audio/`
   - `catch.mp3` - Sound when catching a duck
   - `game_over.mp3` - Sound when game ends

4. **Update the Duck component** to load real sprites:

   In `lib/game/components/duck.dart`, replace the `_createPlaceholderAnimation()` method:

   ```dart
   Future<SpriteAnimation> _createDuckAnimation() async {
     final spriteSheet = await gameRef.images.load('duck_run.png');
     
     return SpriteAnimation.fromFrameData(
       spriteSheet,
       SpriteAnimationData.sequenced(
         amount: 4,
         stepTime: 0.15,
         textureSize: Vector2.all(64),
       ),
     );
   }
   ```

## 🏗️ Project Structure

```
duck_catch_game/
├── lib/
│   ├── main.dart                          # App entry point
│   ├── game/
│   │   ├── duck_game.dart                 # Main game logic
│   │   └── components/
│   │       ├── duck.dart                  # Duck component with animation
│   │       └── timer_component.dart       # Countdown timer
│   └── ui/
│       └── game_over_overlay.dart         # Game over screen
├── assets/
│   ├── images/                            # Place images here
│   └── audio/                             # Place audio files here
└── pubspec.yaml                           # Dependencies
```

## 🎯 Gameplay Instructions

1. **Start**: The game starts immediately when launched
2. **Catch Ducks**: Tap on the yellow ducks to catch them
3. **Score Points**: Each duck caught = +1 point
4. **Watch the Timer**: You have 30 seconds to catch as many as possible
5. **Game Over**: When time runs out, see your final score
6. **Play Again**: Tap "PLAY AGAIN" to restart

## 🏆 Scoring Guide

- 25+ ducks: Amazing! You're a duck catching master! 🏆
- 20-24 ducks: Excellent! Great reflexes! ⭐
- 15-19 ducks: Well done! Keep practicing! 👍
- 10-14 ducks: Good job! You're getting better! 😊
- 5-9 ducks: Not bad! Try again! 💪
- 0-4 ducks: Keep trying! You'll get better! 🎯

## 🛠️ Technologies Used

- **Flutter**: Cross-platform UI framework
- **Flame**: 2D game engine for Flutter
- **Flame Audio**: Audio support (optional)

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  flame: ^1.18.0
  flame_audio: ^2.1.7
```

## 🎮 Game Mechanics

### Duck Behavior
- Spawns every 1 second at random positions
- Moves with random velocity (100 pixels/second)
- Bounces off screen boundaries
- Has 4-frame running animation
- Disappears when tapped

### Timer System
- 30-second countdown
- Changes color when running low:
  - White: > 10 seconds
  - Yellow: 5-10 seconds
  - Red: < 5 seconds

### Scoring System
- +1 point per duck caught
- Real-time score display
- Performance-based feedback on game over

## 🔧 Customization

You can easily customize the game by modifying these parameters in the source code:

- **Game Duration**: Change `duration: 30` in `duck_game.dart`
- **Spawn Rate**: Change `spawnInterval = 1.0` in `duck_game.dart`
- **Duck Speed**: Change `speed = 100.0` in `duck.dart`
- **Duck Size**: Change `duckSize = 64.0` in `duck.dart`
- **Background Color**: Change `backgroundColor()` in `duck_game.dart`

## 🐛 Troubleshooting

**Issue**: Game doesn't start
- **Solution**: Run `flutter clean` then `flutter pub get`

**Issue**: Performance issues
- **Solution**: Run in release mode: `flutter run --release`

**Issue**: Ducks not appearing
- **Solution**: Check if the spawn interval is appropriate for your device

## 📄 License

This project is open source and available for educational purposes.

## 👨‍💻 Development

Built with ❤️ using Flutter and Flame engine.

---

**Enjoy the game! Try to beat your high score! 🦆🎮**
