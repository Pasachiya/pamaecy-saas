import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../config/theme.dart';
import 'auth/role_select_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _scaleCtrl;
  late AnimationController _fadeCtrl;
  late Animation<double> _scale;
  late Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _scaleCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
    _fadeCtrl  = AnimationController(vsync: this, duration: const Duration(milliseconds: 600));

    _scale = Tween<double>(begin: 0.6, end: 1.0).animate(
        CurvedAnimation(parent: _scaleCtrl, curve: Curves.elasticOut));
    _fade = Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeIn));

    _scaleCtrl.forward();
    Future.delayed(const Duration(milliseconds: 400), () => _fadeCtrl.forward());
    Future.delayed(const Duration(milliseconds: 2600), _navigate);
  }

  void _navigate() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => const RoleSelectScreen(),
        transitionsBuilder: (_, anim, __, child) =>
            FadeTransition(opacity: anim, child: child),
        transitionDuration: const Duration(milliseconds: 500),
      ),
    );
  }

  @override
  void dispose() {
    _scaleCtrl.dispose();
    _fadeCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF064E3B), Color(0xFF065F46), Color(0xFF0D9488)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo
                ScaleTransition(
                  scale: _scale,
                  child: Container(
                    width: 100, height: 100,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(28),
                      border: Border.all(color: Colors.white.withOpacity(0.3), width: 2),
                    ),
                    child: const Icon(Icons.local_pharmacy_rounded,
                        color: Colors.white, size: 52),
                  ),
                ),
                const SizedBox(height: 28),
                // App name
                FadeTransition(
                  opacity: _fade,
                  child: Column(
                    children: [
                      Text('MediMap',
                          style: GoogleFonts.sora(
                            fontSize: 40, fontWeight: FontWeight.w700,
                            color: Colors.white, letterSpacing: -0.5,
                          )),
                      const SizedBox(height: 8),
                      Text('Pharmacy at your fingertips',
                          style: GoogleFonts.dmSans(
                            fontSize: 16, color: Colors.white.withOpacity(0.75),
                            fontWeight: FontWeight.w400,
                          )),
                    ],
                  ),
                ),
                const SizedBox(height: 80),
                // Loading dots
                FadeTransition(
                  opacity: _fade,
                  child: _LoadingDots(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LoadingDots extends StatefulWidget {
  @override
  State<_LoadingDots> createState() => _LoadingDotsState();
}

class _LoadingDotsState extends State<_LoadingDots>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 900))
      ..repeat();
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, __) => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(3, (i) {
          final opacity = ((_ctrl.value - i * 0.2) % 1.0).abs();
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 4),
            width: 8, height: 8,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.3 + 0.7 * (1 - opacity)),
              shape: BoxShape.circle,
            ),
          );
        }),
      ),
    );
  }
}
