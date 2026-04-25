import 'package:flutter/material.dart';
import '../../config/theme.dart';
import '../../widgets/widgets.dart';

class ScanQrScreen extends StatefulWidget {
  const ScanQrScreen({super.key});
  @override
  State<ScanQrScreen> createState() => _ScanQrScreenState();
}

class _ScanQrScreenState extends State<ScanQrScreen>
    with SingleTickerProviderStateMixin {
  bool _scanning = false;
  bool _scanned = false;
  late AnimationController _lineCtrl;
  late Animation<double> _lineAnim;

  @override
  void initState() {
    super.initState();
    _lineCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1800))
      ..repeat(reverse: true);
    _lineAnim = Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(parent: _lineCtrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _lineCtrl.dispose();
    super.dispose();
  }

  void _startScan() async {
    setState(() { _scanning = true; _scanned = false; });
    await Future.delayed(const Duration(milliseconds: 2500));
    if (!mounted) return;
    setState(() { _scanning = false; _scanned = true; });
    _showResult();
  }

  void _showResult() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          // Success icon
          Container(
            width: 72, height: 72,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                  colors: [AppColors.patientGradient1, AppColors.patientGradient2]),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.check_rounded, color: Colors.white, size: 36),
          ),
          const SizedBox(height: 16),
          Text('Patient Verified ✓', style: AppText.heading2(null)),
          const SizedBox(height: 6),
          Text('QR Code scanned successfully', style: AppText.body(null)),
          const SizedBox(height: 20),

          // Patient info card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: AppDecoration.card(),
            child: Column(children: [
              _InfoRow(icon: Icons.person_rounded, label: 'Patient Name', value: 'Amara Perera'),
              const SizedBox(height: 8),
              _InfoRow(icon: Icons.credit_card_rounded, label: 'NIC', value: '199012345678'),
              const SizedBox(height: 8),
              _InfoRow(icon: Icons.receipt_long_rounded, label: 'Request', value: '#r002 — Apollo Ready'),
              const SizedBox(height: 8),
              _InfoRow(icon: Icons.local_pharmacy_rounded, label: 'Pharmacy', value: 'MedPlus Pharmacy'),
            ]),
          ),
          const SizedBox(height: 8),

          // Allergy warning
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFFEF9C3),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.gold.withOpacity(0.4)),
            ),
            child: Row(children: [
              const Icon(Icons.warning_rounded, color: AppColors.gold, size: 18),
              const SizedBox(width: 10),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Allergy Alert', style: AppText.label(AppColors.gold)),
                const SizedBox(height: 2),
                Text('Penicillin, Sulfa Drugs', style: AppText.body(AppColors.textPrimary)),
              ])),
            ]),
          ),
          const SizedBox(height: 20),

          GradientButton(
            label: 'Confirm & Dispense',
            icon: Icons.check_circle_rounded,
            colors: [AppColors.patientGradient1, AppColors.patientGradient2],
            onTap: () {
              Navigator.pop(context);
              setState(() => _scanned = false);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content: const Text('Medicine dispensed successfully! 🎉'),
                backgroundColor: AppColors.active,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ));
            },
            width: double.infinity,
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel', style: AppText.body(AppColors.textSecondary)),
          ),
          const SizedBox(height: 8),
        ]),
      ),
    ).then((_) => setState(() => _scanned = false));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(children: [
          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: Row(children: [
              Text('Scan Patient QR', style: AppText.heading3(Colors.white)),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.staffMid.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.staffMid.withOpacity(0.4)),
                ),
                child: Text('Staff Mode', style: AppText.label(AppColors.staffLight)),
              ),
            ]),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text('Point at the patient\'s QR code to verify their identity and confirm pickup.',
                style: AppText.body(Colors.white54), textAlign: TextAlign.center),
          ),

          const Spacer(),

          // Camera viewfinder
          Center(
            child: SizedBox(
              width: 280, height: 280,
              child: Stack(
                children: [
                  // Dark background
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.04),
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),

                  // Corner decorations
                  ..._corners(),

                  // Scanning line
                  if (_scanning)
                    AnimatedBuilder(
                      animation: _lineAnim,
                      builder: (_, __) => Positioned(
                        top: _lineAnim.value * 260,
                        left: 10, right: 10,
                        child: Container(
                          height: 2,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(colors: [
                              Colors.transparent,
                              AppColors.staffLight.withOpacity(0.8),
                              Colors.transparent,
                            ]),
                            boxShadow: [BoxShadow(
                              color: AppColors.staffLight.withOpacity(0.5),
                              blurRadius: 6,
                            )],
                          ),
                        ),
                      ),
                    ),

                  // Center content
                  Center(
                    child: _scanning
                        ? Column(mainAxisSize: MainAxisSize.min, children: [
                            const SizedBox(
                              width: 48, height: 48,
                              child: CircularProgressIndicator(
                                color: Colors.white38, strokeWidth: 2,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text('Scanning...', style: AppText.body(Colors.white54)),
                          ])
                        : Column(mainAxisSize: MainAxisSize.min, children: [
                            Icon(Icons.qr_code_rounded,
                                color: Colors.white.withOpacity(0.15), size: 72),
                            const SizedBox(height: 8),
                            Text('Ready to scan',
                                style: AppText.body(Colors.white38)),
                          ]),
                  ),
                ],
              ),
            ),
          ),

          const Spacer(),

          // Instruction + Button
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(children: [
              // Demo note
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.gold.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.gold.withOpacity(0.3)),
                ),
                child: Row(children: [
                  const Icon(Icons.info_outline_rounded, color: AppColors.gold, size: 16),
                  const SizedBox(width: 8),
                  Expanded(child: Text('Demo: Tap the button below to simulate a QR scan.',
                      style: AppText.caption(AppColors.gold))),
                ]),
              ),
              const SizedBox(height: 16),
              GradientButton(
                label: _scanning ? 'Scanning…' : 'Tap to Simulate Scan',
                icon: Icons.qr_code_scanner_rounded,
                colors: [AppColors.staffGradient1, AppColors.staffGradient2],
                loading: _scanning,
                onTap: _scanning ? () {} : _startScan,
                width: double.infinity,
              ),
            ]),
          ),
        ]),
      ),
    );
  }

  List<Widget> _corners() {
    const size = 24.0;
    const thick = 3.0;
    const radius = 8.0;
    final color = AppColors.staffLight;
    return [
      // Top-left
      Positioned(top: 0, left: 0, child: _Corner(size: size, thick: thick, color: color, radius: radius, top: true, left: true)),
      // Top-right
      Positioned(top: 0, right: 0, child: _Corner(size: size, thick: thick, color: color, radius: radius, top: true, left: false)),
      // Bottom-left
      Positioned(bottom: 0, left: 0, child: _Corner(size: size, thick: thick, color: color, radius: radius, top: false, left: true)),
      // Bottom-right
      Positioned(bottom: 0, right: 0, child: _Corner(size: size, thick: thick, color: color, radius: radius, top: false, left: false)),
    ];
  }
}

