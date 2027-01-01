import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/theme.dart';
import '../../../shared/widgets/section_page.dart';
import '../application/appearance_view_model.dart';
import '../data/appearance_repository.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final current = ref.watch(appearanceProvider);
    return SectionPage(
      title: 'Settings',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Interface theme', style: theme.textTheme.headlineSmall),
          const SizedBox(height: BasaTheme.gap),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              for (final option in Appearance.values)
                ChoiceChip(
                  selected: current == option,
                  selectedColor: BasaTheme.gold,
                  checkmarkColor: BasaTheme.purple,
                  labelStyle: TextStyle(
                    color: current == option
                        ? BasaTheme.purple
                        : theme.colorScheme.onSurface,
                  ),
                  label: Text(
                    option == Appearance.purple ? 'Deep purple' : 'Light cream',
                  ),
                  onSelected: (_) =>
                      ref.read(appearanceProvider.notifier).select(option),
                ),
            ],
          ),
          const SizedBox(height: BasaTheme.gap),
          Text(
            'This changes the app interface for this session. PDF colors stay the same.',
            style: theme.textTheme.bodyLarge,
          ),
        ],
      ),
    );
  }
}
