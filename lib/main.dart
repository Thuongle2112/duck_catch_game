import 'package:flutter/material.dart';
import 'package:flame/game.dart';
import 'game/duck_game.dart';
import 'ui/screens/start_screen.dart';
import 'ui/screens/game_over_screen.dart';

void main() {
  runApp(const DuckCatchApp());
}

class DuckCatchApp extends StatelessWidget {
  const DuckCatchApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Duck Catch',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const MenuScreen(),
    );
  }
}

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return StartScreen(
      onStartPressed: () {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const GameScreen()),
        );
      },
    );
  }
}

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> with WidgetsBindingObserver {
  late DuckGame game;

  @override
  void initState() {
    super.initState();
    game = DuckGame();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.paused) {
      // App minimized
      game.pauseGame();
    } else if (state == AppLifecycleState.resumed) {
      // App resumed
      if (!game.isGameOver) {
        game.resumeGame();
      }
    }
  }

  void _restartGame() {
    // Remove overlay first
    game.overlays.remove('GameOver');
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
          'GameOver': (overlayContext, game) => GameOverOverlay(
            score: game.score,
            onRestart: _restartGame,
            onBackToMenu: () {
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (context) => const MenuScreen()),
              );
            },
          ),
        },
      ),
    );
  }
}
