import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../config/theme.dart';
import '../../data/demo_data.dart';
import '../../models/models.dart';
import '../../providers/providers.dart';
import '../../widgets/widgets.dart';
import '../auth/role_select_screen.dart';
import 'request_detail_screen.dart';

class StaffDashboardScreen extends StatefulWidget {
  const StaffDashboardScreen({super.key});
  @override
  State<StaffDashboardScreen> createState() => _StaffDashboardScreenState();
}

class _StaffDashboardScreenState extends State<StaffDashboardScreen> {
  String _filter = 'All';
  final _filters = ['All', 'Pending', 'Accepted', 'Ready'];

  @override
  Widget build(BuildContext context) {
    final user = context.read<AuthProvider>().currentUser!;
    final requestProv = context.watch<RequestProvider>();
    final allReqs = requestProv.pharmacyRequests;
    final filtered = _filter == 'All'
        ? allReqs
        : allReqs.where((r) => r.statusLabel == _filter).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(children: [
          // Header
          Container(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft, end: Alignment.bottomRight,
                colors: [AppColors.staffGradient1, AppColors.staffGradient2],
              ),
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Good morning 👋', style: AppText.caption(Colors.white.withOpacity(0.7))),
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
              // Stats row
              Row(children: [
                _HeaderStat(value: '${requestProv.pendingRequests.length}',
                    label: 'Pending', color: AppColors.statusPending),
                const SizedBox(width: 12),
                _HeaderStat(value: '${requestProv.acceptedRequests.length}',
                    label: 'Accepted', color: AppColors.staffLight),
                const SizedBox(width: 12),
                _HeaderStat(
                  value: '${allReqs.where((r) => r.status == RequestStatus.ready).length}',
                  label: 'Ready', color: AppColors.patientLight,
                ),
              ]),
            ]),
          ),

          const SizedBox(height: 8),

          // Filter chips
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: SizedBox(
              height: 36,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: _filters.map((f) {
                  final sel = f == _filter;
                  final count = f == 'All' ? allReqs.length
                      : allReqs.where((r) => r.statusLabel == f).length;
                  return GestureDetector(
                    onTap: () => setState(() => _filter = f),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(
                        color: sel ? AppColors.staffMid : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: sel ? AppColors.staffMid : AppColors.divider),
                      ),
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        Text(f, style: AppText.label(sel ? Colors.white : AppColors.textSecondary)),
                        if (count > 0) ...[
                          const SizedBox(width: 5),
                          Container(
                            width: 18, height: 18,
                            decoration: BoxDecoration(
                              color: sel ? Colors.white.withOpacity(0.25) : AppColors.staffMid.withOpacity(0.1),
                              shape: BoxShape.circle,
                            ),
                            child: Center(child: Text('$count',
                                style: AppText.caption(sel ? Colors.white : AppColors.staffMid)
                                    .copyWith(fontSize: 10, fontWeight: FontWeight.w700))),
                          ),
                        ],
                      ]),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),

          // Request list
          Expanded(
            child: filtered.isEmpty
                ? Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
                    Icon(Icons.inbox_rounded, size: 56,
                        color: AppColors.textSecondary.withOpacity(0.3)),
                    const SizedBox(height: 12),
                    Text('No $_filter requests', style: AppText.body(null)),
                  ]))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    itemCount: filtered.length,
                    itemBuilder: (_, i) => _StaffRequestCard(
                      request: filtered[i],
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) =>
                            RequestDetailScreen(request: filtered[i])),
                      ).then((_) => setState(() {})),
                    ),
                  ),
          ),
        ]),
      ),
    );
  }
}

class _HeaderStat extends StatelessWidget {
  final String value, label;
  final Color color;
  const _HeaderStat({required this.value, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.12),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withOpacity(0.2)),
        ),
        child: Column(children: [
          Text(value, style: AppText.stat(Colors.white).copyWith(fontSize: 24)),
          Text(label, style: AppText.caption(Colors.white.withOpacity(0.75))),
        ]),
      ),
    );
  }
}

class _StaffRequestCard extends StatelessWidget {
  final MedRequest request;
  final VoidCallback onTap;
  const _StaffRequestCard({required this.request, required this.onTap});

