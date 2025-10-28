// test/widget_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ldsw_3_4_widgets/main.dart'; // mismo nombre que tu package

void main() {
  testWidgets('Smoke test', (tester) async {
    await tester.pumpWidget(const LDSWApp()); // <-- aquí cambia MyApp por LDSWApp
    expect(find.text('Widgets básicos'), findsOneWidget);
  });
}
