import 'package:flutter/material.dart';
import '../../config/theme.dart';
import '../../data/demo_data.dart';
import '../../models/models.dart';
import '../../widgets/widgets.dart';

class StaffManagementScreen extends StatefulWidget {
  const StaffManagementScreen({super.key});
  @override
  State<StaffManagementScreen> createState() => _StaffManagementScreenState();
}

class _StaffManagementScreenState extends State<StaffManagementScreen> {
  late List<StaffMember> _staff;

  @override
  void initState() {
    super.initState();
    _staff = List.from(DemoData.staffMembers);
  }

  void _showInviteDialog() {
    final nameCtrl  = TextEditingController();
    final emailCtrl = TextEditingController();
    showModalBottomSheet(
      context: context, isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                Text('Invite Staff Member', style: AppText.heading3(null)),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.patientSurface, borderRadius: BorderRadius.circular(10)),
                  child: Text('1 slot remaining', style: AppText.label(AppColors.patientPrimary)),
                ),
              ]),
              const SizedBox(height: 6),
              Text('Staff can view and respond to requests only.',
                  style: AppText.body(null)),
              const SizedBox(height: 20),
              Text('Full Name', style: AppText.label(null)),
              const SizedBox(height: 8),
              TextField(controller: nameCtrl,
                  decoration: AppDecoration.inputField(
                      hint: 'e.g. Kamal Perera', icon: Icons.person_rounded)),
              const SizedBox(height: 16),
              Text('Email Address', style: AppText.label(null)),
              const SizedBox(height: 8),
              TextField(controller: emailCtrl, keyboardType: TextInputType.emailAddress,
                  decoration: AppDecoration.inputField(
                      hint: 'staff@pharmacy.lk', icon: Icons.email_rounded)),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: GradientButton(
                  label: 'Send Invitation',
                  icon: Icons.send_rounded,
                  colors: [AppColors.adminGradient1, AppColors.adminGradient2],
                  onTap: () {
                    if (nameCtrl.text.isNotEmpty && emailCtrl.text.isNotEmpty) {
                      setState(() {
                        _staff.add(StaffMember(
                          id: 's_new',
                          name: nameCtrl.text,
                          email: emailCtrl.text,
                          role: 'Pharmacy Technician',
                          joinedAt: DateTime.now(),
                        ));
                      });
                      Navigator.pop(ctx);
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: Text('Invitation sent to ${emailCtrl.text}',
                            style: AppText.body(Colors.white)),
                        backgroundColor: AppColors.active,
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ));
                    }
                  },
                  width: double.infinity,
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  void _confirmRemove(StaffMember s) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('Remove Staff?', style: AppText.heading3(null)),
        content: Text('${s.name} will lose access to MedPlus Pharmacy.',
            style: AppText.body(null)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context),
              child: Text('Cancel', style: AppText.body(AppColors.textSecondary))),
          TextButton(
            onPressed: () {
              setState(() => _staff.removeWhere((m) => m.id == s.id));
              Navigator.pop(context);
            },
            child: Text('Remove', style: AppText.body(AppColors.statusRejected)
                .copyWith(fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final slotsUsed = _staff.length;
    final slotsMax  = 2;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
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
              Text('Staff Management', style: AppText.heading2(Colors.white)),
              Text('MedPlus Pharmacy', style: AppText.body(Colors.white.withOpacity(0.7))),
              const SizedBox(height: 16),
              // Slot progress
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.white.withOpacity(0.2)),
                ),
                child: Column(children: [
                  Row(children: [
                    Text('Staff Slots', style: AppText.label(Colors.white)),
                    const Spacer(),
                    Text('$slotsUsed / $slotsMax used',
                        style: AppText.label(Colors.white)),
                  ]),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: slotsUsed / slotsMax,
                      backgroundColor: Colors.white.withOpacity(0.2),
                      valueColor: AlwaysStoppedAnimation(
                        slotsUsed >= slotsMax ? AppColors.statusRejected : AppColors.patientLight,
                      ),
                      minHeight: 8,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    slotsUsed >= slotsMax
                        ? 'Maximum staff reached. Remove one to add another.'
                        : '${slotsMax - slotsUsed} slot${slotsMax - slotsUsed > 1 ? 's' : ''} remaining.',
                    style: AppText.caption(Colors.white.withOpacity(0.75)),
                  ),
                ]),
              ),
            ]),
          ),

          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
            child: Row(children: [
              Text('Current Staff', style: AppText.heading3(null)),
              const Spacer(),
              if (slotsUsed < slotsMax)
                GestureDetector(
                  onTap: _showInviteDialog,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      gradient: adminGradient(),
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [BoxShadow(
                        color: AppColors.adminPrimary.withOpacity(0.3),
                        blurRadius: 8, offset: const Offset(0, 3),
                      )],
                    ),
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      const Icon(Icons.person_add_rounded, color: Colors.white, size: 16),
                      const SizedBox(width: 6),
                      Text('Invite Staff', style: AppText.label(Colors.white)),
                    ]),
                  ),
                ),
            ]),
          ),

          Expanded(
            child: _staff.isEmpty
                ? Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
                    Icon(Icons.people_outline_rounded, size: 56,
                        color: AppColors.textSecondary.withOpacity(0.3)),
                    const SizedBox(height: 12),
                    Text('No staff members yet', style: AppText.body(null)),
                    const SizedBox(height: 8),
                    GestureDetector(
                      onTap: _showInviteDialog,
                      child: Text('Invite your first staff →',
                          style: AppText.body(AppColors.adminMid)
                              .copyWith(fontWeight: FontWeight.w600)),
                    ),
                  ]))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _staff.length,
                    itemBuilder: (_, i) => _StaffCard(
                      member: _staff[i],
                      onRemove: () => _confirmRemove(_staff[i]),
                    ),
                  ),
          ),

          // Role info banner
          Padding(
            padding: const EdgeInsets.all(16),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.adminSurface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.adminMid.withOpacity(0.3)),
              ),
              child: Row(children: [
                const Icon(Icons.info_outline_rounded, color: AppColors.adminMid, size: 18),
                const SizedBox(width: 10),
                Expanded(child: Text(
                  'Staff can only view and respond to requests. They cannot access billing or manage other staff.',
                  style: AppText.caption(null),
                )),
              ]),
            ),
          ),
        ]),
      ),
    );
  }
}

