import 'package:flutter/material.dart';
import 'package:flutter_application_1/theme/calculator_theme.dart';

class CalculatorButton extends StatelessWidget {
  const CalculatorButton({
    required this.label,
    required this.onPressed,
    this.isEquals = false,
    this.isSelected = false,
    super.key,
  });

  final String label;
  final VoidCallback onPressed;
  final bool isEquals;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(100);

    return Center(child: AspectRatio(aspectRatio: 1, child: _buildSurface(radius)));
  }

  Widget _buildSurface(BorderRadius radius) {
    final bevelColors = isEquals
        ? const [Color(0xFFFFE76A), Color(0xFFD8A900), Color(0xFFFFF1A8)]
        : const [Color(0xFFFFFFFF), Color(0xFFCAD2DD), Color(0xFFFFFFFF)];
    final faceColors = isEquals
        ? const [Color(0xFFFFD92E), Color(0xFFF2BE00)]
        : const [Color(0xFFF9FBFD), Color(0xFFE8EDF2)];

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: bevelColors,
        ),
        borderRadius: radius,
        boxShadow: [
          BoxShadow(
            color: CalculatorColors.highlight.withValues(alpha: 0.98),
            offset: const Offset(-8, -8),
            blurRadius: 16,
          ),
          BoxShadow(
            color: CalculatorColors.shadow.withValues(alpha: 0.9),
            offset: const Offset(8, 8),
            blurRadius: 16,
          ),
          if (isSelected)
            BoxShadow(
              color: CalculatorColors.shadow.withValues(alpha: 0.85),
              offset: const Offset(2, 2),
              blurRadius: 5,
            ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(5),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: faceColors,
            ),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.85),
              width: 1.2,
            ),
            borderRadius: radius,
            boxShadow: [
              BoxShadow(
                color: Colors.white.withValues(alpha: 0.75),
                offset: const Offset(-2, -2),
                blurRadius: 4,
              ),
              BoxShadow(
                color: CalculatorColors.shadow.withValues(alpha: 0.45),
                offset: const Offset(2, 2),
                blurRadius: 4,
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              key: ValueKey('calculator_key_$label'),
              borderRadius: radius,
              onTap: onPressed,
              child: Center(
                child: label == '⌫'
                    ? Icon(
                        Icons.backspace_outlined,
                        color: CalculatorColors.text,
                        size: 32,
                      )
                    : Text(
                        label,
                        style: TextStyle(
                          color: isEquals
                              ? const Color(0xFF8A6D00)
                              : CalculatorColors.text,
                          fontSize: switch (label) {
                            'AC' => 23,
                            '+/−' => 23,
                            'sin' || 'cos' || 'tan' || 'ln' || 'log' || '1/x' =>
                              18,
                            _ => 30,
                          },
                          fontWeight: FontWeight.w500,
                        ),
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
