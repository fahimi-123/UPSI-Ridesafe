import 'package:material_ui/material_ui.dart';
import '../widget/concept_preview_header.dart';
import '../widget/demand_bar_chart_card.dart';
import '../widget/ridesafe_bottom_nav.dart';
import 'explore_next_screen.dart';

class DemandForecastScreen extends StatelessWidget {
  const DemandForecastScreen({super.key});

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
          'Demand forecast',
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
              headline: 'Plan ahead of the rush.',
              subtitle:
                  'AI-assisted demand prediction could help drivers and administrators allocate capacity.',
            ),
            const SizedBox(height: 12),
            const DemandBarChartCard(
              title: 'Expected ride requests',
              subtitle: 'Weekday · KHAR pickup zone · Sample data',
              values: [0.35, 0.45, 0.55, 0.48, 0.65, 1.0],
              labels: ['8a', '9a', '10a', '11a', '12p', '1p'],
              highlightIndex: 5,
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFE6F4EA),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'PREDICTED PEAK · SAMPLE',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                      color: Color(0xFF15803D),
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    '12–1 PM · 74 requests',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF0E1A2B),
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Consider scheduling before lunch or sharing a ride. Forecasts are estimates, not guarantees.',
                    style: TextStyle(fontSize: 11.5, color: Color(0xFF374151)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Proposed model inputs: anonymized trip patterns, class timetables and campus events. No live AI model is connected.',
              style: TextStyle(fontSize: 11, color: Color(0xFF64748B)),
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