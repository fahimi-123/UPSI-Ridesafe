import 'package:material_ui/material_ui.dart';
import '../widget/ridesafe_map_widget.dart';
import 'book_ride_screen.dart';
import 'find_carpool_screen.dart';
import 'my_bookings_screen.dart';
import 'safety_centre_screen.dart';
import 'student_profile_screen.dart';
import 'upsi_shuttle_screen.dart';

class StudentHomeScreen extends StatefulWidget {
  final String studentName;

  const StudentHomeScreen({
    super.key,
    this.studentName = 'Amira',
  });

  @override
  State<StudentHomeScreen> createState() => _StudentHomeScreenState();
}

class _StudentHomeScreenState extends State<StudentHomeScreen> {
  int _selectedIndex = 0;

  void _openBookRide({String initialMode = 'Carpool'}) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BookRideScreen(
          studentName: widget.studentName,
          rideMode: initialMode,
        ),
      ),
    );
  }

  void _openCarpoolSelected() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const FindCarpoolScreen(),
      ),
    );
  }

  void _openUpsiShuttle() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const UpsiShuttleScreen()),
    );
  }

  void _openMyBookings() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const MyBookingsScreen()),
    );
  }

  void _openSafetyCentre() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const SafetyCentreScreen()),
    );
  }

  void _openStudentProfile() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => StudentProfileScreen(studentName: widget.studentName),
      ),
    );
  }

  Widget _buildHomeTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'UPSI RideSafe',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF0E1A2B),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF1FB),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(
                  Icons.verified_user_outlined,
                  size: 18,
                  color: Color(0xFF0B4F9C),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Text(
            'FRIDAY, 7 NOVEMBER',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.6,
              color: Color(0xFF6B7280),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Hi ${widget.studentName}, where to?',
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: Color(0xFF0E1A2B),
              height: 1.15,
            ),
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFF0B4F9C),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'A safer ride starts here.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => _openBookRide(initialMode: 'Carpool'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF0B4F9C),
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Where are you going?',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                          ),
                        ),
                        SizedBox(width: 8),
                        Icon(Icons.arrow_forward, size: 18),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _QuickModeCard(
                  title: 'Carpool',
                  subtitle: 'From RM3.90',
                  onTap: _openCarpoolSelected,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _QuickModeCard(
                  title: 'Schedule',
                  subtitle: 'Plan ahead',
                  onTap: () => _openBookRide(initialMode: 'Schedule'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _QuickModeCard(
                  title: 'Shuttle',
                  subtitle: 'Coming next',
                  onTap: _openUpsiShuttle,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Text(
            'Around your campus',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: Color(0xFF0E1A2B),
            ),
          ),
          const SizedBox(height: 10),
          GestureDetector(
            onTap: () => _openBookRide(initialMode: 'Carpool'),
            child: const RideSafeMapWidget(
              pickupPoint: RideSafeMapWidget.kDefaultPickup,
              destinationPoint: RideSafeMapWidget.kDefaultDestination,
              pickupLabel: 'KHAR',
              destinationLabel: 'Kampus Sultan Idris',
              height: 165,
              interactive: false,
            ),
          ),
          const SizedBox(height: 14),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFE7F3EE),
              borderRadius: BorderRadius.circular(14),
            ),
            child: InkWell(
              onTap: _openSafetyCentre,
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Verified drivers. Every journey.',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1D6B4B),
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'View safety tools and trusted contacts →',
                    style: TextStyle(
                      fontSize: 13,
                      color: Color(0xFF2D5A47),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlaceholderTab(String title, String subtitle) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: Color(0xFF0E1A2B),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Color(0xFF6B7280)),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tabs = [
      _buildHomeTab(),
      _buildPlaceholderTab('Rides', 'Your active and past UPSI RideSafe trips.'),
      _buildPlaceholderTab('Safety', 'Emergency SOS, live trip share & trusted contacts.'),
      _buildPlaceholderTab('Profile', 'Student ID & account settings for ${widget.studentName}.'),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF6F7F9),
      body: SafeArea(child: tabs[_selectedIndex]),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          if (index == 1) {
            _openMyBookings();
            return;
          }
          if (index == 2) {
            _openSafetyCentre();
            return;
          }
          if (index == 3) {
            _openStudentProfile();
            return;
          }
          setState(() => _selectedIndex = index);
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF0B4F9C),
        unselectedItemColor: const Color(0xFF6B7280),
        selectedFontSize: 12,
        unselectedFontSize: 12,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long_outlined),
            activeIcon: Icon(Icons.receipt_long),
            label: 'Rides',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.verified_user_outlined),
            activeIcon: Icon(Icons.verified_user),
            label: 'Safety',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class _QuickModeCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _QuickModeCard({
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFFE5E7EB)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF0E1A2B),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF6B7280),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}