class _Corner extends StatelessWidget {
  final double size, thick, radius;
  final Color color;
  final bool top, left;
  const _Corner({required this.size, required this.thick, required this.color,
    required this.radius, required this.top, required this.left});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size, height: size,
      child: CustomPaint(painter: _CornerPainter(
        color: color, thick: thick, radius: radius, top: top, left: left)),
    );
  }
}

class _CornerPainter extends CustomPainter {
  final Color color;
  final double thick, radius;
  final bool top, left;
  _CornerPainter({required this.color, required this.thick, required this.radius,
    required this.top, required this.left});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = thick
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final path = Path();
    if (top && left) {
      path.moveTo(0, size.height);
      path.lineTo(0, radius);
      path.arcToPoint(Offset(radius, 0), radius: Radius.circular(radius));
      path.lineTo(size.width, 0);
    } else if (top && !left) {
      path.moveTo(0, 0);
      path.lineTo(size.width - radius, 0);
      path.arcToPoint(Offset(size.width, radius), radius: Radius.circular(radius));
      path.lineTo(size.width, size.height);
    } else if (!top && left) {
      path.moveTo(0, 0);
      path.lineTo(0, size.height - radius);
      path.arcToPoint(Offset(radius, size.height), radius: Radius.circular(radius));
      path.lineTo(size.width, size.height);
    } else {
      path.moveTo(0, size.height);
      path.lineTo(size.width - radius, size.height);
      path.arcToPoint(Offset(size.width, size.height - radius), radius: Radius.circular(radius));
      path.lineTo(size.width, 0);
    }
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_) => false;
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label, value;
  const _InfoRow({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: AppColors.staffSurface, borderRadius: BorderRadius.circular(8)),
        child: Icon(icon, color: AppColors.staffMid, size: 14),
      ),
      const SizedBox(width: 10),
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: AppText.caption(null)),
        Text(value, style: AppText.bodyMedium(null).copyWith(fontSize: 13)),
      ]),
    ]);
  }
}
