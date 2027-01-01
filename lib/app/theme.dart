import 'package:material_ui/material_ui.dart';

abstract final class BasaTheme {
  static const purple = Color(0xff463a5d);
  static const plum = Color(0xff66547c);
  static const lavender = Color(0xffaa87af);
  static const gold = Color(0xfff5e2ab);
  static const cream = Color(0xfffff9ed);
  static const gutter = 20.0;
  static const gap = 16.0;

  static final dark = _create(true);
  static final light = _create(false);

  static ThemeData _create(bool dark) {
    final ink = dark ? cream : purple;
    final background = dark ? purple : cream;
    final accent = dark ? gold : purple;
    final scheme =
        ColorScheme.fromSeed(
          seedColor: purple,
          brightness: dark ? Brightness.dark : Brightness.light,
        ).copyWith(
          surface: background,
          onSurface: ink,
          onSurfaceVariant: ink,
          surfaceContainer: dark ? plum : const Color(0xfff3e9db),
          primary: accent,
          onPrimary: dark ? purple : cream,
          secondaryContainer: gold,
          onSecondaryContainer: purple,
        );
    final base = ThemeData(
      colorScheme: scheme,
      scaffoldBackgroundColor: background,
    );
    TextStyle heading(double size) =>
        TextStyle(fontFamily: 'serif', fontSize: size, height: 1.2, color: ink);
    return base.copyWith(
      textTheme: base.textTheme.copyWith(
        headlineMedium: heading(30),
        headlineSmall: heading(26),
        bodyLarge: TextStyle(fontSize: 16, height: 1.5, color: ink),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: dark
            ? const Color(0xff392f4e)
            : const Color(0xfff1e6d8),
        indicatorColor: gold,
        labelTextStyle: WidgetStatePropertyAll(
          TextStyle(color: ink, fontSize: 13),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(48, 50),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        ),
      ),
    );
  }
}
