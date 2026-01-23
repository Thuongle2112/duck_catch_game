import 'package:flutter/material.dart';
import '../../audio/audio_manager.dart';

/// Start Screen / Main Menu for Duck Catch Game
/// Displays game title, duck illustration, and start button
/// Game does NOT start until user taps START
class StartScreen extends StatefulWidget {
  final VoidCallback onStartPressed;

  const StartScreen({
    super.key,
    required this.onStartPressed,
  });

  @override
  State<StartScreen> createState() => _StartScreenState();
}

class _StartScreenState extends State<StartScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _bounceController;
  late Animation<double> _bounceAnimation;
  final AudioManager _audioManager = AudioManager();
  bool _isSoundEnabled = true;

  @override
  void initState() {
    super.initState();

    // Initialize and play background music
    _audioManager.initialize().then((_) {
      _audioManager.playMusic('sfx/background.mp3');
    });

    // Bouncing animation for duck emoji
    _bounceController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    )..repeat(reverse: true);

    _bounceAnimation = Tween<double>(
      begin: -10.0,
      end: 10.0,
    ).animate(CurvedAnimation(
      parent: _bounceController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _bounceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // Gradient background - sky to grass
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF87CEEB), // Sky blue
              Color(0xFF7EC8E3), // Light blue
              Color(0xFF98D8C8), // Turquoise
              Color(0xFF90EE90), // Light green
            ],
            stops: [0.0, 0.4, 0.7, 1.0],
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              // Main content - centered column
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // Game Title
                    _buildGameTitle(),

                    // Duck Character (animated)
                    _buildDuckCharacter(),

                    // Start Button
                    _buildStartButton(),
                  ],
                ),
              ),

              // Settings button - top right
              Positioned(
                top: 16,
                right: 16,
                child: _buildIconButton(
                  icon: Icons.settings,
                  onPressed: () {
                    // TODO: Show settings dialog
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Settings coming soon!'),
                        duration: Duration(seconds: 1),
                      ),
                    );
                  },
                ),
              ),

              // Sound button - top left
              Positioned(
                top: 16,
                left: 16,
                child: _buildIconButton(
                  icon: _isSoundEnabled ? Icons.volume_up : Icons.volume_off,
                  onPressed: () {
                    setState(() {
                      _isSoundEnabled = !_isSoundEnabled;
                    });
                    _audioManager.toggleMusic();
                    _audioManager.toggleSfx();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Game Title with shadow effect
  Widget _buildGameTitle() {
    return Column(
      children: [
        // Main title
        Text(
          'DUCK CATCH',
          style: TextStyle(
            fontSize: 56,
            fontWeight: FontWeight.w900,
            color: Colors.white,
            letterSpacing: 2,
            shadows: [
              Shadow(
                offset: const Offset(0, 4),
                blurRadius: 8,
                color: Colors.black.withOpacity(0.3),
              ),
              Shadow(
                offset: const Offset(0, 2),
                blurRadius: 4,
                color: Colors.blue.shade700.withOpacity(0.5),
              ),
            ],
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        // Subtitle
        Text(
          'Tap the ducks as fast as you can!',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.white.withOpacity(0.9),
            shadows: [
              Shadow(
                offset: const Offset(0, 2),
                blurRadius: 4,
                color: Colors.black.withOpacity(0.2),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Duck character with bouncing animation
  Widget _buildDuckCharacter() {
    return AnimatedBuilder(
      animation: _bounceAnimation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _bounceAnimation.value),
          child: child,
        );
      },
      child: Container(
        width: 180,
        height: 180,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.2),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: const Center(
          child: Text(
            '🦆',
            style: TextStyle(fontSize: 120),
          ),
        ),
      ),
    );
  }

  /// Large START button
  Widget _buildStartButton() {
    return GestureDetector(
      onTapDown: (_) => setState(() {}), // Visual feedback
      onTapUp: (_) {
        setState(() {});
        widget.onStartPressed();
      },
      onTapCancel: () => setState(() {}),
      child: Container(
        width: 220,
        height: 70,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [
              Color(0xFFFFA500), // Orange
              Color(0xFFFF8C00), // Dark orange
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          borderRadius: BorderRadius.circular(35),
          boxShadow: [
            BoxShadow(
              color: Colors.orange.shade700.withOpacity(0.4),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.play_arrow_rounded,
                color: Colors.white,
                size: 40,
              ),
              const SizedBox(width: 8),
              const Text(
                'START',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                  letterSpacing: 2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Icon button for settings and sound
  Widget _buildIconButton({
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(25),
        child: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.white.withOpacity(0.3),
              width: 2,
            ),
          ),
          child: Icon(
            icon,
            color: Colors.white,
            size: 28,
          ),
        ),
      ),
    );
  }
}