  Color get _urgencyColor {
    final mins = DateTime.now().difference(request.createdAt).inMinutes;
    if (request.status == RequestStatus.ready) return AppColors.statusReady;
    if (request.status == RequestStatus.accepted) return AppColors.statusAccepted;
    if (mins > 20) return AppColors.statusRejected;
    if (mins > 10) return AppColors.statusPending;
    return AppColors.active;
  }

  String get _urgencyLabel {
    final mins = DateTime.now().difference(request.createdAt).inMinutes;
    if (request.status == RequestStatus.ready) return 'Ready';
    if (request.status == RequestStatus.accepted) return 'In Progress';
    if (mins > 20) return '🔴 Overdue';
    if (mins > 10) return '🟡 Waiting';
    return '🟢 New';
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: AppDecoration.card(borderColor:
            request.status == RequestStatus.pending
                ? _urgencyColor.withOpacity(0.3) : null),
        child: Column(children: [
          // Urgency bar
          if (request.status == RequestStatus.pending)
            Container(
              height: 4,
              decoration: BoxDecoration(
                color: _urgencyColor,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                // Patient avatar
                Container(
                  width: 44, height: 44,
                  decoration: BoxDecoration(
                    gradient: staffGradient(), shape: BoxShape.circle),
                  child: Center(child: Text(request.patientName[0],
                      style: AppText.bodyMedium(Colors.white)
                          .copyWith(fontWeight: FontWeight.w700))),
                ),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(request.patientName, style: AppText.bodyMedium(null)
                      .copyWith(fontWeight: FontWeight.w600)),
                  Text('NIC: ${request.patientNic}', style: AppText.caption(null)),
                ])),
                Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                  StatusBadge(status: request.status),
                  const SizedBox(height: 4),
                  Text(_urgencyLabel, style: AppText.caption(null).copyWith(fontSize: 10)),
                ]),
              ]),
              const SizedBox(height: 12),

              // Medicine summary
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.staffSurface,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Icon(Icons.medication_rounded, color: AppColors.staffMid, size: 16),
                  const SizedBox(width: 8),
                  Expanded(child: Text(
                    request.medicineNote,
                    style: AppText.body(AppColors.textPrimary)
                        .copyWith(height: 1.5, fontSize: 13),
                    maxLines: 3, overflow: TextOverflow.ellipsis,
                  )),
                ]),
              ),
              const SizedBox(height: 10),

              Row(children: [
                const Icon(Icons.access_time_rounded, size: 13, color: AppColors.textSecondary),
                const SizedBox(width: 4),
                Text(DemoData.timeAgo(request.createdAt), style: AppText.caption(null)),
                const Spacer(),
                // Quick action buttons for pending
                if (request.status == RequestStatus.pending) ...[
                  _QuickBtn(label: 'Reject', color: AppColors.statusRejected,
                      onTap: () => _quickReject(context, request)),
                  const SizedBox(width: 8),
                  _QuickBtn(label: 'Accept', color: AppColors.staffMid, filled: true,
                      onTap: () => _quickAccept(context, request)),
                ],
                if (request.status == RequestStatus.accepted)
                  _QuickBtn(label: 'Mark Ready ✓', color: AppColors.statusReady, filled: true,
                      onTap: () {
                        context.read<RequestProvider>().markReady(request.id);
                      }),
                if (request.status == RequestStatus.ready)
                  _QuickBtn(label: 'View QR', color: AppColors.staffMid, filled: true,
                      onTap: onTap),
              ]),
            ]),
          ),
        ]),
      ),
    );
  }

  void _quickAccept(BuildContext context, MedRequest req) {
    context.read<RequestProvider>().acceptRequest(req.id, 15);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text('Request accepted — Ready in ~15 mins'),
      backgroundColor: AppColors.statusAccepted,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ));
  }

  void _quickReject(BuildContext context, MedRequest req) {
    context.read<RequestProvider>().rejectRequest(req.id, 'Medicine currently out of stock.');
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: const Text('Request rejected'),
      backgroundColor: AppColors.statusRejected,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ));
  }
}

class _QuickBtn extends StatelessWidget {
  final String label;
  final Color color;
  final VoidCallback onTap;
  final bool filled;
  const _QuickBtn({required this.label, required this.color,
    required this.onTap, this.filled = false});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: filled ? color : color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(8),
          border: filled ? null : Border.all(color: color.withOpacity(0.3)),
        ),
        child: Text(label, style: AppText.label(filled ? Colors.white : color)),
      ),
    );
  }
}
