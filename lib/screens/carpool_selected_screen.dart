import 'package:material_ui/material_ui.dart';
import '../widget/driver_summary_card.dart';
import '../widget/ridesafe_bottom_nav.dart';
import 'find_carpool_screen.dart';
import 'scheduled_rides_screen.dart';

class CarpoolSelectedScreen extends StatelessWidget {
  final String referenceText;
  final String routeTitle;
  final int ridersInGroup;
  final double yourFare;
  final String paymentMethod;
  final String driverName;

  const CarpoolSelectedScreen({
    super.key,
    this.referenceText = 'Today, 11:30 AM · Reference CP-2081',
    this.routeTitle = 'KHAR → Kampus Sultan Idris',
    this.ridersInGroup = 2,
    this.yourFare = 3.90,
    this.paymentMethod = 'Cash after trip',
    this.driverName = 'Nur Aisyah',
  });

  @override
  Widget build(BuildContext context) {
    final routeParts = routeTitle.split('→');
    final pickupText = routeParts.isNotEmpty ? routeParts.first.trim() : 'KHAR · Lobby A';
    final destinationText =
        routeParts.length > 1 ? routeParts[1].trim() : 'Kampus Sultan Idris · Main gate';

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
          'Carpool selected',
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
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFE6F4EA),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '✓ CARPOOL RESERVED',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF15803D),
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Better together.',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF0E1A2B),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    referenceText,
                    style: const TextStyle(fontSize: 12, color: Color(0xFF475569)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE5E7EB)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    routeTitle,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF0E1A2B),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _GroupRow(label: 'Riders in your group', value: '$ridersInGroup'),
                  const SizedBox(height: 8),
                  _GroupRow(
                    label: 'Your fare · RM',
                    value: yourFare.toStringAsFixed(2),
                    valueColor: const Color(0xFF155EEF),
                  ),
                  const SizedBox(height: 8),
                  _GroupRow(label: 'Payment', value: paymentMethod),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE5E7EB)),
              ),
              child: DriverSummaryCard(
                driverName: driverName,
                ratingText: 'Verified · ★ 4.9 (128 trips)',
                vehicleInfo: 'Perodua Bezza · AKL 2841',
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE5E7EB)),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'A little consideration goes a long way.',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0E1A2B),
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Arrive 5 minutes early. Respect your fellow riders. Keep all trip arrangements in RideSafe.',
                    style: TextStyle(fontSize: 12, color: Color(0xFF64748B)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ScheduledRidesScreen(
                      pickup: pickupText,
                      destination: destinationText,
                      estimatedFare: 'RM ${yourFare.toStringAsFixed(2)}',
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
                'View my bookings',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
              ),
            ),
            const SizedBox(height: 10),
            Center(
              child: TextButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const FindCarpoolScreen()),
                  );
                },
                child: const Text(
                  'Find another carpool →',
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
      bottomNavigationBar: const RideSafeBottomNav(currentIndex: 1),
    );
  }
}

class _GroupRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;

  const _GroupRow({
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
          style: const TextStyle(fontSize: 13, color: Color(0xFF64748B)),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 13.5,
            fontWeight: FontWeight.w700,
            color: valueColor ?? const Color(0xFF0E1A2B),
          ),
        ),
      ],
    );
  }
}