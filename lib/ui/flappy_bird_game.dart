import 'package:flame/game.dart';
import 'package:flame/input.dart';
import 'package:flutter/services.dart';
import 'package:flappy_bird_game/components/logo.dart';
import 'package:flutter/material.dart';
import '../components/background.dart';
import '../components/bird.dart';
import '../components/ground.dart';
import '../components/pipe_manager.dart';
import '../components/pipes.dart';
import '../components/score.dart';
import '../constants.dart';

class FlappyBirdGame extends FlameGame with TapDetector, HasCollisionDetection, KeyboardEvents {
  late Bird bird;
  late Background background;
  late Ground ground;
  late PipeManager pipeManager;
  late ScoreText scoreText;
  late Logo logo;

  @override
  Future<void> onLoad() async {
    background = Background();
    await add(background);

    bird = Bird();
    await add(bird);

    ground = Ground();
    await add(ground);

    logo = Logo();
    await add(logo);

    pipeManager = PipeManager();
    await add(pipeManager);

    scoreText = ScoreText();
    await add(scoreText);
  }

  @override
  void onTap() {
    bird.flap(); // tap par flap
  }

  // ✅ Keyboard events (new Flame API)
  @override
  KeyEventResult onKeyEvent(KeyEvent event, Set<LogicalKeyboardKey> keysPressed) {
    if (event is KeyDownEvent) {
      // SPACE se flap
      if (event.logicalKey == LogicalKeyboardKey.space) {
        bird.flap();
        return KeyEventResult.handled;
      }

      // ENTER se restart (agar game over hai)
      if (event.logicalKey == LogicalKeyboardKey.enter && isGameOver) {
        resetGame();
        return KeyEventResult.handled;
      }
    }
    return KeyEventResult.ignored;
  }

  // Score
  int score = 0;

  void incrementScore() {
    score += 1;
  }

  // Game Over
  bool isGameOver = false;

  void gameOver() {
    if (isGameOver) return;

    isGameOver = true;
    pauseEngine();

    showDialog(
      context: buildContext!,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.cyan,
        elevation: 4,
        contentPadding: EdgeInsets.only(top: 20),
        actionsPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 30),

        // title: const Text('Game Over'),
        // content: Text('Your Score is $score'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.asset('assets/images/game_over.jpg', height: 140))],
        ),
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Octo Score: $score',
                style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
              ),

              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  resetGame();
                },
                child: const Text(
                  'Restart',
                  style: TextStyle(color: Colors.red, fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void resetGame() {
    bird.position = Vector2(birdStartX, birdStartY);
    bird.velocity = 0;
    score = 0;
    isGameOver = false;

    children.whereType<Pipe>().forEach((pipe) => pipe.removeFromParent());

    resumeEngine();
  }
}
