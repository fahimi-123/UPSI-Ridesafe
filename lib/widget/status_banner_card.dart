import 'package:material_ui/material_ui.dart';

class StatusBannerCard extends StatelessWidget {
  final String eyebrow;
  final String title;
  final String subtitle;
  final Color backgroundColor;
  final Color eyebrowColor;
  final Color titleColor;
  final Color subtitleColor;

  const StatusBannerCard({
    super.key,
    required this.eyebrow,
    required this.title,
    required this.subtitle,
    this.backgroundColor = const Color(0xFFE6F4EA),
    this.eyebrowColor = const Color(0xFF15803D),
    this.titleColor = const Color(0xFF0E1A2B),
    this.subtitleColor = const Color(0xFF475569),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            eyebrow,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.4,
              color: eyebrowColor,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            title,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: titleColor,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 12,
              color: subtitleColor,
            ),
          ),
        ],
      ),
    );
  }
}