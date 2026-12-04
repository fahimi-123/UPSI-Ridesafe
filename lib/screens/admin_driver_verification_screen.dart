import 'package:material_ui/material_ui.dart';
import '../widget/admin_checklist_row.dart';
import '../widget/admin_sidebar_nav.dart';
import 'admin_demand_analytics_screen.dart';
import 'admin_overview_screen.dart';
import 'admin_safety_complaints_screen.dart';

class AdminDriverVerificationScreen extends StatefulWidget {
  const AdminDriverVerificationScreen({super.key});

  @override
  State<AdminDriverVerificationScreen> createState() =>
      _AdminDriverVerificationScreenState();
}

class _AdminDriverVerificationScreenState
    extends State<AdminDriverVerificationScreen> {
  int _selectedApplicantIndex = 0;
  int _queueFilterIndex = 0; // 0 = Pending, 1 = Reviewed
  String _decisionStatus = 'Pending review';

  static const _applicants = [
    (
      name: 'Nur Aisyah',
      tag: 'Annual renewal',
      contact: '+60 12-••• 4821',
      vehicle: 'Perodua Axia · Silver · 4 seats',
      plate: 'BQF 2847',
      rating: '4.9/5 · 128 completed rides',
    ),
    (
      name: 'Muhammad Faris',
      tag: 'Vehicle update',
      contact: '+60 19-••• 3104',
      vehicle: 'Perodua Bezza · Grey · 4 seats',
      plate: 'VJK 5519',
      rating: '4.8/5 · 94 completed rides',
    ),
    (
      name: 'Haziq Roslan',
      tag: 'New application',
      contact: '+60 11-••• 7740',
      vehicle: 'Proton Saga · White · 4 seats',
      plate: 'WXY 1902',
      rating: 'New applicant',
    ),
    (
      name: 'Siti Nur Amina',
      tag: 'New application',
      contact: '+60 17-••• 6028',
      vehicle: 'Perodua Myvi · Blue · 4 seats',
      plate: 'AML 8321',
      rating: 'New applicant',
    ),
  ];

  void _navigateToTab(BuildContext context, int index) {
    if (index == 1) return;
    Widget target;
    if (index == 0) {
      target = const AdminOverviewScreen();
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
    final applicant = _applicants[_selectedApplicantIndex];
    final isApproved = _decisionStatus == 'Approved active';
    final isChangesRequested = _decisionStatus == 'Changes requested';

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AdminSidebarNav(
            selectedIndex: 1,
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
                                'TRUST / DRIVER VERIFICATION',
                                style: TextStyle(
                                  color: Color(0xFF93C5FD),
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.6,
                                ),
                              ),
                              SizedBox(height: 6),
                              Text(
                                'Trust starts with verification.',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                'Review driver identity and vehicle documents before approving access.',
                                style: TextStyle(
                                  color: Color(0xFFCBD5E1),
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 14),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 240,
                              child: Container(
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: const Color(0xFFE2E8F0)),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.stretch,
                                  children: [
                                    const Text(
                                      'Review queue',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w800,
                                        color: Color(0xFF0E1A2B),
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: ChoiceChip(
                                            label: const Text('Pending · 4'),
                                            selected: _queueFilterIndex == 0,
                                            onSelected: (_) => setState(
                                              () => _queueFilterIndex = 0,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 6),
                                        Expanded(
                                          child: ChoiceChip(
                                            label: const Text('Reviewed'),
                                            selected: _queueFilterIndex == 1,
                                            onSelected: (_) => setState(
                                              () => _queueFilterIndex = 1,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 10),
                                    ...List.generate(_applicants.length, (i) {
                                      final item = _applicants[i];
                                      final selected = i == _selectedApplicantIndex;
                                      return Padding(
                                        padding: const EdgeInsets.only(bottom: 8),
                                        child: Material(
                                          color: selected
                                              ? const Color(0xFFEAF1FB)
                                              : const Color(0xFFF8FAFC),
                                          borderRadius: BorderRadius.circular(10),
                                          child: InkWell(
                                            onTap: () => setState(() {
                                              _selectedApplicantIndex = i;
                                              _decisionStatus = 'Pending review';
                                            }),
                                            borderRadius: BorderRadius.circular(10),
                                            child: Container(
                                              padding: const EdgeInsets.all(10),
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(10),
                                                border: Border.all(
                                                  color: selected
                                                      ? const Color(0xFF155EEF)
                                                      : const Color(0xFFE2E8F0),
                                                ),
                                              ),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    item.name,
                                                    style: const TextStyle(
                                                      fontSize: 13,
                                                      fontWeight: FontWeight.w700,
                                                      color: Color(0xFF0E1A2B),
                                                    ),
                                                  ),
                                                  const SizedBox(height: 2),
                                                  Text(
                                                    item.tag,
                                                    style: const TextStyle(
                                                      fontSize: 11,
                                                      color: Color(0xFF64748B),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      );
                                    }),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.all(18),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: const Color(0xFFE2E8F0)),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.stretch,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          applicant.name,
                                          style: const TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.w800,
                                            color: Color(0xFF0E1A2B),
                                          ),
                                        ),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 4,
                                          ),
                                          decoration: BoxDecoration(
                                            color: isApproved
                                                ? const Color(0xFFE6F4EA)
                                                : isChangesRequested
                                                    ? const Color(0xFFFEF3C7)
                                                    : const Color(0xFFEAF1FB),
                                            borderRadius: BorderRadius.circular(999),
                                          ),
                                          child: Text(
                                            _decisionStatus,
                                            style: TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.w700,
                                              color: isApproved
                                                  ? const Color(0xFF15803D)
                                                  : isChangesRequested
                                                      ? const Color(0xFFB45309)
                                                      : const Color(0xFF155EEF),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 14),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            'Contact: ${applicant.contact}',
                                            style: const TextStyle(
                                              fontSize: 12,
                                              color: Color(0xFF475569),
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          child: Text(
                                            'Plate: ${applicant.plate}',
                                            style: const TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w700,
                                              color: Color(0xFF0E1A2B),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 6),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            'Vehicle: ${applicant.vehicle}',
                                            style: const TextStyle(
                                              fontSize: 12,
                                              color: Color(0xFF475569),
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          child: Text(
                                            'Record: ${applicant.rating}',
                                            style: const TextStyle(
                                              fontSize: 12,
                                              color: Color(0xFF475569),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 16),
                                    const Text(
                                      'Document checklist',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w800,
                                        color: Color(0xFF0E1A2B),
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    const AdminChecklistRow(
                                      title: 'Identity & profile photo',
                                      subtitle: 'MyKad & profile match reviewed',
                                      badgeText: 'Matched',
                                    ),
                                    const SizedBox(height: 8),
                                    const AdminChecklistRow(
                                      title: 'Driving licence',
                                      subtitle: 'Class D valid until 16 Jun 2027',
                                      badgeText: 'Valid',
                                    ),
                                    const SizedBox(height: 8),
                                    AdminChecklistRow(
                                      title: 'Vehicle registration',
                                      subtitle: '${applicant.plate} · Grant reviewed',
                                      badgeText: isChangesRequested ? 'Clarify' : 'Matched',
                                      badgeBg: isChangesRequested
                                          ? const Color(0xFFFEF3C7)
                                          : const Color(0xFFE6F4EA),
                                      badgeFg: isChangesRequested
                                          ? const Color(0xFFB45309)
                                          : const Color(0xFF15803D),
                                    ),
                                    const SizedBox(height: 8),
                                    const AdminChecklistRow(
                                      title: 'Vehicle & passenger cover',
                                      subtitle: 'Policy active · Demo verification',
                                      badgeText: 'Valid',
                                    ),
                                    const SizedBox(height: 16),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        OutlinedButton(
                                          onPressed: () {
                                            setState(() {
                                              _decisionStatus = 'Changes requested';
                                            });
                                          },
                                          child: const Text('Request changes'),
                                        ),
                                        const SizedBox(width: 10),
                                        ElevatedButton(
                                          onPressed: () {
                                            setState(() {
                                              _decisionStatus = 'Approved active';
                                            });
                                          },
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: const Color(0xFF155EEF),
                                            foregroundColor: Colors.white,
                                          ),
                                          child: const Text('Approve renewal'),
                                        ),
                                      ],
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