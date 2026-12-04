import 'package:material_ui/material_ui.dart';

class RiderNextPickupCard extends StatelessWidget {
  final String bookingCode;
  final String passengerAndPickup;
  final String destination;
  final String distanceAndFare;
  final VoidCallback? onTap;

  const RiderNextPickupCard({
    super.key,
    this.bookingCode = 'SR-1042',
    this.passengerAndPickup = 'Nur Amira · KHAR Lobby A',
    this.destination = 'KSI · Main gate',
    this.distanceAndFare = '4.6 km · RM7.80',
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFFE5E7EB)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'NEXT PICKUP · $bookingCode',
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.5,
                  color: Color(0xFF155EEF),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                passengerAndPickup,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0E1A2B),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Destination',
                    style: TextStyle(fontSize: 12, color: Color(0xFF64748B)),
                  ),
                  Text(
                    destination,
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0E1A2B),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 5),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Distance · Fare',
                    style: TextStyle(fontSize: 12, color: Color(0xFF64748B)),
                  ),
                  Text(
                    distanceAndFare,
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF155EEF),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const Text(
                'Student is verified. Contact details are shared only for this booking.',
                style: TextStyle(fontSize: 11, color: Color(0xFF64748B)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}