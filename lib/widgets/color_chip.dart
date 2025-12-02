import 'package:flutter/material.dart';

class ColorChip extends StatelessWidget {
  final String label;
  final Color? borderColor;
  final Color? backgroundColor;
  final Color? textColor;

  const ColorChip({
    super.key,
    required this.label,
    this.borderColor,
    this.backgroundColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(label),
      side: BorderSide(
        color: borderColor ?? Colors.green.shade700,
        width: 1.5,
      ),
      backgroundColor: backgroundColor ?? Colors.white,
      shape: const StadiumBorder(),
      labelStyle: TextStyle(
        color: textColor ?? Colors.green.shade700,
        fontWeight: FontWeight.w600,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
    );
  }
}
