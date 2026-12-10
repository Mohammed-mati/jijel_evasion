import 'dart:ui';

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../services/auth_service.dart';

import 'home_page.dart';
import 'login_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<Offset> _slideAnimation;

  bool erreur = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );

    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);

    _scaleAnimation = Tween<double>(
      begin: 0.65,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.4),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    _controller.forward();

    demarrerApplication();
  }

  // VERIFICATION DE LA SESSION

  Future<void> demarrerApplication() async {
    try {
      await Future.delayed(const Duration(seconds: 3));

      final connecte = await AuthService().isLoggedIn();

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 800),

          pageBuilder: (context, animation, secondaryAnimation) {
            return connecte ? const HomePage() : const LoginPage();
          },

          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        ),
      );
    } catch (e) {
      if (!mounted) return;

      setState(() {
        erreur = true;
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.ocean,

      body: Stack(
        fit: StackFit.expand,

        children: [
          // IMAGE DE FOND

          Image.asset('assets/images/jijel.jpg', fit: BoxFit.cover),

          // DEGRADE OCEAN
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,

                colors: [
                  AppTheme.ocean.withValues(alpha: 0.35),
                  AppTheme.ocean.withValues(alpha: 0.65),
                  AppTheme.ocean.withValues(alpha: 0.98),
                ],
              ),
            ),
          ),

          // EFFET LUMINEUX
          Positioned(
            top: -100,
            right: -100,

            child: Container(
              width: 300,
              height: 300,

              decoration: BoxDecoration(
                shape: BoxShape.circle,

                boxShadow: [
                  BoxShadow(
                    color: AppTheme.turquoise.withValues(alpha: 0.25),

                    blurRadius: 100,
                    spreadRadius: 30,
                  ),
                ],
              ),
            ),
          ),

          // CONTENU PRINCIPAL
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),

                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 450),

                  child: FadeTransition(
                    opacity: _fadeAnimation,

                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [
                        // LOGO ANIME

                        ScaleTransition(
                          scale: _scaleAnimation,

                          child: Container(
                            width: 125,
                            height: 125,

                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: AppTheme.turquoiseGradient,

                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.5),
                                width: 2,
                              ),

                              boxShadow: [
                                BoxShadow(
                                  color: AppTheme.turquoise.withValues(
                                    alpha: 0.5,
                                  ),

                                  blurRadius: 40,
                                  spreadRadius: 5,
                                ),
                              ],
                            ),

                            child: const Icon(
                              Icons.anchor_rounded,
                              color: Colors.white,
                              size: 65,
                            ),
                          ),
                        ),

                        const SizedBox(height: 35),

                        // CARTE GLASSMORPHISM
                        SlideTransition(
                          position: _slideAnimation,

                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(32),

                            child: BackdropFilter(
                              filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),

                              child: Container(
                                width: double.infinity,

                                padding: const EdgeInsets.all(28),

                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.10),

                                  borderRadius: BorderRadius.circular(32),

                                  border: Border.all(
                                    color: Colors.white.withValues(alpha: 0.25),
                                  ),
                                ),

                                child: Column(
                                  children: [
                                    const Text(
                                      'JIJEL',
                                      textAlign: TextAlign.center,

                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 48,
                                        fontWeight: FontWeight.w900,
                                        letterSpacing: 7,
                                      ),
                                    ),

                                    const Text(
                                      'É V A S I O N',
                                      textAlign: TextAlign.center,

                                      style: TextStyle(
                                        color: AppTheme.gold,
                                        fontSize: 20,
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: 4,
                                      ),
                                    ),

                                    const SizedBox(height: 22),

                                    Container(
                                      width: 65,
                                      height: 3,

                                      decoration: BoxDecoration(
                                        gradient: AppTheme.turquoiseGradient,

                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),

                                    const SizedBox(height: 22),

                                    const Text(
                                      'La Méditerranée autrement',

                                      textAlign: TextAlign.center,

                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 20,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),

                                    const SizedBox(height: 12),

                                    const Text(
                                      'Explorez. Découvrez. Évadez-vous.',

                                      textAlign: TextAlign.center,

                                      style: TextStyle(
                                        color: Colors.white70,
                                        fontSize: 14,
                                        height: 1.6,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 45),

                        // CHARGEMENT
                        if (!erreur) ...[
                          const SizedBox(
                            width: 32,
                            height: 32,

                            child: CircularProgressIndicator(
                              color: AppTheme.turquoise,
                              strokeWidth: 3,
                            ),
                          ),

                          const SizedBox(height: 18),

                          const Text(
                            'Votre aventure commence...',

                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 13,
                              letterSpacing: 1,
                            ),
                          ),
                        ] else ...[
                          const Text(
                            'Impossible de démarrer l’application.',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.white),
                          ),

                          const SizedBox(height: 12),

                          ElevatedButton(
                            onPressed: () {
                              setState(() {
                                erreur = false;
                              });

                              demarrerApplication();
                            },

                            child: const Text('Réessayer'),
                          ),
                        ],

                        const SizedBox(height: 45),

                        // LOCALISATION
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.center,

                          children: [
                            Icon(
                              Icons.location_on_outlined,
                              color: AppTheme.gold,
                              size: 18,
                            ),

                            SizedBox(width: 6),

                            Text(
                              'Jijel • Algérie',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 13,
                                letterSpacing: 1,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 10),

                        const Text(
                          'PREMIUM EDITION • 1.0.0',

                          style: TextStyle(
                            color: Colors.white54,
                            fontSize: 10,
                            letterSpacing: 2,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
