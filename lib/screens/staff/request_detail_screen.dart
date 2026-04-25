import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../config/theme.dart';
import '../../data/demo_data.dart';
import '../../models/models.dart';
import '../../providers/providers.dart';
import '../../widgets/widgets.dart';

class RequestDetailScreen extends StatefulWidget {
  final MedRequest request;
  const RequestDetailScreen({super.key, required this.request});

  @override
  State<RequestDetailScreen> createState() => _RequestDetailScreenState();
}

class _RequestDetailScreenState extends State<RequestDetailScreen> {
  late MedRequest _req;
  int _selectedMins = 15;
  bool _loading = false;

  final _readyOptions = [5, 10, 15, 20, 30, 45, 60];

  @override
  void initState() {
    super.initState();
    _req = widget.request;
  }

  void _accept() async {
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;
    context.read<RequestProvider>().acceptRequest(_req.id, _selectedMins);
    setState(() {
      _loading = false;
      _req = _req.copyWith(status: RequestStatus.accepted, readyInMinutes: _selectedMins);
    });
    _showSnack('Request accepted ✓', AppColors.statusAccepted);
  }

  void _markReady() async {
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;
    context.read<RequestProvider>().markReady(_req.id);
    setState(() {
      _loading = false;
      _req = _req.copyWith(status: RequestStatus.ready, readyInMinutes: 0);
    });
    _showSnack('Patient has been notified ✓', AppColors.statusReady);
  }

  void _markDispensed() async {
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;
    context.read<RequestProvider>().markDispensed(_req.id);
    setState(() {
      _loading = false;
      _req = _req.copyWith(status: RequestStatus.completed);
    });
    _showSnack('Transaction complete 🎉', AppColors.active);
  }

