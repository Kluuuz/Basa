import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../features/home/presentation/home_screen.dart';
import '../features/library/presentation/library_screen.dart';
import '../features/settings/application/appearance_view_model.dart';
import '../features/settings/data/appearance_repository.dart';
import '../features/settings/presentation/settings_screen.dart';
import 'theme.dart';

class BasaApp extends ConsumerWidget {
  const BasaApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => MaterialApp(
    title: 'BASA',
    debugShowCheckedModeBanner: false,
    theme: BasaTheme.light,
    darkTheme: BasaTheme.dark,
    themeMode: ref.watch(appearanceProvider) == Appearance.purple
        ? ThemeMode.dark
        : ThemeMode.light,
    home: const _Shell(),
  );
}

class _Shell extends StatefulWidget {
  const _Shell();

  @override
  State<_Shell> createState() => _ShellState();
}

class _ShellState extends State<_Shell> {
  int index = 0;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      bottom: false,
      child: IndexedStack(
        index: index,
        children: const [HomeScreen(), LibraryScreen(), SettingsScreen()],
      ),
    ),
    bottomNavigationBar: NavigationBar(
      selectedIndex: index,
      onDestinationSelected: (next) => setState(() => index = next),
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home),
          label: 'Home',
        ),
        NavigationDestination(
          icon: Icon(Icons.library_books_outlined),
          selectedIcon: Icon(Icons.library_books),
          label: 'Library',
        ),
        NavigationDestination(icon: Icon(Icons.tune), label: 'Settings'),
      ],
    ),
  );
}