class _StaffCard extends StatelessWidget {
  final StaffMember member;
  final VoidCallback onRemove;
  const _StaffCard({required this.member, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: AppDecoration.card(),
      child: Row(children: [
        // Avatar
        Container(
          width: 48, height: 48,
          decoration: BoxDecoration(
            gradient: adminGradient(), shape: BoxShape.circle),
          child: Center(child: Text(
            member.name.split(' ').map((w) => w[0]).take(2).join(),
            style: AppText.bodyMedium(Colors.white).copyWith(fontWeight: FontWeight.w700),
          )),
        ),
        const SizedBox(width: 12),
        // Info
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Text(member.name, style: AppText.bodyMedium(null)
                .copyWith(fontWeight: FontWeight.w600)),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.active.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text('Active', style: AppText.caption(AppColors.active)
                  .copyWith(fontWeight: FontWeight.w600)),
            ),
          ]),
          const SizedBox(height: 2),
          Text(member.email, style: AppText.caption(null)),
          Text(member.role, style: AppText.caption(AppColors.adminMid)
              .copyWith(fontWeight: FontWeight.w500)),
        ])),
        // Actions
        Column(children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.adminSurface, borderRadius: BorderRadius.circular(8)),
            child: Text('Joined ${_formatDate(member.joinedAt)}',
                style: AppText.caption(AppColors.adminMid)),
          ),
          const SizedBox(height: 6),
          GestureDetector(
            onTap: onRemove,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.statusRejected.withOpacity(0.08),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text('Remove', style: AppText.caption(AppColors.statusRejected)
                  .copyWith(fontWeight: FontWeight.w600)),
            ),
          ),
        ]),
      ]),
    );
  }

  String _formatDate(DateTime dt) =>
      '${dt.day}/${dt.month}/${dt.year}';
}