  void _reject() {
    final ctrl = TextEditingController(text: 'Medicine currently out of stock.');
    showModalBottomSheet(
      context: context, isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Reject Request', style: AppText.heading3(null)),
            const SizedBox(height: 6),
            Text('Provide a reason for the patient.', style: AppText.body(null)),
            const SizedBox(height: 16),
            TextField(controller: ctrl, maxLines: 3,
              decoration: AppDecoration.inputField(hint: 'Reason for rejection...')),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: GradientButton(
                label: 'Confirm Rejection',
                colors: [AppColors.statusRejected, const Color(0xFFEF4444)],
                onTap: () {
                  context.read<RequestProvider>().rejectRequest(_req.id, ctrl.text.trim());
                  setState(() => _req = _req.copyWith(
                      status: RequestStatus.rejected, rejectionReason: ctrl.text.trim()));
                  Navigator.pop(ctx);
                  _showSnack('Request rejected', AppColors.statusRejected);
                },
                width: double.infinity,
              ),
            ),
            const SizedBox(height: 8),
          ]),
        ),
      ),
    );
  }

  void _showSnack(String msg, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg, style: AppText.body(Colors.white)),
      backgroundColor: color,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Request Details'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // Status banner
          Container(
            padding: const EdgeInsets.all(14),
            decoration: AppDecoration.gradientCard(
                [AppColors.staffGradient1, AppColors.staffGradient2]),
            child: Row(children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.18), borderRadius: BorderRadius.circular(12)),
                child: const Icon(Icons.assignment_rounded, color: Colors.white, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Request #${_req.id}', style: AppText.body(Colors.white.withOpacity(0.75))),
                Text(DemoData.timeAgo(_req.createdAt),
                    style: AppText.bodyMedium(Colors.white)),
              ])),
              StatusBadge(status: _req.status),
            ]),
          ),
          const SizedBox(height: 16),

          // Patient info
          Text('Patient Information', style: AppText.heading3(null)),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: AppDecoration.card(),
            child: Row(children: [
              Container(
                width: 50, height: 50,
                decoration: BoxDecoration(gradient: staffGradient(), shape: BoxShape.circle),
                child: Center(child: Text(_req.patientName[0],
                    style: AppText.heading3(Colors.white))),
              ),
              const SizedBox(width: 14),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(_req.patientName, style: AppText.bodyMedium(null)
                    .copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 3),
                Row(children: [
                  const Icon(Icons.credit_card_rounded, size: 14, color: AppColors.textSecondary),
                  const SizedBox(width: 4),
                  Text(_req.patientNic, style: AppText.caption(null)),
                ]),
                const SizedBox(height: 3),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: AppColors.staffSurface, borderRadius: BorderRadius.circular(8)),
                  child: Text('Verified Patient', style: AppText.caption(AppColors.staffMid)
                      .copyWith(fontWeight: FontWeight.w600)),
                ),
              ]),
            ]),
          ),
          const SizedBox(height: 16),

          // Prescription
          Row(children: [
            Text('Prescription / Notes', style: AppText.heading3(null)),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.staffSurface, borderRadius: BorderRadius.circular(8)),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                const Icon(Icons.lock_rounded, size: 12, color: AppColors.staffMid),
                const SizedBox(width: 4),
                Text('Encrypted', style: AppText.caption(AppColors.staffMid)),
              ]),
            ),
          ]),
          const SizedBox(height: 10),

          // Prescription photo placeholder
          Container(
            height: 160,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF1F1F3A), Color(0xFF2D1B69)],
                begin: Alignment.topLeft, end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
              const Icon(Icons.image_rounded, color: Colors.white38, size: 48),
              const SizedBox(height: 8),
              Text('Prescription Image', style: AppText.body(Colors.white38)),
              Text('(Photo upload in production)', style: AppText.caption(Colors.white24)),
            ])),
          ),
          const SizedBox(height: 10),

          // Medicine notes
          Container(
            padding: const EdgeInsets.all(16),
            decoration: AppDecoration.card(),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Icon(Icons.medication_rounded, color: AppColors.staffMid, size: 18),
              const SizedBox(width: 12),
              Expanded(child: Text(_req.medicineNote,
                  style: AppText.body(null).copyWith(height: 1.6))),
            ]),
          ),

          // Rejection message
          if (_req.status == RequestStatus.rejected && _req.rejectionReason != null) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.statusRejected.withOpacity(0.06),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.statusRejected.withOpacity(0.2)),
              ),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Icon(Icons.info_outline_rounded, color: AppColors.statusRejected, size: 16),
                const SizedBox(width: 8),
                Expanded(child: Text(_req.rejectionReason!,
                    style: AppText.caption(AppColors.statusRejected))),
              ]),
            ),
          ],

          const SizedBox(height: 20),

          // Action section
          if (_req.status == RequestStatus.pending) ...[
            Text('Set Ready Time', style: AppText.heading3(null)),
            const SizedBox(height: 10),
            SizedBox(
              height: 44,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: _readyOptions.map((mins) {
                  final sel = mins == _selectedMins;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedMins = mins),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      decoration: BoxDecoration(
                        color: sel ? AppColors.staffMid : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: sel ? AppColors.staffMid : AppColors.divider),
                        boxShadow: sel ? [BoxShadow(
                          color: AppColors.staffMid.withOpacity(0.3),
                          blurRadius: 8, offset: const Offset(0, 3),
                        )] : null,
                      ),
                      child: Text('$mins min', style: AppText.label(sel ? Colors.white : AppColors.textSecondary)),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 16),
            Row(children: [
              Expanded(child: GestureDetector(
                onTap: _reject,
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    color: AppColors.statusRejected.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.statusRejected.withOpacity(0.3)),
                  ),
                  child: Center(child: Text('Reject', style: AppText.button(AppColors.statusRejected))),
                ),
              )),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: GradientButton(
                  label: 'Accept — $_selectedMins mins',
                  icon: Icons.check_rounded,
                  colors: [AppColors.staffGradient1, AppColors.staffGradient2],
                  loading: _loading,
                  onTap: _accept,
                  width: double.infinity,
                ),
              ),
            ]),
          ],

          if (_req.status == RequestStatus.accepted) ...[
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.statusAccepted.withOpacity(0.08),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.statusAccepted.withOpacity(0.3)),
              ),
              child: Row(children: [
                const Icon(Icons.timer_rounded, color: AppColors.statusAccepted, size: 18),
                const SizedBox(width: 8),
                Text('Promised ready in ~${_req.readyInMinutes} mins',
                    style: AppText.body(AppColors.statusAccepted)
                        .copyWith(fontWeight: FontWeight.w600)),
              ]),
            ),
            const SizedBox(height: 14),
            GradientButton(
              label: 'Mark as Ready for Pickup',
              icon: Icons.inventory_2_rounded,
              colors: [AppColors.patientGradient1, AppColors.patientGradient2],
              loading: _loading,
              onTap: _markReady,
              width: double.infinity,
            ),
          ],

          if (_req.status == RequestStatus.ready) ...[
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.statusReady.withOpacity(0.08),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.statusReady.withOpacity(0.3)),
              ),
              child: Row(children: [
                const Icon(Icons.notifications_active_rounded,
                    color: AppColors.statusReady, size: 18),
                const SizedBox(width: 8),
                Text('Patient has been notified to collect',
                    style: AppText.body(AppColors.statusReady)
                        .copyWith(fontWeight: FontWeight.w600)),
              ]),
            ),
            const SizedBox(height: 14),
            GradientButton(
              label: 'Confirm Dispensed (after QR scan)',
              icon: Icons.qr_code_scanner_rounded,
              colors: [AppColors.staffGradient1, AppColors.staffGradient2],
              loading: _loading,
              onTap: _markDispensed,
              width: double.infinity,
            ),
          ],

          if (_req.status == RequestStatus.completed)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                    colors: [AppColors.patientGradient1, AppColors.patientGradient2]),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(children: [
                const Icon(Icons.celebration_rounded, color: Colors.white, size: 24),
                const SizedBox(width: 12),
                Text('Transaction Complete 🎉', style: AppText.bodyMedium(Colors.white)
                    .copyWith(fontWeight: FontWeight.w700)),
              ]),
            ),

          const SizedBox(height: 32),
        ]),
      ),
    );
  }
}
