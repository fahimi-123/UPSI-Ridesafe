import 'package:material_ui/material_ui.dart';
import '../widget/ridesafe_bottom_nav.dart';
import '../widget/status_banner_card.dart';
import 'booking_confirmed_screen.dart';
import 'safety_centre_screen.dart';

class ReportSubmittedScreen extends StatelessWidget {
  final String reportCode;
  final String category;
  final String relatedBooking;
  final String status;

  const ReportSubmittedScreen({
    super.key,
    this.reportCode = 'RS-2025-0148',
    this.category = 'Recorded privately',
    this.relatedBooking = 'SR-1042',
    this.status = 'Submitted',
  });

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
          'Report submitted',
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
            const StatusBannerCard(
              eyebrow: '✓ REPORT RECEIVED',
              title: 'Thank you for speaking up.',
              subtitle: 'Your concern matters to this community.',
            ),
            const SizedBox(height: 12),
            Container(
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
                    reportCode,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF155EEF),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _ReportMetaRow(
                    label: 'Category',
                    value: category,
                    valueColor: const Color(0xFF0E1A2B),
                  ),
                  const SizedBox(height: 8),
                  _ReportMetaRow(
                    label: 'Related booking',
                    value: relatedBooking,
                    valueColor: const Color(0xFF0E1A2B),
                  ),
                  const SizedBox(height: 8),
                  _ReportMetaRow(
                    label: 'Status',
                    value: status,
                    valueColor: const Color(0xFF15803D),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'A reviewer will assess your report. Demo target: within 24 hours; not a service guarantee.',
                    style: TextStyle(fontSize: 11.5, color: Color(0xFF64748B)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFE5E7EB)),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'What happens next?',
                    style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF0E1A2B),
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    '1. Your report enters the review queue\n2. A reviewer may request more details\n3. You receive an outcome in the app',
                    style: TextStyle(
                      fontSize: 12,
                      height: 1.45,
                      color: Color(0xFF64748B),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const SafetyCentreScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF155EEF),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text(
                'Back to Safety Centre',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
              ),
            ),
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const BookingConfirmedScreen()),
                  );
                },
                child: const Text(
                  'View related booking →',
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
      bottomNavigationBar: const RideSafeBottomNav(currentIndex: 2),
    );
  }
}

class _ReportMetaRow extends StatelessWidget {
  final String label;
  final String value;
  final Color valueColor;

  const _ReportMetaRow({
    required this.label,
    required this.value,
    required this.valueColor,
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
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: valueColor,
          ),
        ),
      ],
    );
  }
}