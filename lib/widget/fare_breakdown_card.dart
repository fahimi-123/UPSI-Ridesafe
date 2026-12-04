import 'package:material_ui/material_ui.dart';

class FareBreakdownCard extends StatelessWidget {
  final String headerLabel;
  final double totalFare;
  final int ridersSharing;
  final String? footerNote;

  const FareBreakdownCard({
    super.key,
    this.headerLabel = 'SAMPLE FARE CALCULATION',
    required this.totalFare,
    required this.ridersSharing,
    this.footerNote,
  });

  @override
  Widget build(BuildContext context) {
    final safeRiders = ridersSharing < 1 ? 1 : ridersSharing;
    final perRiderShare = totalFare / safeRiders;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            headerLabel,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.5,
              color: Color(0xFF155EEF),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Total car fare',
                style: TextStyle(fontSize: 13, color: Color(0xFF475569)),
              ),
              Text(
                'RM ${totalFare.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF0E1A2B),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Verified riders sharing',
                style: TextStyle(fontSize: 13, color: Color(0xFF475569)),
              ),
              Text(
                '$safeRiders',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF0E1A2B),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Your share · RM',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF155EEF),
                ),
              ),
              Text(
                perRiderShare.toStringAsFixed(2),
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF155EEF),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            'RM${totalFare.toStringAsFixed(2)} ÷ $safeRiders riders = RM${perRiderShare.toStringAsFixed(2)} each.',
            style: const TextStyle(fontSize: 11.5, color: Color(0xFF64748B)),
          ),
          if (footerNote != null) ...[
            const SizedBox(height: 6),
            Text(
              footerNote!,
              style: const TextStyle(fontSize: 11.5, color: Color(0xFF64748B)),
            ),
          ],
        ],
      ),
    );
  }
}