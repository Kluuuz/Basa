import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../app/theme.dart';
import '../../../shared/widgets/section_page.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) => SectionPage(
    title: 'BASA',
    center: true,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const CustomPaint(
          key: ValueKey('welcome-book'),
          size: Size(200, 130),
          painter: _Book(),
        ),
        const SizedBox(height: 24),
        Text(
          'Welcome to BASA',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 10),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 250),
          child: Text(
            'Add a PDF from your device to start your library.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
        const SizedBox(height: 24),
        const ImportButton(),
      ],
    ),
  );
}

class _Book extends CustomPainter {
  const _Book();

  @override
  void paint(Canvas canvas, Size size) {
    final scale = math.min(size.width / 200, size.height / 130);
    canvas.save();
    canvas.translate(size.width / 2, 0);
    canvas.scale(scale);
    final paint = Paint()..color = BasaTheme.plum;
    canvas.drawCircle(const Offset(0, 66), 60, paint);
    canvas.drawCircle(const Offset(0, 40), 21, paint..color = BasaTheme.gold);
    canvas.drawCircle(const Offset(10, 32), 21, paint..color = BasaTheme.plum);
    for (var side = 0; side < 2; side++) {
      canvas.scale(-1, 1);
      canvas.drawPath(
        Path()
          ..moveTo(0, 89)
          ..lineTo(82, 68)
          ..lineTo(91, 113)
          ..quadraticBezierTo(34, 109, 0, 126)
          ..close(),
        paint..color = BasaTheme.lavender,
      );
      canvas.drawPath(
        Path()
          ..moveTo(0, 81)
          ..quadraticBezierTo(26, 58, 72, 57)
          ..lineTo(81, 99)
          ..quadraticBezierTo(30, 97, 0, 119)
          ..close(),
        paint..color = BasaTheme.gold,
      );
      final line = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = BasaTheme.plum;
      canvas.drawPath(
        Path()
          ..moveTo(12, 88)
          ..quadraticBezierTo(30, 73, 62, 70)
          ..moveTo(12, 97)
          ..quadraticBezierTo(34, 82, 64, 81),
        line,
      );
    }
    canvas.drawLine(
      const Offset(0, 81),
      const Offset(0, 119),
      paint
        ..color = BasaTheme.plum
        ..strokeWidth = 2,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(_Book oldDelegate) => false;
}
