# Calculadora Flutter

Calculadora básica construida con Flutter y widgets de Material. La interfaz
reproduce el diseño neumórfico de referencia, con fondo claro, teclas elevadas,
display alineado a la derecha y separador decimal con coma.

## Estructura

- `lib/screens/`: estado y lógica de la calculadora.
- `lib/layouts/`: distribución de la pantalla y teclado (`Column`, `Row`,
  `Expanded`).
- `lib/components/`: display y teclas reutilizables.
- `lib/theme/`: colores y tema visual.
- `lib/app.dart`: configuración de la aplicación.
- `lib/main.dart`: punto de entrada.

## Funciones

- Suma, resta, multiplicación, división y porcentaje.
- Operaciones encadenadas, decimales con coma, cambio de signo y borrado del
  último dígito.
- Vista previa del resultado en gris mientras se escribe la operación; al
  confirmar con `=`, el resultado crece suavemente y pasa a negro.
- Historial de operaciones y modo científico con funciones trigonométricas,
  logaritmos, raíz cuadrada, cuadrado e inverso.
- Botón `AC` y mensaje de error al dividir entre cero o usar una función fuera
  de su dominio.
- Diseño adaptable con tema claro y botones neumórficos.

## Ejecutar

```sh
flutter pub get
flutter run
```

Para ejecutar las pruebas de interacción:

```sh
flutter test
```
