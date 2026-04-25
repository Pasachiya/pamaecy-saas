import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../config/theme.dart';
import 'patient_login_screen.dart';
import 'pharmacy_login_screen.dart';

class RoleSelectScreen extends StatelessWidget {
  const RoleSelectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                // Header
                Row(children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      gradient: patientGradient(),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(Icons.local_pharmacy_rounded, color: Colors.white, size: 24),
                  ),
                  const SizedBox(width: 12),
                  Text('MediMap', style: GoogleFonts.sora(
                    fontSize: 24, fontWeight: FontWeight.w700,
                    color: AppColors.patientPrimary,
                  )),
                ]),
                const SizedBox(height: 32),
                Text('Welcome back 👋', style: AppText.heading1(null)),
                const SizedBox(height: 8),
                Text('Select your role to continue',
                    style: AppText.body(null)),
                const SizedBox(height: 36),

                // Patient Card
                _RoleCard(
                  gradient: [AppColors.patientGradient1, AppColors.patientGradient2],
                  icon: Icons.person_rounded,
                  title: 'Patient',
                  subtitle: 'Find pharmacies, send prescriptions\nand track your medicine.',
                  tag: 'Login with NIC',
                  tagColor: AppColors.patientLight,
                  onTap: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const PatientLoginScreen())),
                ),
                const SizedBox(height: 16),

                // Admin Card
                _RoleCard(
                  gradient: [AppColors.adminGradient1, AppColors.adminGradient2],
                  icon: Icons.admin_panel_settings_rounded,
                  title: 'Pharmacy Admin',
                  subtitle: 'Manage your branch, staff, billing\nand pharmacy profile.',
                  tag: 'Full Access',
                  tagColor: AppColors.adminLight,
                  onTap: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const PharmacyLoginScreen(isAdmin: true))),
                ),
                const SizedBox(height: 16),

                // Staff Card
                _RoleCard(
                  gradient: [AppColors.staffGradient1, AppColors.staffGradient2],
                  icon: Icons.badge_rounded,
                  title: 'Pharmacy Staff',
                  subtitle: 'Handle incoming requests, confirm\nstock and dispense medicine.',
                  tag: 'Request View',
                  tagColor: AppColors.staffLight,
                  onTap: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const PharmacyLoginScreen(isAdmin: false))),
                ),
                const SizedBox(height: 32),

                // Footer
                Center(
                  child: Text('Protected by JWT + AES-256 encryption',
                      style: AppText.caption(null).copyWith(
                        color: AppColors.textSecondary.withOpacity(0.6),
                      )),
                ),
                const SizedBox(height: 8),
                Center(
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    Icon(Icons.lock_rounded, size: 12, color: AppColors.textSecondary.withOpacity(0.4)),
                    const SizedBox(width: 4),
                    Text('HIPAA-ready architecture',
                        style: AppText.caption(null).copyWith(
                          color: AppColors.textSecondary.withOpacity(0.4),
                        )),
                  ]),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RoleCard extends StatefulWidget {
  final List<Color> gradient;
  final IconData icon;
  final String title;
  final String subtitle;
  final String tag;
  final Color tagColor;
  final VoidCallback onTap;

  const _RoleCard({
    required this.gradient, required this.icon, required this.title,
    required this.subtitle, required this.tag, required this.tagColor,
    required this.onTap,
  });

  @override
  State<_RoleCard> createState() => _RoleCardState();
}

class _RoleCardState extends State<_RoleCard> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 120));
    _scale = Tween<double>(begin: 1.0, end: 0.97)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _ctrl.forward(),
      onTapUp: (_) { _ctrl.reverse(); widget.onTap(); },
      onTapCancel: () => _ctrl.reverse(),
      child: ScaleTransition(
        scale: _scale,
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: AppDecoration.gradientCard(widget.gradient),
          child: Row(
            children: [
              // Icon circle
              Container(
                width: 60, height: 60,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.18),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: Colors.white.withOpacity(0.25), width: 1.5),
                ),
                child: Icon(widget.icon, color: Colors.white, size: 28),
              ),
              const SizedBox(width: 16),
              // Text
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      Text(widget.title, style: GoogleFonts.sora(
                        fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white,
                      )),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(widget.tag, style: GoogleFonts.dmSans(
                          fontSize: 10, fontWeight: FontWeight.w600,
                          color: Colors.white,
                        )),
                      ),
                    ]),
                    const SizedBox(height: 4),
                    Text(widget.subtitle, style: GoogleFonts.dmSans(
                      fontSize: 13, color: Colors.white.withOpacity(0.80), height: 1.4,
                    )),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.18),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 18),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
