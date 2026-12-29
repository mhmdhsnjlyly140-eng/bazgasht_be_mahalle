import 'package:flutter/material.dart';
import 'package:flame/game.dart';
import '../game/my_game.dart';
import '../ui/hud.dart';

class StoryFightScreen extends StatefulWidget {
  const StoryFightScreen({super.key});

  @override
  State<StoryFightScreen> createState() => _StoryFightScreenState();
}

class _StoryFightScreenState extends State<StoryFightScreen> {
  late MyGame game;

  @override
  void initState() {
    super.initState();
    game = MyGame(areaImage: 'area_prison.png', isStoryMode: true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          GameWidget(game: game),
          Hud(game: game),
        ],
      ),
    );
  }
}