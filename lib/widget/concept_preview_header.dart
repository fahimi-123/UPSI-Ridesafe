import 'package:material_ui/material_ui.dart';

class ConceptPreviewHeader extends StatelessWidget {
  final String headline;
  final String subtitle;

  const ConceptPreviewHeader({
    super.key,
    required this.headline,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'FUTURE ENHANCEMENT · CONCEPT PREVIEW',
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.6,
            color: Color(0xFF155EEF),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          headline,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: Color(0xFF0E1A2B),
            height: 1.15,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: const TextStyle(
            fontSize: 12.5,
            color: Color(0xFF64748B),
          ),
        ),
      ],
    );
  }
}