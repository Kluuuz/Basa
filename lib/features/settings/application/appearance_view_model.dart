import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/appearance_repository.dart';

final appearanceProvider = NotifierProvider<AppearanceViewModel, Appearance>(
  AppearanceViewModel.new,
);

class AppearanceViewModel extends Notifier<Appearance> {
  @override
  Appearance build() => ref.watch(appearanceRepositoryProvider).current;

  void select(Appearance value) {
    if (state == value) return;
    ref.read(appearanceRepositoryProvider).save(value);
    state = value;
  }
}
