import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

class AdminPortalButton extends StatelessWidget {
  final String url;
  final String label;

  const AdminPortalButton({
    super.key,
    this.url = 'https://example.com',
    this.label = 'Administrator access',
  });

  Future<void> _launchPortal(BuildContext context) async {
    final Uri uri = Uri.parse(url);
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
    return OutlinedButton(
      onPressed: () => _launchPortal(context),
      style: OutlinedButton.styleFrom(
        foregroundColor: const Color(0xFF155EEF),
        backgroundColor: Colors.white,
        side: const BorderSide(color: Color(0xFFCBD5E1)),
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: Text(
        label,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
      ),
    );
  }
}