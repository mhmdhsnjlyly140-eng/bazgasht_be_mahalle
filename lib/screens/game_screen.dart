import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flame/game.dart';
import '../game/my_game.dart';
import '../ui/hud.dart';
import 'story_result_screen.dart';

class GameScreen extends StatefulWidget {
  final String areaImage;
  final bool isStoryMode;

  const GameScreen({
    super.key,
    this.areaImage = 'area_square.png',
    this.isStoryMode = false,
  });

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late MyGame game;
  Timer? _storyTimer;

  @override
  void initState() {
    super.initState();
    game = MyGame(
      areaImage: widget.areaImage,
      isStoryMode: widget.isStoryMode,
    );

    if (widget.isStoryMode) {
      _storyTimer = Timer.periodic(
        const Duration(milliseconds: 500),
        (timer) {
          if (game.storyBattleEnded && mounted) {
            timer.cancel();
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (_) => StoryResultScreen(win: game.storyWin),
              ),
            );
          }
        },
      );
    }
  }

  @override
  void dispose() {
    _storyTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          GameWidget(game: game),
          Hud(game: game),
          Positioned(
            top: 16,
            right: 16,
            child: GestureDetector(
              onTap: () {
                game.togglePause();
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    backgroundColor: const Color(0xFF1a1a2e),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    title: const Text(
                      'بازی متوقف شد',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                          game.togglePause();
                        },
                        child: const Text(
                          'ادامه',
                          style: TextStyle(color: Colors.greenAccent),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                          Navigator.of(context).pop();
                        },
                        child: const Text(
                          'خروج',
                          style: TextStyle(color: Colors.redAccent),
                        ),
                      ),
                    ],
                  ),
                );
              },
              child: Image.asset(
                'assets/images/icon_pause.png',
                width: 70,
                height: 70,
              ),
            ),
          ),
        ],
      ),
    );
  }
}