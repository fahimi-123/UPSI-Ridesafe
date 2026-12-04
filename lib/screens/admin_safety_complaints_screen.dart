import 'package:material_ui/material_ui.dart';
import '../widget/admin_kpi_card.dart';
import '../widget/admin_sidebar_nav.dart';
import 'admin_demand_analytics_screen.dart';
import 'admin_driver_verification_screen.dart';
import 'admin_overview_screen.dart';

class AdminSafetyComplaintsScreen extends StatefulWidget {
  const AdminSafetyComplaintsScreen({super.key});

  @override
  State<AdminSafetyComplaintsScreen> createState() =>
      _AdminSafetyComplaintsScreenState();
}

class _AdminSafetyComplaintsScreenState
    extends State<AdminSafetyComplaintsScreen> {
  bool _incidentEscalated = false;
  bool _fareQueued = false;

  void _navigateToTab(BuildContext context, int index) {
    if (index == 2) return;
    Widget target;
    if (index == 0) {
      target = const AdminOverviewScreen();
    } else if (index == 1) {
      target = const AdminDriverVerificationScreen();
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
            selectedIndex: 2,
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
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'ACCOUNTABILITY / CASE MANAGEMENT',
                                style: TextStyle(
                                  color: Color(0xFF93C5FD),
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.6,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                _incidentEscalated
                                    ? 'Escalation recorded. Follow-up next.'
                                    : _fareQueued
                                        ? 'Fare review queued for follow-up.'
                                        : 'Every concern deserves a response.',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                'Triage safety incidents and review fare concerns with a clear audit trail.',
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
                                label: 'Open safety reports',
                                value: '03',
                                sublabel: '1 high priority',
                                valueColor: Color(0xFFDC2626),
                              ),
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: AdminKpiCard(
                                label: 'Fare complaints',
                                value: '06',
                                sublabel: '2 awaiting driver response',
                                valueColor: Color(0xFF155EEF),
                              ),
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: AdminKpiCard(
                                label: 'Median first response',
                                value: '11 min',
                                sublabel: 'This week · sample data',
                                valueColor: Color(0xFF15803D),
                              ),
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: AdminKpiCard(
                                label: 'Cases resolved',
                                value: '21',
                                sublabel: 'In the last 7 days',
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
                                    const Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'Safety incident · IN-021',
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w800,
                                            color: Color(0xFF0E1A2B),
                                          ),
                                        ),
                                        Text(
                                          'High priority',
                                          style: TextStyle(
                                            fontSize: 11.5,
                                            fontWeight: FontWeight.w700,
                                            color: Color(0xFFDC2626),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 10),
                                    const Text(
                                      'Unexpected route change',
                                      style: TextStyle(
                                        fontSize: 13.5,
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xFF0E1A2B),
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    const Text(
                                      'Driver: Nur Aisyah · BQF 2847  |  Route: KHAR → Kampus Sultan Azlan Shah',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Color(0xFF475569),
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        OutlinedButton(
                                          onPressed: () {
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              const SnackBar(
                                                content: Text('Viewing booking SR-1042.'),
                                              ),
                                            );
                                          },
                                          child: const Text('View booking'),
                                        ),
                                        const SizedBox(width: 10),
                                        ElevatedButton(
                                          onPressed: () {
                                            setState(() => _incidentEscalated = true);
                                          },
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: const Color(0xFF155EEF),
                                            foregroundColor: Colors.white,
                                          ),
                                          child: Text(
                                            _incidentEscalated
                                                ? 'Escalated'
                                                : 'Escalate case',
                                          ),
                                        ),
                                      ],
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
                                      'Fare complaint · FC-008',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w800,
                                        color: Color(0xFF0E1A2B),
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    const Text(
                                      'Expected: RM 7.80  ·  Reported: RM 9.00',
                                      style: TextStyle(
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xFF0E1A2B),
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    Align(
                                      alignment: Alignment.centerRight,
                                      child: ElevatedButton(
                                        onPressed: () {
                                          setState(() => _fareQueued = true);
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: const Color(0xFF155EEF),
                                          foregroundColor: Colors.white,
                                        ),
                                        child: Text(
                                          _fareQueued ? 'Queued' : 'Queue for review',
                                        ),
                                      ),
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