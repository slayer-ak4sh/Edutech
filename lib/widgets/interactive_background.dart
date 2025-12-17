import 'package:flutter/material.dart';

class InteractiveBackground extends StatelessWidget {
  const InteractiveBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: Alignment.center,
          radius: 1.0,
          colors: [
            Colors.transparent,
            Colors.black.withOpacity(0.3),
          ],
          stops: const [0.6, 1.0],
        ),
      ),
    );
  }
}