import 'package:material_ui/material_ui.dart';
import '../screens/my_bookings_screen.dart';
import '../screens/safety_centre_screen.dart';
import '../screens/student_home_screen.dart';
import '../screens/student_profile_screen.dart';

class RideSafeBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int>? onTap;

  const RideSafeBottomNav({
    super.key,
    required this.currentIndex,
    this.onTap,
  });

  void _handleTap(BuildContext context, int index) {
    if (index == 0) {
      if (currentIndex == 0) return;
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const StudentHomeScreen()),
        (route) => false,
      );
      return;
    }

    if (index == 1) {
      if (currentIndex == 1) return;
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const MyBookingsScreen()),
      );
      return;
    }

    if (index == 2) {
      if (currentIndex == 2) return;
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const SafetyCentreScreen()),
      );
      return;
    }

    if (index == 3) {
      if (currentIndex == 3) return;
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const StudentProfileScreen()),
      );
      return;
    }

    onTap?.call(index);
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: (index) => _handleTap(context, index),
      type: BottomNavigationBarType.fixed,
      selectedItemColor: const Color(0xFF155EEF),
      unselectedItemColor: const Color(0xFF64748B),
      selectedFontSize: 11,
      unselectedFontSize: 11,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.receipt_long_outlined), label: 'Rides'),
        BottomNavigationBarItem(icon: Icon(Icons.verified_user_outlined), label: 'Safety'),
        BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
      ],
    );
  }
}