import 'package:material_ui/material_ui.dart';
import '../widget/fare_breakdown_card.dart';
import '../widget/ridesafe_bottom_nav.dart';
import '../widget/route_stop_card.dart';
import 'carpool_selected_screen.dart';

class FindCarpoolScreen extends StatelessWidget {
  final String routeTitle;
  final String timeSlot;
  final String driverName;
  final double driverRating;
  final double totalFare;
  final int ridersSharing;

  const FindCarpoolScreen({
    super.key,
    this.routeTitle = 'KHAR → Kampus Sultan Idris',
    this.timeSlot = 'TODAY · 11:30 AM',
    this.driverName = 'Nur Aisyah',
    this.driverRating = 4.9,
    this.totalFare = 7.80,
    this.ridersSharing = 2,
  });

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
          'Find a carpool',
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
              'Same route. Smaller fare.',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                color: Color(0xFF0E1A2B),
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Share with verified UPSI students travelling your way.',
              style: TextStyle(fontSize: 13, color: Color(0xFF64748B)),
            ),
            const SizedBox(height: 14),
            RouteStopCard(
              label: timeSlot,
              title: routeTitle,
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFE5E7EB)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'BEST MATCH · DEPARTS IN 18 MIN',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                      color: Color(0xFF15803D),
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Ride together to KSI',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF0E1A2B),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Driver: $driverName · ★ $driverRating',
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF334155),
                    ),
                  ),
                  const SizedBox(height: 2),
                  const Text(
                    '2–4 riders · Verified student group',
                    style: TextStyle(fontSize: 12, color: Color(0xFF64748B)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            FareBreakdownCard(
              totalFare: totalFare,
              ridersSharing: ridersSharing,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CarpoolSelectedScreen(
                      routeTitle: routeTitle,
                      driverName: driverName,
                      ridersInGroup: ridersSharing,
                      yourFare: totalFare / ridersSharing,
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF155EEF),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text(
                'Select this carpool',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Fare split depends on the final matched group. Everyone sees their share before joining.',
              style: TextStyle(fontSize: 11.5, color: Color(0xFF64748B)),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const RideSafeBottomNav(currentIndex: 0),
    );
  }
}