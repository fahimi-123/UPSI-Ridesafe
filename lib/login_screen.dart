import 'package:material_ui/material_ui.dart';
import 'screens/rider_home_screen.dart';
import 'screens/student_home_screen.dart';

enum AccountRole { student, driver }

class LoginScreen extends StatefulWidget {
  final AccountRole initialRole;
  const LoginScreen({super.key, this.initialRole = AccountRole.student});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late AccountRole _role;
  late final TextEditingController _email;
  final _password = TextEditingController(text: 'password123');

  @override
  void initState() {
    super.initState();
    _role = widget.initialRole;
    _email = TextEditingController(text: _defaultEmail(_role));
  }

  String _defaultEmail(AccountRole role) => role == AccountRole.student
      ? 'nur.amira@siswa.upsi.edu.my'
      : 'aisyah.driver@example.com';

  String _nameFromEmail(String email, String fallback) {
    final localPart = email.split('@').first.trim();
    if (localPart.isEmpty) return fallback;
    final parts = localPart.split('.');
    final rawName = parts.first.trim();
    if (rawName.isEmpty) return fallback;
    return '${rawName[0].toUpperCase()}${rawName.substring(1)}';
  }

  void _setRole(AccountRole role) {
    setState(() {
      _role = role;
      _email.text = _defaultEmail(role);
    });
  }

  void _handleSignIn() {
    final isStudent = _role == AccountRole.student;
    final emailText = _email.text.trim();

    if (isStudent) {
      final studentName = _nameFromEmail(emailText, 'Amira');
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => StudentHomeScreen(studentName: studentName),
        ),
      );
      return;
    }

    final riderName = _nameFromEmail(emailText, 'Aisyah');
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => RiderHomeScreen(riderName: riderName),
      ),
    );
  }

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isStudent = _role == AccountRole.student;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.chevron_left),
                  ),
                  Text(
                    isStudent ? 'Student login' : 'Driver login',
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Text(
                'WELCOME BACK',
                style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF155EEF)),
              ),
              Text(
                isStudent ? 'Good to see you.' : 'Ready to drive?',
                style:
                    const TextStyle(fontSize: 28, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 4),
              Text(
                isStudent
                    ? 'Sign in to your student account.'
                    : 'Sign in to your registered driver account.',
                style: const TextStyle(color: Color(0xFF64748B), fontSize: 13.5),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: ChoiceChip(
                      label: const Text('Student account'),
                      selected: isStudent,
                      onSelected: (_) => _setRole(AccountRole.student),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ChoiceChip(
                      label: const Text('Driver account'),
                      selected: !isStudent,
                      onSelected: (_) => _setRole(AccountRole.driver),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _email,
                decoration: InputDecoration(
                  labelText: isStudent ? 'UPSI student email' : 'Registered email',
                  filled: true,
                  fillColor: const Color(0xFFE9EEF6),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _password,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: 'Password',
                  filled: true,
                  fillColor: const Color(0xFFE9EEF6),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Demo account is prefilled for this presentation.',
                style: TextStyle(fontSize: 12, color: Color(0xFF64748B)),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _handleSignIn,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF155EEF),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
                child: Text(isStudent ? 'Sign in securely' : 'Sign in as driver'),
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFE6F4EA),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Your community, protected.',
                      style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF15803D),
                          fontSize: 13),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      isStudent
                          ? 'Student accounts are linked to a university email. Your contact details stay private until you book.'
                          : 'Only approved drivers can accept student rides. Verification is reviewed by authorized administrators.',
                      style: const TextStyle(
                          fontSize: 12, color: Color(0xFF374151)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Back to account selection'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}