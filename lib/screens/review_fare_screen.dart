import 'package:material_ui/material_ui.dart';
import 'booking_confirmed_screen.dart';
import 'find_carpool_screen.dart';

class ReviewFareScreen extends StatelessWidget {
  final String pickup;
  final String destination;
  final String rideMode;

  const ReviewFareScreen({
    super.key,
    required this.pickup,
    required this.destination,
    this.rideMode = 'Carpool',
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7F9),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF6F7F9),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18, color: Color(0xFF0E1A2B)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Review fare',
          style: TextStyle(
            color: Color(0xFF0E1A2B),
            fontWeight: FontWeight.w700,
            fontSize: 18,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Fare header card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFF0B2545),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'UPSI RIDE · STANDARD',
                    style: TextStyle(
                      color: Color(0xFF93C5FD),
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.6,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'RM 7.80',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    '4.8 km · About 12 min · Up to 4 seats',
                    style: TextStyle(color: Color(0xFFD1D5DB), fontSize: 13),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Fare breakdown card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE5E7EB)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Every ringgit, explained.',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0E1A2B),
                    ),
                  ),
                  const SizedBox(height: 14),
                  const _FareLine(label: 'Base fare', amount: 'RM 2.00'),
                  const SizedBox(height: 8),
                  const _FareLine(label: 'Distance · 4.8 km × RM1.00', amount: 'RM 4.80'),
                  const SizedBox(height: 8),
                  const _FareLine(label: 'Platform & safety fee', amount: 'RM 1.00'),
                  const Divider(height: 22),
                  const _FareLine(
                    label: 'Total estimated fare',
                    amount: 'RM 7.80',
                    bold: true,
                    amountColor: Color(0xFF0B4F9C),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE7F3EE),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Text(
                      'No surge pricing in this demo',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1D6B4B),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // Payment method card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE5E7EB)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'PAYMENT METHOD',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Cash · Pay your driver after the trip',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0E1A2B),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Pickup: $pickup → $destination',
                    style: const TextStyle(fontSize: 12, color: Color(0xFF4B5563)),
                  ),
                  const SizedBox(height: 2),
                  const Text(
                    'Fare is locked when your booking is accepted.',
                    style: TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => BookingConfirmedScreen(
                        pickup: pickup,
                        destination: destination,
                        fareText: 'RM 7.80',
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0B4F9C),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Confirm booking · RM7.80',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                ),
              ),
            ),
            const SizedBox(height: 10),

            Center(
              child: TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => FindCarpoolScreen(
                        routeTitle: '$pickup → $destination',
                      ),
                    ),
                  );
                },
                child: const Text(
                  'Save with a shared ride →',
                  style: TextStyle(
                    color: Color(0xFF0B4F9C),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FareLine extends StatelessWidget {
  final String label;
  final String amount;
  final bool bold;
  final Color? amountColor;

  const _FareLine({
    required this.label,
    required this.amount,
    this.bold = false,
    this.amountColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
            color: bold ? const Color(0xFF0E1A2B) : const Color(0xFF4B5563),
          ),
        ),
        Text(
          amount,
          style: TextStyle(
            fontSize: 14,
            fontWeight: bold ? FontWeight.w800 : FontWeight.w600,
            color: amountColor ?? const Color(0xFF0E1A2B),
          ),
        ),
      ],
    );
  }
}