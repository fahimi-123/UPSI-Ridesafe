import 'package:material_ui/material_ui.dart';
import '../widget/concept_preview_header.dart';
import '../widget/ridesafe_bottom_nav.dart';
import '../widget/shuttle_route_diagram_card.dart';
import 'explore_next_screen.dart';

class UpsiShuttleScreen extends StatelessWidget {
  const UpsiShuttleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF4F6FA),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, color: Color(0xFF0E1A2B)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'UPSI shuttle',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: Color(0xFF0E1A2B),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const ConceptPreviewHeader(
              headline: 'One campus. Connected.',
              subtitle: 'See university shuttle routes alongside your ride options.',
            ),
            const SizedBox(height: 12),
            const ShuttleRouteDiagramCard(
              originLabel: 'KHAR',
              destinationLabel: 'Kampus Sultan Idris',
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFE5E7EB)),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'PROPOSED CAMPUS LOOP',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                      color: Color(0xFF64748B),
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Route A · KHAR ↔ KSI',
                    style: TextStyle(
                      fontSize: 15.5,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF0E1A2B),
                    ),
                  ),
                  SizedBox(height: 10),
                  _ShuttleSpecRow(label: 'Next departure · sample', value: '8:15 AM'),
                  SizedBox(height: 6),
                  _ShuttleSpecRow(label: 'Frequency · sample', value: 'Every 30 min'),
                  SizedBox(height: 6),
                  _ShuttleSpecRow(
                    label: 'Student fare · proposed',
                    value: 'Free',
                    valueColor: Color(0xFF15803D),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFE5E7EB).withValues(alpha: 0.55),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '● KHAR → KHZ → KSI Main gate',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0E1A2B),
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Timetables would be supplied by UPSI. Route, pricing and live availability require approval.',
                    style: TextStyle(fontSize: 11, color: Color(0xFF64748B)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            OutlinedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const ExploreNextScreen()),
                );
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF155EEF),
                backgroundColor: const Color(0xFFE5E7EB).withValues(alpha: 0.55),
                side: BorderSide.none,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text(
                'Explore future features',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const RideSafeBottomNav(currentIndex: 3),
    );
  }
}

class _ShuttleSpecRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;

  const _ShuttleSpecRow({
    required this.label,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 12.5, color: Color(0xFF64748B)),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: valueColor ?? const Color(0xFF0E1A2B),
          ),
        ),
      ],
    );
  }
}