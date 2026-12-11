import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:kalkulatorbmi_zacky/main.dart';

void main() {
  testWidgets('Aplikasi BMI menampilkan dan menghitung hasil', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const BMIApp());

    expect(find.text('Kalkulator BMI'), findsOneWidget);
    expect(find.text('Masukkan data untuk menghitung BMI'), findsOneWidget);

    await tester.enterText(find.byType(TextField).at(0), '60');
    await tester.enterText(find.byType(TextField).at(1), '170');
    await tester.ensureVisible(find.text('Hitung BMI'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Hitung BMI'));
    await tester.pump();

    expect(find.text('20.8'), findsOneWidget);
    expect(find.text('Berat Badan Normal'), findsOneWidget);
  });
}
