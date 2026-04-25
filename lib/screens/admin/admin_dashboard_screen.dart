import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../config/theme.dart';
import '../../data/demo_data.dart';
import '../../models/models.dart';
import '../../providers/providers.dart';
import '../../widgets/widgets.dart';
import '../auth/role_select_screen.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.read<AuthProvider>().currentUser!;
    final pharmacy = DemoData.getPharmacyById('ph001');
    final requestProv = context.watch<RequestProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Column(children: [
          // Gradient header
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft, end: Alignment.bottomRight,
                colors: [AppColors.adminGradient1, AppColors.adminGradient2],
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 30),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('Welcome back 👋', style: AppText.caption(Colors.white.withOpacity(0.7))),
                      Text(user.name, style: AppText.heading2(Colors.white)),
                    ]),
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
                  const SizedBox(height: 16),
                  // Pharmacy info card
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white.withOpacity(0.2)),
                    ),
                    child: Row(children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.local_pharmacy_rounded, color: Colors.white, size: 22),
                      ),
                      const SizedBox(width: 12),
                      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(pharmacy.name, style: AppText.bodyMedium(Colors.white)
                            .copyWith(fontWeight: FontWeight.w700)),
                        Text(pharmacy.district, style: AppText.caption(Colors.white.withOpacity(0.7))),
                      ])),
                      PackageBadge(status: pharmacy.status),
                    ]),
                  ),
                ]),
              ),
            ),
          ),

          // Stats grid
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Today\'s Overview', style: AppText.heading3(null)),
              const SizedBox(height: 12),
              GridView.count(
                crossAxisCount: 2, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.5,
                children: [
                  StatsCard(label: 'Active Requests', value: '${requestProv.activeCount}',
                      icon: Icons.inbox_rounded, color: AppColors.adminMid),
                  StatsCard(label: 'Avg Rating', value: '${pharmacy.rating} ⭐',
                      icon: Icons.star_rounded, color: AppColors.gold),
                  StatsCard(label: 'Staff Members', value: '${DemoData.staffMembers.length}/2',
                      icon: Icons.people_rounded, color: AppColors.patientMid),
                  StatsCard(label: 'Monthly Revenue', value: 'LKR ${(pharmacy.monthlyRevenue / 1000).toStringAsFixed(0)}K',
                      icon: Icons.payments_rounded, color: AppColors.staffMid),
                ],
              ),
              const SizedBox(height: 20),

              // Quick Actions
              Text('Quick Actions', style: AppText.heading3(null)),
              const SizedBox(height: 12),
              Row(children: [
                Expanded(child: _ActionCard(
                  icon: Icons.add_circle_rounded, label: 'Add Staff',
                  subtitle: '1 slot left', color: AppColors.patientMid,
                  onTap: () {},
                )),
                const SizedBox(width: 12),
                Expanded(child: _ActionCard(
                  icon: Icons.edit_rounded, label: 'Edit Profile',
                  subtitle: 'Update info', color: AppColors.adminMid,
                  onTap: () {},
                )),
                const SizedBox(width: 12),
                Expanded(child: _ActionCard(
                  icon: Icons.bar_chart_rounded, label: 'Analytics',
                  subtitle: 'View reports', color: AppColors.gold,
                  onTap: () {},
                )),
              ]),
              const SizedBox(height: 20),

              // Recent requests
              Row(children: [
                Text('Recent Requests', style: AppText.heading3(null)),
                const Spacer(),
                Text('View all', style: AppText.body(AppColors.adminMid)
                    .copyWith(fontWeight: FontWeight.w600)),
              ]),
              const SizedBox(height: 8),
              ...requestProv.pharmacyRequests.take(4).map((r) =>
                  _RequestRow(request: r)),
              const SizedBox(height: 20),

              // Leaderboard teaser
              Container(
                padding: const EdgeInsets.all(16),
                decoration: AppDecoration.gradientCard([const Color(0xFFF59E0B), const Color(0xFFEF4444)]),
                child: Row(children: [
                  const Icon(Icons.emoji_events_rounded, color: Colors.white, size: 32),
                  const SizedBox(width: 12),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('🏆 Rank #2 in Colombo', style: AppText.heading3(Colors.white)),
                    Text('Out of 47 active pharmacies this month',
                        style: AppText.caption(Colors.white.withOpacity(0.8))),
                  ])),
                ]),
              ),
              const SizedBox(height: 24),
            ]),
          ),
        ]),
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  final IconData icon;
  final String label, subtitle;
  final Color color;
  final VoidCallback onTap;

  const _ActionCard({required this.icon, required this.label, required this.subtitle,
    required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: AppDecoration.card(),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(height: 8),
          Text(label, style: AppText.bodyMedium(null).copyWith(fontSize: 13)),
          Text(subtitle, style: AppText.caption(null)),
        ]),
      ),
    );
  }
}

class _RequestRow extends StatelessWidget {
  final MedRequest request;
  const _RequestRow({required this.request});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(14),
      decoration: AppDecoration.card(),
      child: Row(children: [
        CircleAvatar(radius: 18, backgroundColor: AppColors.adminSurface,
          child: Text(request.patientName[0], style: AppText.label(AppColors.adminMid))),
        const SizedBox(width: 10),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(request.patientName, style: AppText.bodyMedium(null).copyWith(fontSize: 13)),
          Text(
            request.medicineNote.split('\n').first,
            style: AppText.caption(null), overflow: TextOverflow.ellipsis,
          ),
        ])),
        Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
          StatusBadge(status: request.status),
          const SizedBox(height: 3),
          Text(DemoData.timeAgo(request.createdAt), style: AppText.caption(null)),
        ]),
      ]),
    );
  }
}
