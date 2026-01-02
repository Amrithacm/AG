import 'package:flutter/material.dart';

class AGLogo extends StatelessWidget {
  final double size;

  const AGLogo({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/icons/app_logo.png',
      width: size,
      height: size,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) {
        // Fallback if image fails to load
        return Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: const Color(0xFF0E8A41),
            borderRadius: BorderRadius.circular(size * 0.2),
          ),
          child: Icon(Icons.style, size: size * 0.6, color: Colors.white),
        );
      },
    );
  }
}
