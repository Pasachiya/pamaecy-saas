import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../config/theme.dart';
import '../../models/models.dart';
import '../../providers/providers.dart';
import '../../widgets/widgets.dart';
import '../../data/demo_data.dart';

class MyRequestsScreen extends StatefulWidget {
  const MyRequestsScreen({super.key});
  @override
  State<MyRequestsScreen> createState() => _MyRequestsScreenState();
}

class _MyRequestsScreenState extends State<MyRequestsScreen> {
  String _filter = 'All';
  final _filters = ['All', 'Pending', 'Accepted', 'Ready', 'Completed', 'Rejected'];

  @override
  Widget build(BuildContext context) {
    final requests = context.watch<RequestProvider>().patientRequests;
    final filtered = _filter == 'All'
        ? requests
        : requests.where((r) => r.statusLabel == _filter).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Row(children: [
                Text('My Requests', style: AppText.heading2(null)),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.patientPrimary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text('${requests.length} total',
                      style: AppText.label(AppColors.patientPrimary)),
                ),
              ]),
            ),
            const SizedBox(height: 14),

            // Filter chips
            SizedBox(
              height: 36,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: _filters.map((f) {
                  final sel = f == _filter;
                  return GestureDetector(
                    onTap: () => setState(() => _filter = f),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(
                        color: sel ? AppColors.patientMid : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: sel ? AppColors.patientMid : AppColors.divider,
                        ),
                      ),
                      child: Text(f, style: AppText.label(
                          sel ? Colors.white : AppColors.textSecondary)),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 10),

            // List
            Expanded(
              child: filtered.isEmpty
                  ? Center(child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.receipt_long_rounded,
                            size: 56, color: AppColors.textSecondary.withOpacity(0.3)),
                        const SizedBox(height: 12),
                        Text('No $_filter requests',
                            style: AppText.body(null)),
                      ],
                    ))
                  : ListView.builder(
                      padding: const EdgeInsets.only(bottom: 20),
                      itemCount: filtered.length,
                      itemBuilder: (_, i) => _ExpandableRequestCard(request: filtered[i]),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ExpandableRequestCard extends StatefulWidget {
  final MedRequest request;
  const _ExpandableRequestCard({required this.request});

  @override
  State<_ExpandableRequestCard> createState() => _ExpandableRequestCardState();
}

class _ExpandableRequestCardState extends State<_ExpandableRequestCard> {
  bool _expanded = false;

  List<_TimelineStep> get _steps {
    final s = widget.request.status;
    return [
      _TimelineStep('Request Sent', Icons.send_rounded,
          true, DemoData.timeAgo(widget.request.createdAt)),
      _TimelineStep('Pharmacy Accepted', Icons.check_circle_rounded,
          s != RequestStatus.pending && s != RequestStatus.rejected,
          s == RequestStatus.rejected ? '' : '~2 mins after'),
      _TimelineStep('Medicine Ready', Icons.inventory_rounded,
          s == RequestStatus.ready || s == RequestStatus.completed,
          (s == RequestStatus.ready || s == RequestStatus.completed)
              ? 'Ready for pickup' : ''),
      _TimelineStep('Collected', Icons.celebration_rounded,
          s == RequestStatus.completed,
          s == RequestStatus.completed ? 'Transaction complete' : ''),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.request;
    return GestureDetector(
      onTap: () => setState(() => _expanded = !_expanded),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: AppDecoration.card(),
        child: Column(
          children: [
            // Main row
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Expanded(child: Text(r.pharmacyName,
                      style: AppText.bodyMedium(null).copyWith(fontWeight: FontWeight.w600))),
                  StatusBadge(status: r.status),
                  const SizedBox(width: 8),
                  Icon(_expanded ? Icons.expand_less_rounded : Icons.expand_more_rounded,
                      color: AppColors.textSecondary, size: 20),
                ]),
                const SizedBox(height: 6),
                Text(
                  r.medicineNote.split('\n').take(2).join(', ') +
                      (r.medicineNote.split('\n').length > 2 ? '...' : ''),
                  style: AppText.body(null),
                ),
                const SizedBox(height: 8),
                Row(children: [
                  const Icon(Icons.access_time_rounded, size: 13, color: AppColors.textSecondary),
                  const SizedBox(width: 4),
                  Text(DemoData.timeAgo(r.createdAt), style: AppText.caption(null)),
                  if (r.status == RequestStatus.accepted && r.readyInMinutes != null) ...[
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: AppColors.statusAccepted.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        const Icon(Icons.timer_rounded, size: 12, color: AppColors.statusAccepted),
                        const SizedBox(width: 4),
                        Text('Ready in ~${r.readyInMinutes} mins',
                            style: AppText.caption(AppColors.statusAccepted)
                                .copyWith(fontWeight: FontWeight.w600)),
                      ]),
                    ),
                  ],
                  if (r.status == RequestStatus.ready) ...[
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                            colors: [AppColors.patientGradient1, AppColors.patientGradient2]),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        const Icon(Icons.qr_code_rounded, size: 12, color: Colors.white),
                        const SizedBox(width: 4),
                        Text('Show QR at counter',
                            style: AppText.caption(Colors.white)
                                .copyWith(fontWeight: FontWeight.w600)),
                      ]),
                    ),
                  ],
                  if (r.amount != null) ...[
                    const Spacer(),
                    Text('LKR ${r.amount!.toStringAsFixed(0)}',
                        style: AppText.bodyMedium(AppColors.patientPrimary)),
                  ],
                ]),
                if (r.status == RequestStatus.rejected && r.rejectionReason != null) ...[
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.statusRejected.withOpacity(0.06),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: AppColors.statusRejected.withOpacity(0.2)),
                    ),
                    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      const Icon(Icons.info_outline_rounded,
                          size: 14, color: AppColors.statusRejected),
                      const SizedBox(width: 6),
                      Expanded(child: Text(r.rejectionReason!,
                          style: AppText.caption(AppColors.statusRejected))),
                    ]),
                  ),
                ],
              ]),
            ),

            // Expanded timeline
            if (_expanded) ...[
              Container(height: 1, color: AppColors.divider, margin: const EdgeInsets.symmetric(horizontal: 16)),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Request Timeline', style: AppText.label(null)),
                    const SizedBox(height: 14),
                    ..._steps.asMap().entries.map((e) {
                      final step = e.value;
                      final isLast = e.key == _steps.length - 1;
                      return _TimelineRow(step: step, isLast: isLast,
                          isRejected: r.status == RequestStatus.rejected && e.key > 0);
                    }),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _TimelineStep {
  final String label, subtitle;
  final IconData icon;
  final bool done;
  _TimelineStep(this.label, this.icon, this.done, this.subtitle);
}

class _TimelineRow extends StatelessWidget {
  final _TimelineStep step;
  final bool isLast, isRejected;
  const _TimelineRow({required this.step, required this.isLast, required this.isRejected});

  @override
  Widget build(BuildContext context) {
    final active = step.done && !isRejected;
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Column(children: [
        Container(
          width: 32, height: 32,
          decoration: BoxDecoration(
            color: active ? AppColors.patientMid : AppColors.divider,
            shape: BoxShape.circle,
          ),
          child: Icon(step.icon, color: active ? Colors.white : AppColors.textSecondary, size: 16),
        ),
        if (!isLast) Container(width: 2, height: 32, color: active ? AppColors.patientMid : AppColors.divider),
      ]),
      const SizedBox(width: 12),
      Expanded(child: Padding(
        padding: EdgeInsets.only(bottom: isLast ? 0 : 16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const SizedBox(height: 6),
          Text(step.label, style: AppText.bodyMedium(active ? AppColors.textPrimary : AppColors.textSecondary)),
          if (step.subtitle.isNotEmpty)
            Text(step.subtitle, style: AppText.caption(null)),
        ]),
      )),
    ]);
  }
}
