import 'package:material_ui/material_ui.dart';
import '../widget/concept_preview_header.dart';
import '../widget/key_value_summary_card.dart';
import '../widget/ridesafe_bottom_nav.dart';
import 'explore_next_screen.dart';
import 'find_carpool_screen.dart';

class SmartMatchingScreen extends StatelessWidget {
  const SmartMatchingScreen({super.key});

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
          'Smart matching',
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
              headline: 'A better match for you.',
              subtitle:
                  'Proposed matching considers route overlap, verified accounts and pickup proximity.',
            ),
            const SizedBox(height: 12),
            const KeyValueSummaryCard(
              eyebrow: 'YOUR PREFERENCES',
              rows: [
                SummaryRowItem(label: 'Pickup', value: 'KHAR · Lobby A'),
                SummaryRowItem(label: 'Travel window', value: '11:30–11:45 AM'),
                SummaryRowItem(label: 'Priority', value: 'Lower fare'),
              ],
            ),
            const SizedBox(height: 12),
            const KeyValueSummaryCard(
              eyebrow: 'RECOMMENDED MATCH · SAMPLE',
              headline: '96% route overlap',
              subtitle: 'Nur Aisyah · ★ 4.9 · Verified driver',
              rows: [
                SummaryRowItem(label: 'Pickup walk', value: '2 min'),
                SummaryRowItem(
                  label: 'Estimated detour',
                  value: '+ 3 min',
                  valueColor: Color(0xFF15803D),
                ),
                SummaryRowItem(
                  label: 'Estimated share',
                  value: 'RM 3.90',
                  valueColor: Color(0xFF155EEF),
                ),
              ],
            ),
            const SizedBox(height: 10),
            const Text(
              'Matching preferences must be transparent and reviewed for fairness. Availability and final fares may vary.',
              style: TextStyle(fontSize: 11, color: Color(0xFF64748B)),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const FindCarpoolScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF155EEF),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text(
                'Try the carpool demo',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
              ),
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const ExploreNextScreen()),
                  );
                },
                child: const Text(
                  'Back to future features →',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF155EEF),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const RideSafeBottomNav(currentIndex: 3),
    );
  }
}