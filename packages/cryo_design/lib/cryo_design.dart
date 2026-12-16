import 'package:material_ui/material_ui.dart';

abstract final class CryoTheme {
  static const seed = Color(0xFF0284C7);
  static const spacing = 16.0;
  static ThemeData light() => _theme(Brightness.light);
  static ThemeData dark() => _theme(Brightness.dark);
  static ThemeData _theme(Brightness brightness) => ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: seed, brightness: brightness),
    useMaterial3: true,
  );
}
