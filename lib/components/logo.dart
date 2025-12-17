import 'package:flame/collisions.dart';
import 'package:flame/components.dart';

import '../ui/flappy_bird_game.dart';

class Logo extends SpriteComponent with HasGameRef<FlappyBirdGame>, CollisionCallbacks {
  Logo() : super();

  @override
  Future<void> onLoad() async {
    size = Vector2(70, 70);
    position = Vector2(10, 40);
    priority = 10;

    sprite = await Sprite.load('octo_logo.png');

    add(RectangleHitbox());
  }
}
