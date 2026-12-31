import 'package:flutter_riverpod/flutter_riverpod.dart';

enum Appearance { purple, cream }

abstract interface class AppearanceRepository {
  Appearance get current;
  void save(Appearance value);
}

// The Drift implementation belongs to the local storage milestone.
class SessionAppearanceRepository implements AppearanceRepository {
  @override
  Appearance current = Appearance.purple;

  @override
  void save(Appearance value) => current = value;
}

final appearanceRepositoryProvider = Provider<AppearanceRepository>(
  (ref) => SessionAppearanceRepository(),
);
