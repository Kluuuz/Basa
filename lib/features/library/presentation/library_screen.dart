import 'package:material_ui/material_ui.dart';

import '../../../app/theme.dart';
import '../../../shared/widgets/section_page.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) => SectionPage(
    title: 'Library',
    child: Column(
      children: [
        const SizedBox(height: 64),
        Icon(
          Icons.menu_book_rounded,
          size: 68,
          color: Theme.of(context).colorScheme.primary,
        ),
        const SizedBox(height: 24),
        Text(
          'Your library is empty',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: BasaTheme.gap),
        Text(
          'Only PDFs you choose will appear here.',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const SizedBox(height: 24),
        const ImportButton(),
      ],
    ),
  );
}
