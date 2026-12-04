import 'package:material_ui/material_ui.dart';

class DriverSummaryCard extends StatelessWidget {
  final String driverName;
  final String ratingText;
  final String vehicleInfo;
  final bool compact;

  const DriverSummaryCard({
    super.key,
    required this.driverName,
    required this.ratingText,
    required this.vehicleInfo,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final avatarSize = compact ? 44.0 : 52.0;

    return Row(
      children: [
        CircleAvatar(
          radius: avatarSize / 2,
          backgroundColor: const Color(0xFFE2E8F0),
          child: const Icon(Icons.person, color: Color(0xFF334155)),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                driverName,
                style: TextStyle(
                  fontSize: compact ? 15 : 17,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 2),
              Row(
                children: [
                  const Icon(Icons.verified, size: 14, color: Color(0xFF15803D)),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      ratingText,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF475569),
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                vehicleInfo,
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF64748B),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}