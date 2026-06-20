import 'package:flutter/material.dart';

class AppLogo extends StatelessWidget {
  final double size;
  final bool showTitle;

  const AppLogo({
    super.key,
    this.size = 96,
    this.showTitle = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(
          'assets/images/logo.png',
          height: size,
          width: size,
        ),
        if (showTitle) ...[
          const SizedBox(height: 12),
          Text(
            'SpaceNews Core',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF0B1B3A),
                ),
          ),
          const SizedBox(height: 4),
          Text(
            'Advanced International News Portal',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.black54,
                ),
            textAlign: TextAlign.center,
          ),
        ],
      ],
    );
  }
}
