import 'package:flutter/material.dart';
import 'package:flutter_application_1/theme/calculator_theme.dart';

class CalculatorDisplay extends StatelessWidget {
  const CalculatorDisplay({
    required this.expression,
    required this.value,
    required this.preview,
    required this.isResult,
    super.key,
  });

  final String expression;
  final String value;
  final String? preview;
  final bool isResult;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(8, 8, 4, 28),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            SizedBox(
              width: double.infinity,
              child: Text(
                expression,
                key: const ValueKey('calculator_expression'),
                maxLines: 1,
                textAlign: TextAlign.right,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: CalculatorColors.text,
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 4),
            AnimatedScale(
              scale: isResult ? 1.08 : 1,
              duration: const Duration(milliseconds: 260),
              curve: Curves.easeOutCubic,
              alignment: Alignment.centerRight,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerRight,
                child: Text.rich(
                  TextSpan(
                    children: [
                      if (preview != null || isResult)
                        const TextSpan(
                          text: '= ',
                          style: TextStyle(color: Color(0xFF9BA1A8)),
                        ),
                      TextSpan(
                        text: preview ?? value,
                        style: TextStyle(
                          color: preview != null
                              ? const Color(0xFFB4BAC1)
                              : isResult
                              ? const Color(0xFF17191C)
                              : CalculatorColors.text,
                        ),
                      ),
                    ],
                  ),
                  key: const ValueKey('calculator_display'),
                  maxLines: 1,
                  textAlign: TextAlign.right,
                  style: const TextStyle(
                    fontSize: 58,
                    fontWeight: FontWeight.w500,
                    letterSpacing: -1.5,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
