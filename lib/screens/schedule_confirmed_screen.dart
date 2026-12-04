import 'package:material_ui/material_ui.dart';
import '../widget/ridesafe_bottom_nav.dart';
import '../widget/status_banner_card.dart';
import 'student_home_screen.dart';

class ScheduleConfirmedScreen extends StatelessWidget {
  final String referenceText;
  final String scheduleTitle;
  final String pickup;
  final String destination;
  final String estimateText;
  final String driverStatus;

  const ScheduleConfirmedScreen({
    super.key,
    this.referenceText = 'Reference SC-3056 · Reminder is on',
    this.scheduleTitle = 'Tomorrow, 8:00 AM',
    this.pickup = 'KHAR · Lobby A',
    this.destination = 'KSI · Main gate',
    this.estimateText = 'RM 7.80',
    this.driverStatus = 'Awaiting assignment',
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
          'Schedule confirmed',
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
            StatusBannerCard(
              eyebrow: '✓ RIDE SCHEDULED',
              title: 'One less thing to plan.',
              subtitle: referenceText,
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
                    scheduleTitle,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF0E1A2B),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _ScheduleDetailRow(label: 'Pickup', value: pickup),
                  const SizedBox(height: 8),
                  _ScheduleDetailRow(label: 'Destination', value: destination),
                  const SizedBox(height: 8),
                  _ScheduleDetailRow(
                    label: 'Estimate',
                    value: estimateText,
                    valueColor: const Color(0xFF155EEF),
                  ),
                  const SizedBox(height: 8),
                  _ScheduleDetailRow(label: 'Driver', value: driverStatus),
                ],
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'We\'ll remind you at 7:30 AM. If no driver accepts, you will be notified so you can make other plans.',
              style: TextStyle(fontSize: 11.5, color: Color(0xFF64748B)),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Showing scheduled bookings.')),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF155EEF),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text(
                'View scheduled bookings',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
              ),
            ),
            const SizedBox(height: 10),
            OutlinedButton(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const StudentHomeScreen()),
                  (route) => false,
                );
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF0E1A2B),
                backgroundColor: Colors.white,
                side: const BorderSide(color: Color(0xFFCBD5E1)),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text(
                'Return home',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const RideSafeBottomNav(currentIndex: 1),
    );
  }
}

class _ScheduleDetailRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;

  const _ScheduleDetailRow({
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