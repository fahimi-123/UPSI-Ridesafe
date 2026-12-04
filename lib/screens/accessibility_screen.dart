import 'package:material_ui/material_ui.dart';
import '../widget/accessibility_option_card.dart';
import '../widget/concept_preview_header.dart';
import '../widget/ridesafe_bottom_nav.dart';

class AccessibilityScreen extends StatefulWidget {
  const AccessibilityScreen({super.key});

  @override
  State<AccessibilityScreen> createState() => _AccessibilityScreenState();
}

class _AccessibilityScreenState extends State<AccessibilityScreen> {
  bool _stepFreePickup = false;
  bool _quietRide = false;
  bool _extraBoardingTime = false;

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
          'Accessibility',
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
              headline: 'Designed to include you.',
              subtitle:
                  'Proposed preferences help students travel with more confidence.',
            ),
            const SizedBox(height: 12),
            AccessibilityOptionCard(
              title: 'Step-free pickup',
              description: 'Prefer pickup points without stairs.',
              enabled: _stepFreePickup,
              onTap: () => setState(() => _stepFreePickup = !_stepFreePickup),
            ),
            const SizedBox(height: 10),
            AccessibilityOptionCard(
              title: 'Quiet ride',
              description: 'Request less conversation during your ride.',
              enabled: _quietRide,
              onTap: () => setState(() => _quietRide = !_quietRide),
            ),
            const SizedBox(height: 10),
            AccessibilityOptionCard(
              title: 'Extra boarding time',
              description: 'Request a little more time at pickup.',
              enabled: _extraBoardingTime,
              onTap: () => setState(() => _extraBoardingTime = !_extraBoardingTime),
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
                    'Preferences are requests, not guarantees.',
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF15803D),
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Future development should include screen-reader testing, large-text support and accessible vehicle options.',
                    style: TextStyle(fontSize: 11.5, color: Color(0xFF374151)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Accessibility preview preferences saved.')),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF155EEF),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text(
                'Save preview preferences',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const RideSafeBottomNav(currentIndex: 3),
    );
  }
}