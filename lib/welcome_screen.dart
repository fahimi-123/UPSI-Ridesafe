import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import 'login_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  void _goToLogin(BuildContext context, AccountRole role) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => LoginScreen(initialRole: role)),
    );
  }

  Future<void> _openAdminPortal(BuildContext context) async {
    final Uri uri = Uri.parse('https://fahimi-123.github.io/UPSI-Ridesafe/');
    final bool launched = await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    );

    if (!launched && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open administrator portal.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'UPSI RideSafe',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                  ),
                  Icon(Icons.verified_user_outlined, color: Color(0xFF155EEF)),
                ],
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF0A224E),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'DESIGNED FOR THE UPSI COMMUNITY',
                      style: TextStyle(color: Color(0xFF93C5FD), fontSize: 11, fontWeight: FontWeight.w700),
                    ),
                    SizedBox(height: 14),
                    Text(
                      'Your campus.\nSafer journeys.',
                      style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w700, height: 1.15),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Verified people. Clear fares.\nSafer journeys, together.',
                      style: TextStyle(color: Color(0xFFCBD5E1), fontSize: 13.5),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFE9EEF6),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Column(
                  children: [
                    _RowItem('01', 'Verified drivers', 'Know your ride', Color(0xFF15803D)),
                    SizedBox(height: 10),
                    _RowItem('02', 'Upfront fares', 'No surprises', Color(0xFF1D4ED8)),
                    SizedBox(height: 10),
                    _RowItem('03', 'Safety first', "You're in control", Color(0xFF0F172A)),
                  ],
                ),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: () => _goToLogin(context, AccountRole.student),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF155EEF),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                child: const Text('Continue as student'),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () => _goToLogin(context, AccountRole.driver),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE5ECF6),
                  foregroundColor: const Color(0xFF155EEF),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                child: const Text('Continue as driver'),
              ),
              const SizedBox(height: 14),
              Align(
                alignment: Alignment.centerLeft,
                child: GestureDetector(
                  onTap: () => _openAdminPortal(context),
                  child: const Text(
                    'Administrator access ->',
                    style: TextStyle(
                      color: Color(0xFF155EEF),
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Software Engineering concept - Demo data\nProposed collaboration, not an official UPSI service.',
                style: TextStyle(color: Color(0xFF64748B), fontSize: 11.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RowItem extends StatelessWidget {
  final String num, title, tag;
  final Color color;
  const _RowItem(this.num, this.title, this.tag, this.color);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('$num   $title', style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w500)),
        Text(tag, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: color)),
      ],
    );
  }
}