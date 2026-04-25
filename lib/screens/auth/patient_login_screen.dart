import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../config/theme.dart';
import '../../providers/providers.dart';
import '../patient/patient_main_screen.dart';

class PatientLoginScreen extends StatefulWidget {
  const PatientLoginScreen({super.key});

  @override
  State<PatientLoginScreen> createState() => _PatientLoginScreenState();
}

class _PatientLoginScreenState extends State<PatientLoginScreen> {
  final _nicCtrl = TextEditingController();
  final _pinCtrl = TextEditingController();
  bool _loading = false;
  bool _showPin = false;
  String? _error;

  void _login() async {
    setState(() { _loading = true; _error = null; });
    await Future.delayed(const Duration(milliseconds: 900));
    final ok = context.read<AuthProvider>().loginPatient(
      _nicCtrl.text.trim(), _pinCtrl.text.trim(),
    );
    if (!mounted) return;
    setState(() => _loading = false);
    if (ok) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const PatientMainScreen()),
        (_) => false,
      );
    } else {
      setState(() => _error = 'Invalid NIC or PIN. Please try again.');
    }
  }

  @override
  void dispose() {
    _nicCtrl.dispose(); _pinCtrl.dispose(); super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Gradient Header
          Container(
            height: 240,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft, end: Alignment.bottomRight,
                colors: [AppColors.patientGradient1, AppColors.patientGradient2],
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
                      child: const Icon(Icons.person_rounded, color: Colors.white, size: 28),
                    ),
                    const SizedBox(height: 12),
                    Text('Patient Login', style: AppText.heading1(Colors.white)),
                    Text('Enter your NIC to continue securely',
                        style: AppText.body(Colors.white.withOpacity(0.75))),
                  ],
                ),
              ),
            ),
          ),

          // Form
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),

                  // Demo Credentials Box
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
                        Text('NIC: 199012345678  •  PIN: 1234',
                            style: AppText.caption(AppColors.textPrimary)),
                      ]),
                    ]),
                  ),
                  const SizedBox(height: 24),

                  Text('NIC Number', style: AppText.label(null)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _nicCtrl,
                    keyboardType: TextInputType.number,
                    decoration: AppDecoration.inputField(
                      hint: 'e.g. 199012345678',
                      icon: Icons.credit_card_rounded,
                    ),
                  ),
                  const SizedBox(height: 20),

                  Text('PIN', style: AppText.label(null)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _pinCtrl,
                    obscureText: !_showPin,
                    keyboardType: TextInputType.number,
                    decoration: AppDecoration.inputField(
                      hint: '4-digit PIN',
                      icon: Icons.lock_rounded,
                      suffix: IconButton(
                        icon: Icon(_showPin ? Icons.visibility_off_rounded : Icons.visibility_rounded,
                            color: AppColors.textSecondary, size: 20),
                        onPressed: () => setState(() => _showPin = !_showPin),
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
                        Text(_error!, style: AppText.caption(AppColors.statusRejected)),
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
                          gradient: patientGradient(),
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [BoxShadow(
                            color: AppColors.patientPrimary.withOpacity(0.35),
                            blurRadius: 16, offset: const Offset(0, 6),
                          )],
                        ),
                        child: Center(
                          child: _loading
                              ? const SizedBox(width: 22, height: 22,
                                  child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2.5))
                              : Row(mainAxisSize: MainAxisSize.min, children: [
                                  const Icon(Icons.fingerprint_rounded, color: Colors.white, size: 20),
                                  const SizedBox(width: 8),
                                  Text('Login Securely', style: AppText.button(Colors.white)),
                                ]),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Center(
                    child: Text('Your NIC is encrypted and never shared',
                        style: AppText.caption(null).copyWith(
                          color: AppColors.textSecondary.withOpacity(0.6),
                        )),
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
