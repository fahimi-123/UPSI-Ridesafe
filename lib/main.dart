import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'screens/admin_overview_screen.dart';
import 'welcome_screen.dart';

void main() {
  runApp(const UpsiRideSafeApp());
}

class UpsiRideSafeApp extends StatelessWidget {
  const UpsiRideSafeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UPSI RideSafe',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF4F6FA),
      ),
      home: kIsWeb ? const AdminOverviewScreen() : const WelcomeScreen(),
    );
  }
}