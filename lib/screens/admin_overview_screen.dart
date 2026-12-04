import 'package:material_ui/material_ui.dart';
import '../widget/admin_kpi_card.dart';
import '../widget/admin_sidebar_nav.dart';
import 'admin_demand_analytics_screen.dart';
import 'admin_driver_verification_screen.dart';
import 'admin_safety_complaints_screen.dart';

class AdminOverviewScreen extends StatelessWidget {
  const AdminOverviewScreen({super.key});

  void _navigateToTab(BuildContext context, int index) {
    if (index == 0) return;
    Widget target;
    if (index == 1) {
      target = const AdminDriverVerificationScreen();
    } else if (index == 2) {
      target = const AdminSafetyComplaintsScreen();
    } else {
      target = const AdminDemandAnalyticsScreen();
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
            selectedIndex: 0,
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
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'OPERATIONS OVERVIEW',
                                    style: TextStyle(
                                      color: Color(0xFF93C5FD),
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 0.6,
                                    ),
                                  ),
                                  SizedBox(height: 6),
                                  Text(
                                    'A safer campus, in motion.',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 22,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    'Consolidated campus operations snapshot · Friday, 7 November 2025',
                                    style: TextStyle(
                                      color: Color(0xFFCBD5E1),
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                              ElevatedButton(
                                onPressed: () => _navigateToTab(context, 1),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF155EEF),
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 12,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                child: const Text('Review drivers'),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 14),
                        const Row(
                          children: [
                            Expanded(
                              child: AdminKpiCard(
                                label: 'Bookings today',
                                value: '248',
                                sublabel: '+17.5% vs yesterday',
                                valueColor: Color(0xFF155EEF),
                              ),
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: AdminKpiCard(
                                label: 'Drivers online',
                                value: '38',
                                sublabel: '12 active · 4 available',
                              ),
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: AdminKpiCard(
                                label: 'Open safety reports',
                                value: '03',
                                sublabel: '1 high priority · simulated',
                                valueColor: Color(0xFFDC2626),
                              ),
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: AdminKpiCard(
                                label: 'Fare complaints',
                                value: '06',
                                sublabel: 'Median review: 38 mins',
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
                                      'Live booking monitor',
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w800,
                                        color: Color(0xFF0E1A2B),
                                      ),
                                    ),
                                    SizedBox(height: 2),
                                    Text(
                                      'Latest trips across both UPSI campuses',
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        color: Color(0xFF64748B),
                                      ),
                                    ),
                                    SizedBox(height: 12),
                                    _BookingMonitorRow(
                                      tripId: 'SR-1042',
                                      route: 'KHAR → Kampus Sultan Azlan Shah',
                                      fare: 'RM 7.80',
                                      status: 'In progress',
                                    ),
                                    _BookingMonitorRow(
                                      tripId: 'CP-2019',
                                      route: 'Proton City → KHAR',
                                      fare: 'RM 6.20',
                                      status: 'Completed',
                                    ),
                                    _BookingMonitorRow(
                                      tripId: 'SR-1041',
                                      route: 'Perdana Sultan Abdul Jalil → KSAB',
                                      fare: 'RM 8.50',
                                      status: 'Completed',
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
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Needs your attention',
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w800,
                                        color: Color(0xFF0E1A2B),
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    _AttentionTile(
                                      title: 'Driver applications',
                                      count: '8',
                                      onTap: () => _navigateToTab(context, 1),
                                    ),
                                    const SizedBox(height: 8),
                                    _AttentionTile(
                                      title: 'Safety reports',
                                      count: '3',
                                      onTap: () => _navigateToTab(context, 2),
                                    ),
                                    const SizedBox(height: 8),
                                    _AttentionTile(
                                      title: 'Fare complaints',
                                      count: '6',
                                      onTap: () => _navigateToTab(context, 2),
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

class _BookingMonitorRow extends StatelessWidget {
  final String tripId;
  final String route;
  final String fare;
  final String status;

  const _BookingMonitorRow({
    required this.tripId,
    required this.route,
    required this.fare,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          SizedBox(
            width: 68,
            child: Text(
              tripId,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Color(0xFF155EEF),
              ),
            ),
          ),
          Expanded(
            child: Text(
              route,
              style: const TextStyle(fontSize: 12.5, color: Color(0xFF0E1A2B)),
            ),
          ),
          Text(
            fare,
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: Color(0xFF0E1A2B),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            status,
            style: const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: Color(0xFF15803D),
            ),
          ),
        ],
      ),
    );
  }
}

class _AttentionTile extends StatelessWidget {
  final String title;
  final String count;
  final VoidCallback onTap;

  const _AttentionTile({
    required this.title,
    required this.count,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFF8FAFC),
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF0E1A2B),
                ),
              ),
              Text(
                count,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF155EEF),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}