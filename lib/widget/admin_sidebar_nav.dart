import 'package:material_ui/material_ui.dart';

class AdminSidebarNav extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelectTab;

  const AdminSidebarNav({
    super.key,
    required this.selectedIndex,
    required this.onSelectTab,
  });

  static const _navItems = [
    (icon: Icons.grid_view_outlined, label: 'Overview'),
    (icon: Icons.badge_outlined, label: 'Driver verification'),
    (icon: Icons.shield_outlined, label: 'Safety & complaints'),
    (icon: Icons.insights_outlined, label: 'Demand analytics'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      color: const Color(0xFF092047),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Row(
            children: [
              Icon(Icons.verified_user, color: Color(0xFF60A5FA), size: 20),
              SizedBox(width: 8),
              Text(
                'RideSafe',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          const Text(
            'ADMIN CONSOLE',
            style: TextStyle(
              color: Color(0xFF93C5FD),
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.7,
            ),
          ),
          const SizedBox(height: 10),
          ...List.generate(_navItems.length, (index) {
            final item = _navItems[index];
            final active = index == selectedIndex;
            return Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Material(
                color: active ? const Color(0xFF155EEF) : Colors.transparent,
                borderRadius: BorderRadius.circular(10),
                child: InkWell(
                  onTap: () => onSelectTab(index),
                  borderRadius: BorderRadius.circular(10),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    child: Row(
                      children: [
                        Icon(
                          item.icon,
                          size: 17,
                          color: active ? Colors.white : const Color(0xFFCBD5E1),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            item.label,
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                              color: active ? Colors.white : const Color(0xFFCBD5E1),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }),
          const Spacer(),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF102C5C),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '● Authorized access',
                  style: TextStyle(
                    color: Color(0xFF86EFAC),
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'University monitoring workspace',
                  style: TextStyle(color: Color(0xFFCBD5E1), fontSize: 10.5),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}