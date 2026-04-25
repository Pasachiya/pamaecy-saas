import 'package:flutter/material.dart';
import '../../config/theme.dart';
import '../../data/demo_data.dart';
import '../../models/models.dart';
import '../../widgets/widgets.dart';

class BillingScreen extends StatelessWidget {
  const BillingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final pharmacy = DemoData.getPharmacyById('ph001');

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            // Header
            Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft, end: Alignment.bottomRight,
                  colors: [AppColors.adminGradient1, AppColors.adminGradient2],
                ),
              ),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Billing & Subscription', style: AppText.heading2(Colors.white)),
                Text('MedPlus Pharmacy', style: AppText.body(Colors.white.withOpacity(0.7))),
              ]),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const SizedBox(height: 4),

                // Active package card
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: AppDecoration.gradientCard(
                      [AppColors.patientGradient1, AppColors.patientGradient2]),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Row(children: [
                      const Icon(Icons.verified_rounded, color: Colors.white, size: 20),
                      const SizedBox(width: 8),
                      Text('Active Package', style: AppText.heading3(Colors.white)),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text('PREMIUM', style: AppText.label(Colors.white).copyWith(fontSize: 10)),
                      ),
                    ]),
                    const SizedBox(height: 16),
                    Text('LKR 4,900', style: AppText.stat(Colors.white).copyWith(fontSize: 32)),
                    Text('/ month  •  Billed monthly', style: AppText.body(Colors.white.withOpacity(0.75))),
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(children: [
                        const Icon(Icons.calendar_today_rounded, color: Colors.white, size: 16),
                        const SizedBox(width: 8),
                        Text('Next billing: May 1, 2026',
                            style: AppText.body(Colors.white)),
                        const Spacer(),
                        Text('Active', style: AppText.label(AppColors.patientLight)),
                      ]),
                    ),
                  ]),
                ),
                const SizedBox(height: 16),

                // Revenue summary
                Row(children: [
                  Expanded(child: _RevenueCard(
                    label: 'This Month', value: 'LKR 185K',
                    change: '+12%', positive: true,
                    icon: Icons.trending_up_rounded, color: AppColors.active,
                  )),
                  const SizedBox(width: 12),
                  Expanded(child: _RevenueCard(
                    label: 'Total Requests', value: '1,240',
                    change: '+8%', positive: true,
                    icon: Icons.receipt_long_rounded, color: AppColors.adminMid,
                  )),
                ]),
                const SizedBox(height: 20),

                // Features included
                Text('What\'s included', style: AppText.heading3(null)),
                const SizedBox(height: 12),
                Container(
                  decoration: AppDecoration.card(),
                  child: Column(children: [
                    _FeatureTile(icon: Icons.map_rounded, label: 'Map Visibility',
                        desc: 'Appear on patient map with active badge', active: true),
                    _FeatureTile(icon: Icons.people_rounded, label: 'Staff Accounts',
                        desc: 'Up to 2 staff members per branch', active: true),
                    _FeatureTile(icon: Icons.star_rounded, label: 'Verified Reviews',
                        desc: 'Collect ratings from verified patients', active: true),
                    _FeatureTile(icon: Icons.bar_chart_rounded, label: 'Analytics Dashboard',
                        desc: 'Revenue & request insights', active: true),
                    _FeatureTile(icon: Icons.qr_code_rounded, label: 'QR Dispense',
                        desc: 'Verify pickups with patient QR scan', active: true),
                    _FeatureTile(icon: Icons.notifications_rounded, label: 'Push Notifications',
                        desc: 'Real-time alerts for new requests', active: true,
                        showBorder: false),
                  ]),
                ),
                const SizedBox(height: 20),

                // Package plans
                Text('Available Plans', style: AppText.heading3(null)),
                const SizedBox(height: 12),
                _PlanCard(
                  name: 'Trial', price: 'Free', duration: '30 days',
                  desc: 'Full access to all features. Map visible to patients.',
                  colors: [AppColors.gold, const Color(0xFFF97316)],
                  isCurrent: pharmacy.status == PackageStatus.trial,
                ),
                const SizedBox(height: 10),
                _PlanCard(
                  name: 'Premium Monthly', price: 'LKR 4,900', duration: '/month',
                  desc: 'Everything in Trial. Priority listing on map.',
                  colors: [AppColors.adminGradient1, AppColors.adminGradient2],
                  isCurrent: pharmacy.status == PackageStatus.active,
                ),
                const SizedBox(height: 10),
                _PlanCard(
                  name: 'Premium Annual', price: 'LKR 49,000', duration: '/year',
                  desc: 'Save LKR 9,800 vs monthly. Best value.',
                  colors: [AppColors.patientGradient1, AppColors.patientGradient2],
                  isCurrent: false,
                  badge: 'SAVE 17%',
                ),
                const SizedBox(height: 20),

                // Payment history
                Text('Payment History', style: AppText.heading3(null)),
                const SizedBox(height: 12),
                Container(
                  decoration: AppDecoration.card(),
                  child: Column(children: [
                    _PaymentRow(date: 'Apr 1, 2026', amount: 'LKR 4,900', status: 'Paid'),
                    _PaymentRow(date: 'Mar 1, 2026', amount: 'LKR 4,900', status: 'Paid'),
                    _PaymentRow(date: 'Feb 1, 2026', amount: 'LKR 4,900', status: 'Paid',
                        showBorder: false),
                  ]),
                ),
                const SizedBox(height: 24),
              ]),
            ),
          ]),
        ),
      ),
    );
  }
}

