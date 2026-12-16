import 'dart:ui' as ui;
import 'package:flame/game.dart';
import 'package:material_ui/material_ui.dart';
import 'motion.dart';

void main() => runApp(MaterialApp(
  home: Scaffold(body: GameWidget(game: CryoOrbit())),
));

class CryoOrbit extends FlameGame {
  double travel = 0;

  @override
  void update(double dt) {
    super.update(dt);
    travel += dt * 120;
  }

  @override
  void render(ui.Canvas canvas) {
    super.render(canvas);
    const radius = 16.0;
    final x = radius + reflectedPosition(travel, size.x - radius * 2);
    final y = size.y / 2;
    canvas.drawCircle(ui.Offset(x, y), radius,
      ui.Paint()..color = const ui.Color(0xFF54C5F8));
  }
}
