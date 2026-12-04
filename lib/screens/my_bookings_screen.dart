import 'package:material_ui/material_ui.dart';
import '../widget/booking_status_card.dart';
import '../widget/ridesafe_bottom_nav.dart';
import 'book_ride_screen.dart';
import 'live_tracking_screen.dart';

class MyBookingsScreen extends StatelessWidget {
  const MyBookingsScreen({super.key});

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
          'My bookings',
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
              'Your journeys, in one place.',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.w800,
                color: Color(0xFF0E1A2B),
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'ACTIVE TRIP',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.5,
                color: Color(0xFF155EEF),
              ),
            ),
            const SizedBox(height: 6),
            BookingStatusCard(
              metaLine: 'SR-1042 · Today, 10:42 AM',
              statusText: 'On the way',
              statusColor: const Color(0xFF15803D),
              routeText: 'KHAR → Kampus Sultan Idris',
              subDetail: 'Nur Aisyah · AKL 2841',
              bottomLeft: 'Cash · RM7.80',
              actionLabel: 'Track ride →',
              onActionTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const LiveTrackingScreen()),
                );
              },
            ),
            const SizedBox(height: 14),
            const Text(
              'UPCOMING',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.5,
                color: Color(0xFF64748B),
              ),
            ),
            const SizedBox(height: 6),
            const BookingStatusCard(
              metaLine: 'SC-3056 · Tomorrow',
              statusText: 'Scheduled',
              statusColor: Color(0xFF155EEF),
              routeText: '8:00 AM · KHAR → KSI',
              subDetail: 'Driver assignment pending · Est. RM7.80',
              bottomLeft: '',
            ),
            const SizedBox(height: 14),
            const Text(
              'RECENTLY COMPLETED',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.5,
                color: Color(0xFF64748B),
              ),
            ),
            const SizedBox(height: 6),
            BookingStatusCard(
              metaLine: 'SR-1038 · 5 Nov, 4:20 PM',
              statusText: 'Completed',
              statusColor: const Color(0xFF64748B),
              routeText: 'KSI → KTM Tanjung Malim',
              subDetail: '',
              bottomLeft: 'Cash · RM6.50',
              actionLabel: 'Receipt recorded',
              onActionTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Receipt recorded for SR-1038 (RM6.50).')),
                );
              },
            ),
            const SizedBox(height: 18),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const BookRideScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF155EEF),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text(
                'Book another ride',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const RideSafeBottomNav(currentIndex: 1),
    );
  }
}