class _RevenueCard extends StatelessWidget {
  final String label, value, change;
  final bool positive;
  final IconData icon;
  final Color color;
  const _RevenueCard({required this.label, required this.value, required this.change,
    required this.positive, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppDecoration.card(),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Container(padding: const EdgeInsets.all(7),
            decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
            child: Icon(icon, color: color, size: 16)),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
            decoration: BoxDecoration(
              color: positive ? AppColors.active.withOpacity(0.1) : AppColors.statusRejected.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(change, style: AppText.caption(positive ? AppColors.active : AppColors.statusRejected)
                .copyWith(fontWeight: FontWeight.w700)),
          ),
        ]),
        const SizedBox(height: 10),
        Text(value, style: AppText.stat(AppColors.textPrimary).copyWith(fontSize: 20)),
        Text(label, style: AppText.caption(null)),
      ]),
    );
  }
}

class _FeatureTile extends StatelessWidget {
  final IconData icon;
  final String label, desc;
  final bool active, showBorder;
  const _FeatureTile({required this.icon, required this.label, required this.desc,
    required this.active, this.showBorder = true});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      ListTile(
        leading: Container(
          padding: const EdgeInsets.all(7),
          decoration: BoxDecoration(
            color: AppColors.patientMid.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: AppColors.patientMid, size: 16),
        ),
        title: Text(label, style: AppText.bodyMedium(null).copyWith(fontSize: 13)),
        subtitle: Text(desc, style: AppText.caption(null)),
        trailing: Icon(
          active ? Icons.check_circle_rounded : Icons.cancel_rounded,
          color: active ? AppColors.active : AppColors.textHint,
          size: 20,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
        dense: true,
      ),
      if (showBorder) Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Divider(height: 1, color: AppColors.divider),
      ),
    ]);
  }
}

class _PlanCard extends StatelessWidget {
  final String name, price, duration, desc;
  final List<Color> colors;
  final bool isCurrent;
  final String? badge;
  const _PlanCard({required this.name, required this.price, required this.duration,
    required this.desc, required this.colors, required this.isCurrent, this.badge});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: isCurrent ? AppDecoration.gradientCard(colors) : AppDecoration.card(),
      child: Row(children: [
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Text(name, style: AppText.bodyMedium(isCurrent ? Colors.white : null)
                .copyWith(fontWeight: FontWeight.w700)),
            if (badge != null) ...[
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                decoration: BoxDecoration(
                  color: isCurrent ? Colors.white.withOpacity(0.2) : AppColors.goldLight,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(badge!, style: AppText.caption(isCurrent ? Colors.white : AppColors.gold)
                    .copyWith(fontWeight: FontWeight.w700, fontSize: 9)),
              ),
            ],
            if (isCurrent) ...[
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text('Current Plan', style: AppText.label(Colors.white).copyWith(fontSize: 10)),
              ),
            ],
          ]),
          const SizedBox(height: 2),
          Text(desc, style: AppText.caption(isCurrent ? Colors.white.withOpacity(0.75) : null)),
        ])),
        const SizedBox(width: 12),
        Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
          Text(price, style: AppText.bodyMedium(isCurrent ? Colors.white : AppColors.adminMid)
              .copyWith(fontWeight: FontWeight.w700)),
          Text(duration, style: AppText.caption(isCurrent ? Colors.white.withOpacity(0.7) : null)),
        ]),
      ]),
    );
  }
}

class _PaymentRow extends StatelessWidget {
  final String date, amount, status;
  final bool showBorder;
  const _PaymentRow({required this.date, required this.amount, required this.status,
    this.showBorder = true});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.active.withOpacity(0.1), shape: BoxShape.circle),
          child: const Icon(Icons.receipt_rounded, color: AppColors.active, size: 16),
        ),
        title: Text(date, style: AppText.bodyMedium(null).copyWith(fontSize: 13)),
        subtitle: Text('Premium Monthly', style: AppText.caption(null)),
        trailing: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
          Text(amount, style: AppText.bodyMedium(AppColors.textPrimary)),
          Text(status, style: AppText.caption(AppColors.active)
              .copyWith(fontWeight: FontWeight.w600)),
        ]),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
        dense: true,
      ),
      if (showBorder) Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Divider(height: 1, color: AppColors.divider),
      ),
    ]);
  }
}
