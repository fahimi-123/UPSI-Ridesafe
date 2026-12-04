import 'package:material_ui/material_ui.dart';
import '../widget/concept_preview_header.dart';
import '../widget/ridesafe_bottom_nav.dart';
import 'explore_next_screen.dart';

class DigitalWalletScreen extends StatelessWidget {
  final String balanceText;

  const DigitalWalletScreen({
    super.key,
    this.balanceText = 'RM 32.40',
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
          'Digital wallet',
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
            const ConceptPreviewHeader(
              headline: 'Cashless campus pay.',
              subtitle: 'Illustrative student wallet preview for future rides.',
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF0B2545),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'ILLUSTRATIVE WALLET BALANCE',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.6,
                      color: Color(0xFF93C5FD),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    balanceText,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'A simpler way to pay for campus journeys.',
                    style: TextStyle(fontSize: 12, color: Color(0xFFCBD5E1)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFE5E7EB)),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Built for student budgets.',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF0E1A2B),
                    ),
                  ),
                  SizedBox(height: 10),
                  _WalletRow(label: 'Proposed top-up methods', value: 'FPX · DuitNow'),
                  SizedBox(height: 6),
                  _WalletRow(label: 'Payments', value: 'Cashless ride fares'),
                  SizedBox(height: 6),
                  _WalletRow(label: 'Protection', value: 'PIN & clear receipts'),
                ],
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Sample activity',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w800,
                color: Color(0xFF0E1A2B),
              ),
            ),
            const SizedBox(height: 6),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFE5E7EB)),
              ),
              child: const Column(
                children: [
                  _WalletActivityRow(
                    title: 'Top-up · 6 Nov',
                    amount: '+ RM 20.00',
                    amountColor: Color(0xFF15803D),
                  ),
                  SizedBox(height: 8),
                  _WalletActivityRow(
                    title: 'Ride SR-1038 · 5 Nov',
                    amount: '- RM 6.50',
                    amountColor: Color(0xFF475569),
                  ),
                  SizedBox(height: 8),
                  _WalletActivityRow(
                    title: 'Carpool CP-2014 · 4 Nov',
                    amount: '- RM 3.90',
                    amountColor: Color(0xFF475569),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'No money is stored or transferred in this prototype. Payment integration is a future enhancement.',
              style: TextStyle(fontSize: 11, color: Color(0xFF64748B)),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const ExploreNextScreen()),
                );
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF155EEF),
                backgroundColor: const Color(0xFFE5E7EB).withValues(alpha: 0.55),
                side: BorderSide.none,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text(
                'Back to future features',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const RideSafeBottomNav(currentIndex: 3),
    );
  }
}

class _WalletRow extends StatelessWidget {
  final String label;
  final String value;

  const _WalletRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 12.5, color: Color(0xFF64748B)),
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

class _WalletActivityRow extends StatelessWidget {
  final String title;
  final String amount;
  final Color amountColor;

  const _WalletActivityRow({
    required this.title,
    required this.amount,
    required this.amountColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 12.5, color: Color(0xFF475569)),
        ),
        Text(
          amount,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
            color: amountColor,
          ),
        ),
      ],
    );
  }
}