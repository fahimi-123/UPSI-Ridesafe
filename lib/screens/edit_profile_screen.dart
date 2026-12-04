import 'package:material_ui/material_ui.dart';
import '../widget/profile_field_card.dart';
import '../widget/ridesafe_bottom_nav.dart';

class EditProfileScreen extends StatefulWidget {
  final String fullName;
  final String email;
  final String mobileNumber;
  final bool notificationsEnabled;

  const EditProfileScreen({
    super.key,
    this.fullName = 'Nur Amira Binti Rahman',
    this.email = 'nur.amira@siswa.upsi.edu.my',
    this.mobileNumber = '+60 12-345 6789',
    this.notificationsEnabled = true,
  });

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late bool _tripNotificationsEnabled;
  late TextEditingController _phoneController;

  @override
  void initState() {
    super.initState();
    _tripNotificationsEnabled = widget.notificationsEnabled;
    _phoneController = TextEditingController(text: widget.mobileNumber);
  }

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _editMobileNumber() async {
    final controller = TextEditingController(text: _phoneController.text);
    final updated = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Mobile number'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.phone,
          decoration: const InputDecoration(hintText: '+60 12-345 6789'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(dialogContext, controller.text.trim()),
            child: const Text('Update'),
          ),
        ],
      ),
    );
    controller.dispose();

    if (updated != null && updated.isNotEmpty) {
      setState(() => _phoneController.text = updated);
    }
  }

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
          'Edit profile',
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
            const Text(
              'Make RideSafe yours.',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.w800,
                color: Color(0xFF0E1A2B),
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Your university identity stays verified. Choose how we keep you updated.',
              style: TextStyle(fontSize: 12, color: Color(0xFF64748B)),
            ),
            const SizedBox(height: 14),
            ProfileFieldCard(
              label: 'FULL NAME · UNIVERSITY RECORD',
              value: widget.fullName,
            ),
            const SizedBox(height: 10),
            ProfileFieldCard(
              label: 'EMAIL · VERIFIED',
              value: widget.email,
            ),
            const SizedBox(height: 10),
            ProfileFieldCard(
              label: 'MOBILE NUMBER',
              value: _phoneController.text,
              onTap: _editMobileNumber,
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFFE6F4EA),
                borderRadius: BorderRadius.circular(14),
              ),
              child: InkWell(
                onTap: () => setState(
                  () => _tripNotificationsEnabled = !_tripNotificationsEnabled,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Trip notifications',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF0E1A2B),
                          ),
                        ),
                        Text(
                          _tripNotificationsEnabled ? 'Enabled' : 'Disabled',
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: _tripNotificationsEnabled
                                ? const Color(0xFF15803D)
                                : const Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    const Text(
                      'Booking and driver arrival updates.',
                      style: TextStyle(fontSize: 12, color: Color(0xFF475569)),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFFE6F4EA),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'You\'re in control of your data.',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF0E1A2B),
                    ),
                  ),
                  SizedBox(height: 3),
                  Text(
                    'Only share information needed for your journey. Reviewers can access reports only when authorized.',
                    style: TextStyle(fontSize: 11.5, color: Color(0xFF475569)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Profile changes saved.')),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF155EEF),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text(
                'Save changes',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const RideSafeBottomNav(currentIndex: 3),
    );
  }
}