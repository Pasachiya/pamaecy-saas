import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../config/theme.dart';
import 'patient_home_screen.dart';
import 'my_requests_screen.dart';
import 'patient_profile_screen.dart';

class PatientMainScreen extends StatefulWidget {
  const PatientMainScreen({super.key});
  @override
  State<PatientMainScreen> createState() => _PatientMainScreenState();
}

class _PatientMainScreenState extends State<PatientMainScreen> {
  int _index = 0;

  final _pages = const [
    PatientHomeScreen(),
    MyRequestsScreen(),
    PatientProfileScreen(),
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
                _NavItem(icon: Icons.map_rounded, label: 'Map', index: 0, current: _index,
                    color: AppColors.patientMid, onTap: (i) => setState(() => _index = i)),
                _NavItem(icon: Icons.receipt_long_rounded, label: 'Requests', index: 1, current: _index,
                    color: AppColors.patientMid, onTap: (i) => setState(() => _index = i)),
                _NavItem(icon: Icons.person_rounded, label: 'Profile', index: 2, current: _index,
                    color: AppColors.patientMid, onTap: (i) => setState(() => _index = i)),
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
  final int index;
  final int current;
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
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: selected ? color : AppColors.textSecondary,
                size: selected ? 22 : 20),
            if (selected) ...[
              const SizedBox(width: 6),
              Text(label, style: GoogleFonts.sora(
                fontSize: 13, fontWeight: FontWeight.w600, color: color,
              )),
            ],
          ],
        ),
      ),
    );
  }
}
