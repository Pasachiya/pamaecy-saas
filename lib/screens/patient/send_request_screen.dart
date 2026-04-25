import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../config/theme.dart';
import '../../models/models.dart';
import '../../providers/providers.dart';
import '../../widgets/widgets.dart';

class SendRequestScreen extends StatefulWidget {
  final Pharmacy pharmacy;
  const SendRequestScreen({super.key, required this.pharmacy});

  @override
  State<SendRequestScreen> createState() => _SendRequestScreenState();
}

class _SendRequestScreenState extends State<SendRequestScreen> {
  final _noteCtrl = TextEditingController();
  bool _hasPrescription = false;
  bool _loading = false;

  void _submit() async {
    if (_noteCtrl.text.trim().isEmpty && !_hasPrescription) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please add a medicine note or prescription photo',
            style: AppText.body(Colors.white)),
          backgroundColor: AppColors.statusRejected,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
      );
      return;
    }
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 1200));
    if (!mounted) return;
    context.read<RequestProvider>().submitRequest(
      widget.pharmacy.id,
      widget.pharmacy.name,
      _hasPrescription
          ? 'Prescription photo attached\n${_noteCtrl.text.trim()}'
          : _noteCtrl.text.trim(),
    );
    setState(() => _loading = false);
    _showSuccess();
  }

  void _showSuccess() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Container(
              width: 72, height: 72,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.patientGradient1, AppColors.patientGradient2],
                ),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check_rounded, color: Colors.white, size: 36),
            ),
            const SizedBox(height: 20),
            Text('Request Sent! 🎉', style: AppText.heading2(null)),
            const SizedBox(height: 8),
            Text('Your prescription has been sent to\n${widget.pharmacy.name}.',
                style: AppText.body(null), textAlign: TextAlign.center),
            const SizedBox(height: 8),
            Text('They will confirm stock and reply shortly.',
                style: AppText.caption(null), textAlign: TextAlign.center),
            const SizedBox(height: 24),
            GradientButton(
              label: 'View My Requests',
              onTap: () {
                Navigator.of(context).popUntil((r) => r.isFirst);
              },
              colors: [AppColors.patientGradient1, AppColors.patientGradient2],
              width: double.infinity,
            ),
          ]),
        ),
      ),
    );
  }

  @override
  void dispose() { _noteCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Send Request'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // Pharmacy info banner
          Container(
            padding: const EdgeInsets.all(16),
            decoration: AppDecoration.gradientCard(
                [AppColors.patientGradient1, AppColors.patientGradient2]),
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
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Sending to', style: AppText.caption(Colors.white.withOpacity(0.75))),
                Text(widget.pharmacy.name, style: AppText.bodyMedium(Colors.white)
                    .copyWith(fontWeight: FontWeight.w700)),
                Text(widget.pharmacy.address,
                    style: AppText.caption(Colors.white.withOpacity(0.75))),
              ]),
            ]),
          ),
          const SizedBox(height: 20),

          // Upload prescription
          Text('Prescription Photo', style: AppText.label(null)),
          const SizedBox(height: 10),
          GestureDetector(
            onTap: () => setState(() => _hasPrescription = !_hasPrescription),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              height: 140,
              decoration: BoxDecoration(
                color: _hasPrescription ? AppColors.patientSurface : const Color(0xFFF8F9FC),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: _hasPrescription ? AppColors.patientMid : AppColors.divider,
                  width: _hasPrescription ? 2 : 1.5,
                  style: BorderStyle.solid,
                ),
              ),
              child: Center(
                child: _hasPrescription
                    ? Column(mainAxisSize: MainAxisSize.min, children: [
                        const Icon(Icons.image_rounded, color: AppColors.patientMid, size: 40),
                        const SizedBox(height: 8),
                        Text('prescription_photo.jpg',
                            style: AppText.bodyMedium(AppColors.patientPrimary)),
                        const SizedBox(height: 4),
                        Text('Tap to remove', style: AppText.caption(null)),
                      ])
                    : Column(mainAxisSize: MainAxisSize.min, children: [
                        Icon(Icons.add_photo_alternate_rounded,
                            color: AppColors.textSecondary.withOpacity(0.5), size: 40),
                        const SizedBox(height: 8),
                        Text('Tap to upload prescription',
                            style: AppText.body(null)),
                        const SizedBox(height: 4),
                        Text('JPEG, PNG supported • Optional',
                            style: AppText.caption(null)),
                      ]),
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Medicine notes
          Text('Medicine Notes', style: AppText.label(null)),
          const SizedBox(height: 10),
          TextField(
            controller: _noteCtrl,
            maxLines: 6,
            decoration: AppDecoration.inputField(
              hint: 'e.g. Amoxicillin 500mg × 10 tabs\nParacetamol 500mg × 20 tabs\n\nAny allergies or special requirements...',
            ).copyWith(alignLabelWithHint: true),
          ),
          const SizedBox(height: 16),

          // Info note
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.adminSurface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.adminMid.withOpacity(0.3)),
            ),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Icon(Icons.security_rounded, color: AppColors.adminMid, size: 18),
              const SizedBox(width: 10),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Your privacy is protected', style: AppText.label(AppColors.adminMid)),
                const SizedBox(height: 3),
                Text('The pharmacy can only see this request. Your full history and other details remain private.',
                    style: AppText.caption(null)),
              ])),
            ]),
          ),
          const SizedBox(height: 28),

          // Submit
          SizedBox(
            width: double.infinity,
            child: GradientButton(
              label: 'Send Request',
              icon: Icons.send_rounded,
              onTap: _submit,
              loading: _loading,
              colors: [AppColors.patientGradient1, AppColors.patientGradient2],
              width: double.infinity,
            ),
          ),
          const SizedBox(height: 20),
        ]),
      ),
    );
  }
}
