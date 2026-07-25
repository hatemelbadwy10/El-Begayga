import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../../../../core/config/router/app_route.dart';
import '../../../../../../../core/config/router/route_manager.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _entranceController;
  late final AnimationController _pulseController;
  late final Animation<double> _logoScale;
  late final Animation<double> _logoOpacity;
  late final Animation<double> _glowOpacity;
  Timer? _navigationTimer;

  @override
  void initState() {
    super.initState();
    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1700),
    )..repeat(reverse: true);

    final curvedEntrance = CurvedAnimation(
      parent: _entranceController,
      curve: Curves.easeOutCubic,
    );
    _logoScale = Tween<double>(begin: 0.74, end: 1).animate(curvedEntrance);
    _logoOpacity = Tween<double>(begin: 0, end: 1).animate(curvedEntrance);
    _glowOpacity = Tween<double>(begin: 0.18, end: 0.5).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _entranceController.forward();
    _navigationTimer = Timer(const Duration(milliseconds: 2400), () {
      if (!mounted) return;
      AppRoutes.home.go();
    });
  }

  @override
  void dispose() {
    _navigationTimer?.cancel();
    _entranceController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(0, -0.24),
            radius: 0.9,
            colors: [Color(0xFF1B1510), Color(0xFF070604)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: AnimatedBuilder(
              animation: Listenable.merge([
                _entranceController,
                _pulseController,
              ]),
              builder: (context, child) {
                final pulse = _pulseController.value;
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Transform.scale(
                      scale: _logoScale.value,
                      child: Opacity(
                        opacity: _logoOpacity.value,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Container(
                              width: 210 + (pulse * 16),
                              height: 210 + (pulse * 16),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(
                                      0xFFF5B942,
                                    ).withValues(alpha: _glowOpacity.value),
                                    blurRadius: 58,
                                    spreadRadius: 8,
                                  ),
                                ],
                              ),
                            ),
                            Transform.rotate(
                              angle: math.sin(pulse * math.pi * 2) * 0.015,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(44),
                                child: Image.asset(
                                  'assets/images/el_begayga_logo.png',
                                  width: 188,
                                  height: 188,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),
                    FadeTransition(
                      opacity: _logoOpacity,
                      child: const Text(
                        'El Begayga',
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0,
                          color: Color(0xFFF8D36A),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    SizedBox(
                      width: 132,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(999),
                        child: LinearProgressIndicator(
                          value: _entranceController.value,
                          minHeight: 4,
                          backgroundColor: const Color(0xFF293241),
                          color: const Color(0xFFF5B942),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
