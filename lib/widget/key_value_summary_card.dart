import 'package:material_ui/material_ui.dart';

class SummaryRowItem {
  final String label;
  final String value;
  final Color? valueColor;

  const SummaryRowItem({
    required this.label,
    required this.value,
    this.valueColor,
  });
}

class KeyValueSummaryCard extends StatelessWidget {
  final String? eyebrow;
  final String? headline;
  final String? subtitle;
  final List<SummaryRowItem> rows;

  const KeyValueSummaryCard({
    super.key,
    this.eyebrow,
    this.headline,
    this.subtitle,
    required this.rows,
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
          if (eyebrow != null) ...[
            Text(
              eyebrow!,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.5,
                color: Color(0xFF64748B),
              ),
            ),
            const SizedBox(height: 4),
          ],
          if (headline != null) ...[
            Text(
              headline!,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: Color(0xFF0E1A2B),
              ),
            ),
            const SizedBox(height: 2),
          ],
          if (subtitle != null) ...[
            Text(
              subtitle!,
              style: const TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                color: Color(0xFF475569),
              ),
            ),
            const SizedBox(height: 8),
          ] else if (eyebrow != null || headline != null) ...[
            const SizedBox(height: 6),
          ],
          ...rows.asMap().entries.map((entry) {
            final idx = entry.key;
            final row = entry.value;
            return Padding(
              padding: EdgeInsets.only(bottom: idx == rows.length - 1 ? 0 : 7),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    row.label,
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: Color(0xFF64748B),
                    ),
                  ),
                  Text(
                    row.value,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: row.valueColor ?? const Color(0xFF0E1A2B),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}