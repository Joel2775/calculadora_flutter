import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/app.dart';

void main() {
  Future<void> tapKey(WidgetTester tester, String key) async {
    await tester.tap(find.byKey(ValueKey('calculator_key_$key')));
    await tester.pump();
  }

  Future<void> expectDisplay(WidgetTester tester, String value) async {
    final display = tester.widget<Text>(
      find.byKey(const ValueKey('calculator_display')),
    );
    expect(display.data ?? display.textSpan!.toPlainText(), value);
  }

  Color? displayedNumberColor(WidgetTester tester) {
    final display = tester.widget<Text>(
      find.byKey(const ValueKey('calculator_display')),
    );
    final spans = (display.textSpan! as TextSpan).children!;
    return (spans.last as TextSpan).style!.color;
  }

  testWidgets('calcula operaciones encadenadas', (tester) async {
    await tester.pumpWidget(const CalculatorApp());

    await tapKey(tester, '7');
    await tapKey(tester, '+');
    await tapKey(tester, '3');
    await tapKey(tester, '×');
    await tapKey(tester, '2');
    await tapKey(tester, '=');

    await expectDisplay(tester, '= 20');
  });

  testWidgets('muestra la operación y el resultado como en la referencia', (
    tester,
  ) async {
    await tester.pumpWidget(const CalculatorApp());

    await tapKey(tester, '8');
    await tapKey(tester, '+');
    await tapKey(tester, '6');
    await tapKey(tester, '4');
    await tapKey(tester, '=');

    expect(find.text('8+64'), findsOneWidget);
    await expectDisplay(tester, '= 72');
  });

  testWidgets('anticipa el resultado en gris y lo confirma en negro', (
    tester,
  ) async {
    await tester.pumpWidget(const CalculatorApp());

    await tapKey(tester, '1');
    await tapKey(tester, '+');
    await tapKey(tester, '1');

    await tester.pumpAndSettle();
    expect(find.text('1+1'), findsOneWidget);
    await expectDisplay(tester, '= 2');
    final previewSize = tester
        .getRect(find.byKey(const ValueKey('calculator_display')))
        .size;
    final expressionRight = tester
        .getRect(find.byKey(const ValueKey('calculator_expression')))
        .right;
    final previewRight = tester
        .getRect(find.byKey(const ValueKey('calculator_display')))
        .right;
    expect(previewRight, closeTo(expressionRight, 1));
    final previewColor = displayedNumberColor(tester);

    await tapKey(tester, '=');
    await tester.pumpAndSettle();

    await expectDisplay(tester, '= 2');
    final resultSize = tester
        .getRect(find.byKey(const ValueKey('calculator_display')))
        .size;
    expect(resultSize.height, greaterThan(previewSize.height));
    expect(displayedNumberColor(tester), const Color(0xFF17191C));
    expect(previewColor, isNot(const Color(0xFF17191C)));
  });

  testWidgets('mantiene la coma visible en operaciones decimales', (
    tester,
  ) async {
    await tester.pumpWidget(const CalculatorApp());

    await tapKey(tester, '1');
    await tapKey(tester, ',');
    await tapKey(tester, '5');
    await tapKey(tester, '+');
    await tapKey(tester, '2');
    await tapKey(tester, ',');
    await tapKey(tester, '5');
    await tapKey(tester, '=');

    expect(find.text('1,5+2,5'), findsOneWidget);
    await expectDisplay(tester, '= 4');
  });

  testWidgets('muestra error al dividir entre cero y permite continuar', (
    tester,
  ) async {
    await tester.pumpWidget(const CalculatorApp());

    await tapKey(tester, '8');
    await tapKey(tester, '÷');
    await tapKey(tester, '0');
    await tapKey(tester, '=');

    await expectDisplay(tester, 'Error');

    await tapKey(tester, 'AC');
    await tapKey(tester, '6');
    await tapKey(tester, '+');
    await tapKey(tester, '4');
    await tapKey(tester, '=');

    await expectDisplay(tester, '= 10');
  });

  testWidgets('evita ingresar dos puntos decimales', (tester) async {
    await tester.pumpWidget(const CalculatorApp());

    await tapKey(tester, '1');
    await tapKey(tester, ',');
    await tapKey(tester, '5');
    await tapKey(tester, ',');
    await tapKey(tester, '2');

    await expectDisplay(tester, '1,52');
  });

  testWidgets('ordena las teclas como en la referencia', (tester) async {
    await tester.pumpWidget(const CalculatorApp());

    final firstRow = ['⌫', 'AC', '%', '÷']
        .map(
          (key) =>
              tester.getCenter(find.byKey(ValueKey('calculator_key_$key'))).dx,
        )
        .toList();
    final secondRow = ['7', '8', '9', '×']
        .map(
          (key) =>
              tester.getCenter(find.byKey(ValueKey('calculator_key_$key'))).dx,
        )
        .toList();
    final firstRowY = tester
        .getCenter(find.byKey(const ValueKey('calculator_key_⌫')))
        .dy;
    final secondRowY = tester
        .getCenter(find.byKey(const ValueKey('calculator_key_7')))
        .dy;

    for (var index = 1; index < firstRow.length; index++) {
      expect(firstRow[index - 1], lessThan(firstRow[index]));
      expect(secondRow[index - 1], lessThan(secondRow[index]));
    }
    expect(firstRowY, lessThan(secondRowY));
  });

  testWidgets('borra dígitos y cambia el signo', (tester) async {
    await tester.pumpWidget(const CalculatorApp());

    await tapKey(tester, '1');
    await tapKey(tester, '2');
    await tapKey(tester, '⌫');
    await tapKey(tester, '+/−');
    await expectDisplay(tester, '-1');

    await tapKey(tester, '+');
    await tapKey(tester, '2');
    await tapKey(tester, '=');
    await expectDisplay(tester, '= 1');
  });

  testWidgets('muestra la ciencia en un modo separado', (tester) async {
    await tester.pumpWidget(const CalculatorApp());
    final standardButtonHeight = tester
        .getSize(find.byKey(const ValueKey('calculator_key_7')))
        .height;

    await tester.tap(
      find.byKey(const ValueKey('calculator_scientific_button')),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('calculator_key_sin')), findsOneWidget);
    final scientificButtonHeight = tester
        .getSize(find.byKey(const ValueKey('calculator_key_7')))
        .height;
    expect(scientificButtonHeight, greaterThan(standardButtonHeight));

    await tapKey(tester, '3');
    await tapKey(tester, '0');
    await tapKey(tester, 'sin');

    expect(find.text('sin(30)'), findsOneWidget);
    await expectDisplay(tester, '= 0,5');
  });

  testWidgets('guarda operaciones completadas en el historial', (tester) async {
    await tester.pumpWidget(const CalculatorApp());

    await tapKey(tester, '8');
    await tapKey(tester, '+');
    await tapKey(tester, '6');
    await tapKey(tester, '4');
    await tapKey(tester, '=');
    await tester.tap(find.byKey(const ValueKey('calculator_history_button')));
    await tester.pumpAndSettle();

    expect(find.text('Historial'), findsOneWidget);
    expect(find.text('8+64'), findsOneWidget);
    expect(find.text('= 72'), findsOneWidget);
  });

  testWidgets('usa tipografía de peso medio para teclas y resultado', (
    tester,
  ) async {
    await tester.pumpWidget(const CalculatorApp());

    final keyText = tester.widget<Text>(find.text('7'));
    final displayText = tester.widget<Text>(
      find.byKey(const ValueKey('calculator_display')),
    );

    expect(keyText.style!.fontWeight, FontWeight.w500);
    expect(displayText.style!.fontWeight, FontWeight.w500);
  });
}
