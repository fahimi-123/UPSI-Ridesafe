import 'package:material_ui/material_ui.dart';

class BookingStatusCard extends StatelessWidget {
  final String metaLine;
  final String statusText;
  final Color statusColor;
  final String routeText;
  final String subDetail;
  final String bottomLeft;
  final String? actionLabel;
  final VoidCallback? onActionTap;

  const BookingStatusCard({
    super.key,
    required this.metaLine,
    required this.statusText,
    this.statusColor = const Color(0xFF15803D),
    required this.routeText,
    required this.subDetail,
    required this.bottomLeft,
    this.actionLabel,
    this.onActionTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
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
              Expanded(
                child: Text(
                  metaLine,
                  style: const TextStyle(fontSize: 11.5, color: Color(0xFF64748B)),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                statusText,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: statusColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            routeText,
            style: const TextStyle(
              fontSize: 15.5,
              fontWeight: FontWeight.w800,
              color: Color(0xFF0E1A2B),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            subDetail,
            style: const TextStyle(fontSize: 12, color: Color(0xFF64748B)),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                bottomLeft,
                style: const TextStyle(fontSize: 12, color: Color(0xFF475569)),
              ),
              if (actionLabel != null)
                GestureDetector(
                  onTap: onActionTap,
                  child: Text(
                    actionLabel!,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF155EEF),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}