import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:smart_profile_manager/screens/home_screen.dart';
import 'package:smart_profile_manager/widgets/particle_background.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            pageBuilder: (_, __, ___) => const HomeScreen(),
            transitionsBuilder: (_, animation, __, child) {
              return ScaleTransition(
                scale: animation.drive(Tween(begin: 0.8, end: 1.0)),
                child: FadeTransition(opacity: animation, child: child),
              );
            },
            transitionDuration: const Duration(milliseconds: 1000),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const ParticleBackground(),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Theme.of(context).colorScheme.primary.withOpacity(0.3),
                  Theme.of(context).colorScheme.secondary.withOpacity(0.3),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          LayoutBuilder(
            builder: (context, constraints) {
              final padding = EdgeInsets.all(constraints.maxWidth * 0.04);
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    FadeIn(
                      duration: const Duration(milliseconds: 1500),
                      child: Image.asset(
                        'assets/logo.png',
                        width: constraints.maxWidth * 0.3,
                        height: constraints.maxWidth * 0.3,
                      ),
                    ),
                    SizedBox(height: constraints.maxHeight * 0.04),
                    ZoomIn(
                      duration: const Duration(milliseconds: 1500),
                      delay: const Duration(milliseconds: 500),
                      child: Text(
                        'Smart Profile Manager',
                        style: Theme.of(context).textTheme.headlineLarge!
                            .copyWith(
                              shadows: [
                                Shadow(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.primary.withOpacity(0.3),
                                  blurRadius: 8,
                                ),
                              ],
                            ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
