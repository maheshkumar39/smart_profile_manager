import 'package:flutter/material.dart';
import 'package:particles_fly/particles_fly.dart';

class ParticleBackground extends StatelessWidget {
  const ParticleBackground({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return ParticlesFly(
      height: MediaQuery.of(context).size.height,
      width: MediaQuery.of(context).size.width,
      connectDots: false,
      numberOfParticles: 40,
      particleColor: Theme.of(
        context,
      ).colorScheme.primary.withOpacity(isDark ? 0.4 : 0.6),
      lineColor: Theme.of(
        context,
      ).colorScheme.secondary.withOpacity(isDark ? 0.2 : 0.3),
      onTapAnimation: true,
    );
  }
}
