import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/calculation_history_entry.dart';
import 'package:flutter_application_1/theme/calculator_theme.dart';

class CalculatorHistoryScreen extends StatelessWidget {
  const CalculatorHistoryScreen({required this.entries, super.key});

  final List<CalculationHistoryEntry> entries;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Historial'),
        backgroundColor: CalculatorColors.background,
        foregroundColor: CalculatorColors.text,
      ),
      body: entries.isEmpty
          ? const Center(
              child: Text(
                'Todavía no hay operaciones',
                style: TextStyle(color: CalculatorColors.text, fontSize: 17),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(20),
              itemCount: entries.length,
              separatorBuilder: (context, index) => const SizedBox(height: 14),
              itemBuilder: (context, index) {
                final entry = entries[index];
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 16,
                  ),
                  decoration: BoxDecoration(
                    color: CalculatorColors.background,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: CalculatorColors.highlight.withValues(
                          alpha: 0.95,
                        ),
                        offset: const Offset(-5, -5),
                        blurRadius: 12,
                      ),
                      BoxShadow(
                        color: CalculatorColors.shadow.withValues(alpha: 0.8),
                        offset: const Offset(5, 5),
                        blurRadius: 12,
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        entry.expression,
                        style: const TextStyle(
                          color: CalculatorColors.text,
                          fontSize: 17,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '= ${entry.result}',
                        style: const TextStyle(
                          color: Color(0xFF17191C),
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
