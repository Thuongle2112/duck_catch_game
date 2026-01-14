import 'package:flutter/material.dart';
import 'package:flame/game.dart';
import 'game/duck_game.dart';
import 'ui/game_over_overlay.dart';

void main() {
  runApp(const DuckCatchGameApp());
}

class DuckCatchGameApp extends StatelessWidget {
  const DuckCatchGameApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Duck Catch Game',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const GameScreen(),
    );
  }
}

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late DuckGame game;

  @override
  void initState() {
    super.initState();
    game = DuckGame();
  }

  void _restartGame() {
    setState(() {
      game = DuckGame();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GameWidget<DuckGame>(
        game: game,
        overlayBuilderMap: {
          'GameOver': (context, game) => GameOverOverlay(
            score: game.score,
            onRestart: _restartGame,
          ),
        },
      ),
    );
  }
}
