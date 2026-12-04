import 'package:material_ui/material_ui.dart';
import '../widget/rider_bottom_nav.dart';
import '../widget/rider_next_pickup_card.dart';

class RiderRidesScreen extends StatelessWidget {
  const RiderRidesScreen({super.key});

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
          'Driver rides',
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
              'Active assignment',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w800,
                color: Color(0xFF0E1A2B),
              ),
            ),
            const SizedBox(height: 8),
            RiderNextPickupCard(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Pickup SR-1042 is active.')),
                );
              },
            ),
            const SizedBox(height: 16),
            const Text(
              'Completed today',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w800,
                color: Color(0xFF0E1A2B),
              ),
            ),
            const SizedBox(height: 8),
            const _CompletedTripCard(
              code: 'SR-1039',
              route: 'KHAR Lobby A → Kampus Sultan Azlan Shah',
              fare: 'RM 8.50',
              status: 'Completed · 10:20 AM',
            ),
            const SizedBox(height: 10),
            const _CompletedTripCard(
              code: 'CP-2018',
              route: 'Taman Universiti → KSI Main gate',
              fare: 'RM 6.50',
              status: 'Completed · 8:45 AM',
            ),
          ],
        ),
      ),
      bottomNavigationBar: const RiderBottomNav(currentIndex: 1),
    );
  }
}

class _CompletedTripCard extends StatelessWidget {
  final String code;
  final String route;
  final String fare;
  final String status;

  const _CompletedTripCard({
    required this.code,
    required this.route,
    required this.fare,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                code,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF64748B),
                ),
              ),
              Text(
                fare,
                style: const TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF15803D),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            route,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: Color(0xFF0E1A2B),
            ),
          ),
          const SizedBox(height: 3),
          Text(
            status,
            style: const TextStyle(fontSize: 11.5, color: Color(0xFF64748B)),
          ),
        ],
      ),
    );
  }
}