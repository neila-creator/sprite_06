import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'player_sprite_sheet_component.dart'; 

void main() {
  runApp(
    GameWidget(
      game: MyGame(),
    ),
  );
}

class MyGame extends FlameGame {
  late PlayerSpriteSheetAnimation dino;

  @override
  Future<void> onLoad() async {
    dino = PlayerSpriteSheetAnimation();
    add(dino);
  }
}
