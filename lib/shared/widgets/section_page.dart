import 'package:material_ui/material_ui.dart';

import '../../app/theme.dart';

class SectionPage extends StatelessWidget {
  const SectionPage({
    super.key,
    required this.title,
    required this.child,
    this.center = false,
  });
  final String title;
  final Widget child;
  final bool center;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.all(BasaTheme.gutter),
              child: Semantics(
                header: true,
                child: Text(
                  title,
                  style: theme.textTheme.headlineMedium!.copyWith(
                    color: center ? theme.colorScheme.primary : null,
                    letterSpacing: center ? 4 : 0,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Align(
                alignment: center ? Alignment.center : Alignment.topCenter,
                child: SingleChildScrollView(
                  primary: false,
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                  child: SizedBox(width: double.infinity, child: child),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ImportButton extends StatelessWidget {
  const ImportButton({super.key});

  @override
  Widget build(BuildContext context) => FilledButton.icon(
    icon: const Icon(Icons.add),
    label: const Text('Add PDF'),
    onPressed: () {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(content: Text('PDF import is planned for Phase 4.')),
        );
    },
  );
}
