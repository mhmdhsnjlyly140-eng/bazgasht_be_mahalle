import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import '../components/player.dart';
import '../components/enemy.dart';

class MyGame extends FlameGame {
  final String areaImage;
  final bool isStoryMode;

  late Player player;
  double _spawnTimer = 0;
  int score = 0;
  int coins = 0;
  int blueTickets = 0;
  bool isPaused = false;

  bool storyBattleEnded = false;
  bool storyWin = false;

  MyGame({
    this.areaImage = 'area_square.png',
    this.isStoryMode = false,
  });

  static const double _minXPercent = 0.18;
  static const double _maxXPercent = 0.82;
  static const double _minYPercent = 0.42;
  static const double _maxYPercent = 0.78;

  Rect get playableBounds => Rect.fromLTWH(
        size.x * _minXPercent,
        size.y * _minYPercent,
        size.x * (_maxXPercent - _minXPercent),
        size.y * (_maxYPercent - _minYPercent),
      );

  @override
  Future<void> onLoad() async {
    try {
      final bgSprite = await loadSprite(areaImage);
      add(SpriteComponent(
        sprite: bgSprite,
        size: size,
        position: Vector2.zero(),
      ));
    } catch (e) {
      debugPrint('BG LOAD ERROR: $e');
    }

    player = Player();
    player.position = Vector2(size.x * 0.5, size.y * 0.6);
    player.bounds = playableBounds;
    add(player);

    if (isStoryMode) {
      // اکبر با ۸ جان وسط میدون
      final akbar = Enemy(
        target: player,
        isBoss: true,
        maxHealth: 8,
      );
      akbar.position = Vector2(size.x * 0.5, size.y * 0.5);
      add(akbar);
    }
  }

  @override
  void update(double dt) {
    if (isPaused) return;
    super.update(dt);

    if (!isStoryMode) {
      _spawnTimer += dt;
      if (_spawnTimer > 2.5) {
        _spawnTimer = 0;
        _spawnEnemy();
      }
    }
  }

  void _spawnEnemy() {
    final b = playableBounds;
    final enemy = Enemy(target: player);
    enemy.position = Vector2(
      b.right - 40,
      b.top + b.height * (0.2 + 0.6 * (DateTime.now().millisecond / 1000)),
    );
    add(enemy);
  }

  void addScore(int points) {
    score += points;
    coins += 5;
  }

  void setJoystick(double x, double y) {
    if (isPaused) return;
    player.moveDirection = Vector2(x, y);
  }

  void punch() => player.punch();
  void kick() => player.kick();
  void jump() => player.jump();
  void vipSpin() => player.vipSpin();
  void vipSmash() => player.vipSmash();

  void togglePause() {
    isPaused = !isPaused;
  }

  @override
  Color backgroundColor() => const Color(0xFF1a1a2e);
}