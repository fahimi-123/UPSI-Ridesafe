import 'package:material_ui/material_ui.dart';
import '../widget/ridesafe_bottom_nav.dart';
import '../widget/roadmap_feature_card.dart';
import 'accessibility_screen.dart';
import 'demand_forecast_screen.dart';
import 'digital_wallet_screen.dart';
import 'ride_rewards_screen.dart';
import 'smart_matching_screen.dart';
import 'upsi_shuttle_screen.dart';

class ExploreNextScreen extends StatelessWidget {
  const ExploreNextScreen({super.key});

  static const _roadmapItems = [
    {
      'index': '01',
      'title': 'UPSI shuttle',
      'subtitle': 'Campus routes, one timetable',
    },
    {
      'index': '02',
      'title': 'Digital wallet',
      'subtitle': 'Cashless rides and clear receipts',
    },
    {
      'index': '03',
      'title': 'AI demand forecast',
      'subtitle': 'Plan capacity around student needs',
    },
    {
      'index': '04',
      'title': 'Smart ride matching',
      'subtitle': 'Better routes, less waiting',
    },
    {
      'index': '05',
      'title': 'Ride rewards',
      'subtitle': 'More shared rides, more value',
    },
    {
      'index': '06',
      'title': 'Accessibility',
      'subtitle': 'More inclusive ways to travel',
    },
  ];

  void _handleItemTap(BuildContext context, String indexText, String title) {
    Widget? destination;
    if (indexText == '01') {
      destination = const UpsiShuttleScreen();
    } else if (indexText == '02') {
      destination = const DigitalWalletScreen();
    } else if (indexText == '03') {
      destination = const DemandForecastScreen();
    } else if (indexText == '04') {
      destination = const SmartMatchingScreen();
    } else if (indexText == '05') {
      destination = const RideRewardsScreen();
    } else if (indexText == '06') {
      destination = const AccessibilityScreen();
    }

    if (destination != null) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => destination!),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$title is a proposed concept preview.'),
      ),
    );
  }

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
          'Explore what\'s next',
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
            const Text(
              'THE ROAD AHEAD',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.6,
                color: Color(0xFF155EEF),
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Smarter campus journeys.',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.w800,
                color: Color(0xFF0E1A2B),
              ),
            ),
            const SizedBox(height: 3),
            const Text(
              'Future enhancements · Concept previews',
              style: TextStyle(fontSize: 12, color: Color(0xFF64748B)),
            ),
            const SizedBox(height: 14),
            ..._roadmapItems.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: RoadmapFeatureCard(
                  indexText: item['index']!,
                  title: item['title']!,
                  subtitle: item['subtitle']!,
                  onTap: () => _handleItemTap(
                    context,
                    item['index']!,
                    item['title']!,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'These features are proposed, not currently available. All balances, predictions and rewards are illustrative.',
              style: TextStyle(fontSize: 11, color: Color(0xFF64748B)),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const RideSafeBottomNav(currentIndex: 3),
    );
  }
}