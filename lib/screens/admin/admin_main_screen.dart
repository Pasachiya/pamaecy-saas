import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../config/theme.dart';
import 'admin_dashboard_screen.dart';
import 'staff_management_screen.dart';
import 'billing_screen.dart';

class AdminMainScreen extends StatefulWidget {
  const AdminMainScreen({super.key});
  @override
  State<AdminMainScreen> createState() => _AdminMainScreenState();
}

class _AdminMainScreenState extends State<AdminMainScreen> {
  int _index = 0;

  final _pages = const [
    AdminDashboardScreen(),
    StaffManagementScreen(),
    BillingScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_index],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20, offset: const Offset(0, -4),
          )],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _NavItem(icon: Icons.dashboard_rounded, label: 'Dashboard',
                    index: 0, current: _index,
                    color: AppColors.adminMid, onTap: (i) => setState(() => _index = i)),
                _NavItem(icon: Icons.people_rounded, label: 'Staff',
                    index: 1, current: _index,
                    color: AppColors.adminMid, onTap: (i) => setState(() => _index = i)),
                _NavItem(icon: Icons.credit_card_rounded, label: 'Billing',
                    index: 2, current: _index,
                    color: AppColors.adminMid, onTap: (i) => setState(() => _index = i)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final int index, current;
  final Color color;
  final void Function(int) onTap;

  const _NavItem({required this.icon, required this.label, required this.index,
    required this.current, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final selected = index == current;
    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(horizontal: selected ? 16 : 12, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? color.withOpacity(0.12) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(icon, color: selected ? color : AppColors.textSecondary,
              size: selected ? 22 : 20),
          if (selected) ...[
            const SizedBox(width: 6),
            Text(label, style: GoogleFonts.sora(
              fontSize: 13, fontWeight: FontWeight.w600, color: color,
            )),
          ],
        ]),
      ),
    );
  }
}
