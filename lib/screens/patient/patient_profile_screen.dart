import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../config/theme.dart';
import '../../providers/providers.dart';
import '../../widgets/widgets.dart';
import '../auth/role_select_screen.dart';

class PatientProfileScreen extends StatelessWidget {
  const PatientProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.read<AuthProvider>().currentUser!;
    final initials = user.name.split(' ').map((w) => w[0]).take(2).join();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header gradient
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(bottom: 32),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft, end: Alignment.bottomRight,
                  colors: [AppColors.patientGradient1, AppColors.patientGradient2],
                ),
              ),
              child: SafeArea(
                child: Column(children: [
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(children: [
                      Text('My Profile', style: AppText.heading2(Colors.white)),
                      const Spacer(),
                      GestureDetector(
                        onTap: () {
                          context.read<AuthProvider>().logout();
                          Navigator.of(context).pushAndRemoveUntil(
                            MaterialPageRoute(builder: (_) => const RoleSelectScreen()),
                            (_) => false,
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(Icons.logout_rounded, color: Colors.white, size: 18),
                        ),
                      ),
                    ]),
                  ),
                  const SizedBox(height: 24),
                  // Avatar
                  Container(
                    width: 80, height: 80,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 3),
                      boxShadow: [BoxShadow(
                        color: AppColors.patientPrimary.withOpacity(0.3),
                        blurRadius: 16,
                      )],
                    ),
                    child: Center(child: Text(initials, style: AppText.heading2(AppColors.patientPrimary))),
                  ),
                  const SizedBox(height: 12),
                  Text(user.name, style: AppText.heading3(Colors.white)),
                  const SizedBox(height: 4),
                  Text('NIC: ••••••••${user.nic?.substring(user.nic!.length - 4) ?? ''}',
                      style: AppText.body(Colors.white.withOpacity(0.75))),
                  const SizedBox(height: 4),
                  Text(user.phone ?? '', style: AppText.body(Colors.white.withOpacity(0.75))),
                ]),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(children: [
                const SizedBox(height: 8),

                // Health Card
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: AppDecoration.gradientCard(
                      [const Color(0xFF1B4FDE), const Color(0xFF0891B2)]),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Row(children: [
                      const Icon(Icons.favorite_rounded, color: Colors.white, size: 18),
                      const SizedBox(width: 8),
                      Text('Health Card', style: AppText.heading3(Colors.white)),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text('Emergency Info', style: AppText.label(Colors.white)
                            .copyWith(fontSize: 10)),
                      ),
                    ]),
                    const SizedBox(height: 16),
                    Row(children: [
                      _HealthChip(label: 'Blood Type', value: user.bloodType ?? 'O+',
                          color: Colors.red.shade300),
                      const SizedBox(width: 12),
                      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text('Allergies', style: AppText.caption(Colors.white.withOpacity(0.75))),
                        const SizedBox(height: 4),
                        Wrap(spacing: 6, runSpacing: 4,
                          children: user.allergies.map((a) => Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: Colors.red.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: Colors.red.shade300.withOpacity(0.5)),
                            ),
                            child: Text(a, style: AppText.caption(Colors.white)
                                .copyWith(fontWeight: FontWeight.w600)),
                          )).toList(),
                        ),
                      ])),
                    ]),
                  ]),
                ),
                const SizedBox(height: 16),

                // QR Code
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: AppDecoration.card(),
                  child: Column(children: [
                    Row(children: [
                      const Icon(Icons.qr_code_rounded, color: AppColors.patientPrimary, size: 20),
                      const SizedBox(width: 8),
                      Text('My Pickup QR Code', style: AppText.heading3(null)),
                    ]),
                    const SizedBox(height: 6),
                    Text('Show this to the pharmacy staff when collecting your medicine.',
                        style: AppText.body(null), textAlign: TextAlign.center),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.divider),
                      ),
                      child: QrImageView(
                        data: 'MEDIMAP:PATIENT:${user.nic}:${user.name}',
                        version: QrVersions.auto,
                        size: 160,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text('NIC: ${user.nic}', style: AppText.label(AppColors.textSecondary)),
                  ]),
                ),
                const SizedBox(height: 16),

                // Stats row
                Row(children: [
                  Expanded(child: _StatCard(value: '5', label: 'Total\nRequests',
                      icon: Icons.receipt_long_rounded, color: AppColors.patientMid)),
                  const SizedBox(width: 12),
                  Expanded(child: _StatCard(value: '1', label: 'Completed\nPickups',
                      icon: Icons.check_circle_rounded, color: AppColors.active)),
                  const SizedBox(width: 12),
                  Expanded(child: _StatCard(value: '4.5', label: 'Avg\nRating Given',
                      icon: Icons.star_rounded, color: AppColors.gold)),
                ]),
                const SizedBox(height: 16),

                // Settings list
                Container(
                  decoration: AppDecoration.card(),
                  child: Column(children: [
                    _SettingsTile(icon: Icons.edit_rounded, label: 'Edit Health Card',
                        color: AppColors.patientMid, onTap: () {}),
                    _SettingsTile(icon: Icons.notifications_rounded, label: 'Notification Settings',
                        color: AppColors.adminMid, onTap: () {}),
                    _SettingsTile(icon: Icons.security_rounded, label: 'Change PIN',
                        color: AppColors.staffMid, onTap: () {}),
                    _SettingsTile(icon: Icons.help_outline_rounded, label: 'Help & Support',
                        color: AppColors.gold, onTap: () {}, showBorder: false),
                  ]),
                ),
                const SizedBox(height: 32),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}

class _HealthChip extends StatelessWidget {
  final String label, value;
  final Color color;
  const _HealthChip({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Container(
        width: 60, height: 60,
        decoration: BoxDecoration(
          color: color.withOpacity(0.25),
          shape: BoxShape.circle,
          border: Border.all(color: color.withOpacity(0.4), width: 2),
        ),
        child: Center(child: Text(value,
            style: AppText.heading3(Colors.white).copyWith(fontSize: 18))),
      ),
      const SizedBox(height: 4),
      Text(label, style: AppText.caption(Colors.white.withOpacity(0.75))),
    ]);
  }
}

class _StatCard extends StatelessWidget {
  final String value, label;
  final IconData icon;
  final Color color;
  const _StatCard({required this.value, required this.label, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: AppDecoration.card(),
      child: Column(children: [
        Icon(icon, color: color, size: 22),
        const SizedBox(height: 6),
        Text(value, style: AppText.stat(color).copyWith(fontSize: 22)),
        Text(label, style: AppText.caption(null), textAlign: TextAlign.center),
      ]),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
  final bool showBorder;
  const _SettingsTile({required this.icon, required this.label, required this.color,
    required this.onTap, this.showBorder = true});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
          child: Icon(icon, color: color, size: 18),
        ),
        title: Text(label, style: AppText.bodyMedium(null)),
        trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.textSecondary),
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      ),
      if (showBorder) Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Divider(height: 1, color: AppColors.divider),
      ),
    ]);
  }
}
