import 'package:material_ui/material_ui.dart';
import '../widget/admin_kpi_card.dart';
import '../widget/admin_pickup_bar_row.dart';
import '../widget/admin_sidebar_nav.dart';
import 'admin_driver_verification_screen.dart';
import 'admin_overview_screen.dart';
import 'admin_safety_complaints_screen.dart';

class AdminDemandAnalyticsScreen extends StatelessWidget {
  const AdminDemandAnalyticsScreen({super.key});

  static const _hourlyBuckets = [
    (label: '07', count: 14),
    (label: '08', count: 32),
    (label: '09', count: 24),
    (label: '12', count: 29),
    (label: '15', count: 21),
    (label: '17', count: 48),
    (label: '19', count: 30),
    (label: '21', count: 16),
  ];

  void _navigateToTab(BuildContext context, int index) {
    if (index == 3) return;
    Widget target;
    if (index == 0) {
      target = const AdminOverviewScreen();
    } else if (index == 1) {
      target = const AdminDriverVerificationScreen();
    } else {
      target = const AdminSafetyComplaintsScreen();
    }
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => target),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AdminSidebarNav(
            selectedIndex: 3,
            onSelectTab: (idx) => _navigateToTab(context, idx),
          ),
          Expanded(
            child: Column(
              children: [
                Container(
                  height: 52,
                  color: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'UPSI administration',
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF0E1A2B),
                        ),
                      ),
                      Text(
                        'Dr. N. Rahman · Transport administrator',
                        style: TextStyle(fontSize: 12, color: Color(0xFF64748B)),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(18),
                          decoration: BoxDecoration(
                            color: const Color(0xFF0B2545),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'INSIGHTS / DEMAND & FEEDBACK',
                                style: TextStyle(
                                  color: Color(0xFF93C5FD),
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.6,
                                ),
                              ),
                              SizedBox(height: 6),
                              Text(
                                'Understand how campus moves.',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                'Observed demo data to support fairer fares and better service planning.',
                                style: TextStyle(
                                  color: Color(0xFFCBD5E1),
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 14),
                        const Row(
                          children: [
                            Expanded(
                              child: AdminKpiCard(
                                label: 'Rides today',
                                value: '248',
                                sublabel: 'Peak: 17:00-18:00',
                                valueColor: Color(0xFF155EEF),
                              ),
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: AdminKpiCard(
                                label: 'Average student fare',
                                value: 'RM 6.40',
                                sublabel: 'Transparent zone pricing',
                              ),
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: AdminKpiCard(
                                label: 'Shared ride adoption',
                                value: '32%',
                                sublabel: '79 shared bookings today',
                                valueColor: Color(0xFF15803D),
                              ),
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: AdminKpiCard(
                                label: 'Student satisfaction',
                                value: '4.8 / 5',
                                sublabel: '94 responses this week',
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 3,
                              child: Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: const Color(0xFFE2E8F0)),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Ride demand by hour',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w800,
                                        color: Color(0xFF0E1A2B),
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    const Text(
                                      'All completed and ongoing bookings · 7 Nov 2025',
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        color: Color(0xFF64748B),
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    SizedBox(
                                      height: 130,
                                      child: Row(
                                        crossAxisAlignment: CrossAxisAlignment.end,
                                        children: _hourlyBuckets.map((b) {
                                          final barHeight = (b.count / 48) * 95;
                                          return Expanded(
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.end,
                                              children: [
                                                Text(
                                                  '${b.count}',
                                                  style: const TextStyle(
                                                    fontSize: 10,
                                                    fontWeight: FontWeight.w700,
                                                    color: Color(0xFF475569),
                                                  ),
                                                ),
                                                const SizedBox(height: 4),
                                                Container(
                                                  width: 18,
                                                  height: barHeight,
                                                  decoration: BoxDecoration(
                                                    color: const Color(0xFF155EEF),
                                                    borderRadius:
                                                        BorderRadius.circular(6),
                                                  ),
                                                ),
                                                const SizedBox(height: 6),
                                                Text(
                                                  b.label,
                                                  style: const TextStyle(
                                                    fontSize: 10.5,
                                                    color: Color(0xFF64748B),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          );
                                        }).toList(),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              flex: 2,
                              child: Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: const Color(0xFFE2E8F0)),
                                ),
                                child: const Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Top pickup points',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w800,
                                        color: Color(0xFF0E1A2B),
                                      ),
                                    ),
                                    SizedBox(height: 2),
                                    Text(
                                      'Bookings today by pickup location',
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        color: Color(0xFF64748B),
                                      ),
                                    ),
                                    SizedBox(height: 12),
                                    AdminPickupBarRow(
                                      location: 'KHAR',
                                      count: 58,
                                      ratio: 0.95,
                                    ),
                                    AdminPickupBarRow(
                                      location: 'Kampus Sultan Azlan Shah',
                                      count: 44,
                                      ratio: 0.75,
                                    ),
                                    AdminPickupBarRow(
                                      location: 'Proton City',
                                      count: 42,
                                      ratio: 0.70,
                                    ),
                                    AdminPickupBarRow(
                                      location: 'Tanjung Malim KTM',
                                      count: 28,
                                      ratio: 0.48,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 3,
                              child: Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: const Color(0xFFE2E8F0)),
                                ),
                                child: const Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Student feedback',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w800,
                                        color: Color(0xFF0E1A2B),
                                      ),
                                    ),
                                    SizedBox(height: 8),
                                    _FeedbackRow(
                                      rating: '5/5',
                                      quote:
                                          '"Clear pricing before I booked. No awkward fare negotiation."',
                                    ),
                                    _FeedbackRow(
                                      rating: '5/5',
                                      quote:
                                          '"Sharing the trip link made my parents feel much at ease."',
                                    ),
                                    _FeedbackRow(
                                      rating: '4/5',
                                      quote:
                                          '"More drivers around 6 pm would help after classes."',
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              flex: 2,
                              child: Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: const Color(0xFFE2E8F0)),
                                ),
                                child: const Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Service quality',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w800,
                                        color: Color(0xFF0E1A2B),
                                      ),
                                    ),
                                    SizedBox(height: 10),
                                    _QualityMetricRow(
                                      label: 'On-time pickup rate',
                                      value: '94%',
                                    ),
                                    SizedBox(height: 8),
                                    _QualityMetricRow(
                                      label: 'Median matching time',
                                      value: '2 min',
                                    ),
                                    SizedBox(height: 8),
                                    _QualityMetricRow(
                                      label: 'Within-zone ETA accuracy',
                                      value: '91%',
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FeedbackRow extends StatelessWidget {
  final String rating;
  final String quote;

  const _FeedbackRow({required this.rating, required this.quote});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Text(
            rating,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              color: Color(0xFF15803D),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              quote,
              style: const TextStyle(fontSize: 12, color: Color(0xFF334155)),
            ),
          ),
        ],
      ),
    );
  }
}

class _QualityMetricRow extends StatelessWidget {
  final String label;
  final String value;

  const _QualityMetricRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Color(0xFF64748B)),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
            color: Color(0xFF0E1A2B),
          ),
        ),
      ],
    );
  }
}