import 'package:flame/components.dart';
import 'package:flame/sprite.dart';
import 'package:flame/flame.dart';
import 'main.dart';

class PlayerSpriteSheetAnimation extends SpriteAnimationComponent with HasGameRef<MyGame> {
  final double spriteSheetWidth = 680;   // ukuran frame
  final double spriteSheetHeight = 471;

  final double speed = 100; // kecepatan piksel per detik

  @override
  Future<void> onLoad() async {
    // load sprite sheet
    final spriteImage = await Flame.images.load('dino.png');

    // definisi sprite sheet
    final spriteSheet = SpriteSheet(
      image: spriteImage,
      srcSize: Vector2(spriteSheetWidth, spriteSheetHeight),
    );

    // ambil animasi (row 0, frame 0–9)
    animation = spriteSheet.createAnimation(
      row: 0,
      stepTime: 0.1,
      to: 9,
    );

    size = Vector2(spriteSheetWidth / 4, spriteSheetHeight / 4); // perkecil biar muat layar
    position = Vector2(50, gameRef.size.y / 2 - size.y / 2); // mulai dari kiri
  }

  @override
  void update(double dt) {
    super.update(dt);

    // gerakkan dino ke kanan
    position.x += speed * dt;

    // kalau sampai ujung kanan layar, balik ke kiri lagi
    if (position.x > gameRef.size.x) {
      position.x = -size.x;
    }
  }
}
