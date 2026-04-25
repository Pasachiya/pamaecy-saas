import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../config/theme.dart';
import '../../providers/providers.dart';
import '../admin/admin_main_screen.dart';
import '../staff/staff_main_screen.dart';

class PharmacyLoginScreen extends StatefulWidget {
  final bool isAdmin;
  const PharmacyLoginScreen({super.key, required this.isAdmin});

  @override
  State<PharmacyLoginScreen> createState() => _PharmacyLoginScreenState();
}

class _PharmacyLoginScreenState extends State<PharmacyLoginScreen> {
  final _emailCtrl = TextEditingController();
  final _passCtrl  = TextEditingController();
  bool _loading = false;
  bool _showPass = false;
  String? _error;

  List<Color> get gradient =>
      widget.isAdmin ? [AppColors.adminGradient1, AppColors.adminGradient2]
                     : [AppColors.staffGradient1, AppColors.staffGradient2];

  void _login() async {
    setState(() { _loading = true; _error = null; });
    await Future.delayed(const Duration(milliseconds: 900));
    final ok = context.read<AuthProvider>().loginPharmacy(
      _emailCtrl.text.trim(), _passCtrl.text.trim(),
    );
    if (!mounted) return;
    setState(() => _loading = false);
    if (ok) {
      final user = context.read<AuthProvider>().currentUser!;
      final dest = user.role.name == 'admin'
          ? const AdminMainScreen()
          : const StaffMainScreen();
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => dest), (_) => false,
      );
    } else {
      setState(() => _error = 'Invalid credentials. Please check and try again.');
    }
  }

  @override
  void dispose() { _emailCtrl.dispose(); _passCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final title = widget.isAdmin ? 'Admin Login' : 'Staff Login';
    final icon  = widget.isAdmin ? Icons.admin_panel_settings_rounded : Icons.badge_rounded;
    final demoEmail    = widget.isAdmin ? 'admin@medplus.lk' : 'staff@medplus.lk';
    final demoPassword = widget.isAdmin ? 'Admin@123'         : 'Staff@123';

    return Scaffold(
      body: Column(
        children: [
          Container(
            height: 240,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft, end: Alignment.bottomRight,
                colors: gradient,
              ),
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
                      padding: EdgeInsets.zero,
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.18),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(icon, color: Colors.white, size: 28),
                    ),
                    const SizedBox(height: 12),
                    Text(title, style: AppText.heading1(Colors.white)),
                    Text('MedPlus Pharmacy • ${widget.isAdmin ? 'Full Access' : 'Request View'}',
                        style: AppText.body(Colors.white.withOpacity(0.75))),
                  ],
                ),
              ),
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),

                  // Demo box
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.goldLight,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.gold.withOpacity(0.4)),
                    ),
                    child: Row(children: [
                      const Icon(Icons.info_outline_rounded, color: AppColors.gold, size: 18),
                      const SizedBox(width: 10),
                      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text('Demo Credentials', style: AppText.label(AppColors.gold)),
                        const SizedBox(height: 2),
                        Text('$demoEmail  •  $demoPassword',
                            style: AppText.caption(AppColors.textPrimary)),
                      ]),
                    ]),
                  ),
                  const SizedBox(height: 24),

                  Text('Email Address', style: AppText.label(null)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _emailCtrl,
                    keyboardType: TextInputType.emailAddress,
                    decoration: AppDecoration.inputField(
                      hint: 'email@pharmacy.lk',
                      icon: Icons.email_rounded,
                    ),
                  ),
                  const SizedBox(height: 20),

                  Text('Password', style: AppText.label(null)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _passCtrl,
                    obscureText: !_showPass,
                    decoration: AppDecoration.inputField(
                      hint: 'Your password',
                      icon: Icons.lock_rounded,
                      suffix: IconButton(
                        icon: Icon(_showPass ? Icons.visibility_off_rounded : Icons.visibility_rounded,
                            color: AppColors.textSecondary, size: 20),
                        onPressed: () => setState(() => _showPass = !_showPass),
                      ),
                    ),
                  ),

                  if (_error != null) ...[
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.statusRejected.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(children: [
                        const Icon(Icons.error_outline_rounded,
                            color: AppColors.statusRejected, size: 16),
                        const SizedBox(width: 8),
                        Expanded(child: Text(_error!,
                            style: AppText.caption(AppColors.statusRejected))),
                      ]),
                    ),
                  ],
                  const SizedBox(height: 32),

                  SizedBox(
                    width: double.infinity,
                    child: GestureDetector(
                      onTap: _loading ? null : _login,
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(colors: gradient),
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [BoxShadow(
                            color: gradient.first.withOpacity(0.35),
                            blurRadius: 16, offset: const Offset(0, 6),
                          )],
                        ),
                        child: Center(
                          child: _loading
                              ? const SizedBox(width: 22, height: 22,
                                  child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2.5))
                              : Text('Login as ${widget.isAdmin ? 'Admin' : 'Staff'}',
                                  style: AppText.button(Colors.white)),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
