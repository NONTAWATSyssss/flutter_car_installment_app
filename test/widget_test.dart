import 'package:flutter_car_installment_app/main.dart';
import 'package:flutter_car_installment_app/views/car_input_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  final price = find.byType(TextField).at(0);
  final down = find.byType(TextField).at(1);
  final rate = find.byType(TextField).at(2);
  final calculate = find.text('คำนวณ');

  Future<void> open(WidgetTester tester,
      {Size size = const Size(428, 916)}) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = size;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
  }

  Future<void> press(WidgetTester tester, Finder button) async {
    await tester.ensureVisible(button);
    await tester.pumpAndSettle();
    await tester.tap(button);
    await tester.pumpAndSettle();
  }

  testWidgets('splash stays for three seconds and cannot be reopened with back',
      (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(milliseconds: 2999));
    expect(find.text('CAR INSTALLMENTS'), findsOneWidget);
    expect(find.textContaining('Created by Nontawat'), findsOneWidget);
    expect(find.byType(CarInputUi), findsNothing);
    await tester.pump(const Duration(milliseconds: 1));
    await tester.pumpAndSettle();
    expect(Navigator.canPop(tester.element(find.byType(CarInputUi))), isFalse);
    expect(find.text('ผลค่างวดรถ'), findsNothing);
    for (final term in ['24', '36', '48', '60', '72', '84']) {
      expect(find.text(term), findsOneWidget);
    }
  });

  testWidgets('validates each missing input and out-of-range down payment',
      (tester) async {
    await open(tester);
    await press(tester, calculate);
    expect(find.text('กรุณาป้อนราคารถ'), findsOneWidget);
    await tester.enterText(price, '1000000');
    await press(tester, calculate);
    expect(find.text('กรุณาป้อนจำนวนเงินดาวน์'), findsOneWidget);
    await tester.enterText(down, '101');
    await press(tester, calculate);
    expect(find.text('กรุณาป้อนเงินดาวน์ตั้งแต่ 0 ถึง 100%'), findsOneWidget);
    await tester.enterText(down, '20');
    await press(tester, calculate);
    expect(find.text('กรุณาป้อนดอกเบี้ย'), findsOneWidget);
    await tester.enterText(rate, '-1');
    await press(tester, calculate);
    expect(find.text('กรุณาป้อนดอกเบี้ยตั้งแต่ 0% ขึ้นไป'), findsOneWidget);
    expect(find.text('ผลค่างวดรถ'), findsNothing);
  });

  testWidgets(
      'shows the sample payment then clears the form and restores 24 months',
      (tester) async {
    await open(tester);
    await tester.enterText(price, '1,345,000.00');
    await tester.enterText(down, '25');
    await press(tester, find.text('72'));
    await tester.enterText(rate, '2.33');
    await press(tester, calculate);
    expect(find.text('15969.07').hitTestable(), findsOneWidget);
    await press(tester, find.text('ยกเลิก'));
    expect(find.text('ผลค่างวดรถ'), findsNothing);
    for (final field in tester.widgetList<TextField>(find.byType(TextField))) {
      expect(field.controller!.text, isEmpty);
    }
    await tester.enterText(price, '240000');
    await tester.enterText(down, '0');
    await tester.enterText(rate, '0');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(find.text('10000.00'), findsOneWidget);
    await press(tester, find.text('48'));
    expect(find.text('ผลค่างวดรถ'), findsNothing);
  });

  testWidgets(
      'result scrolls into view on compact phones and disappears after an edit',
      (tester) async {
    await open(tester, size: const Size(320, 568));
    await tester.enterText(price, '879000');
    await tester.enterText(down, '0');
    await tester.enterText(rate, '0');
    await press(tester, calculate);
    expect(find.text('36625.00').hitTestable(), findsOneWidget);
    await tester.enterText(rate, '3.2');
    await tester.pumpAndSettle();
    expect(find.text('ผลค่างวดรถ'), findsNothing);
  });

  testWidgets('keeps the header and form centered on wide screens',
      (tester) async {
    await open(tester, size: const Size(1080, 920));
    final centerX = tester.getCenter(find.byType(Scaffold)).dx;
    expect(tester.getCenter(find.text('คำนวณงวดรถ')).dx, closeTo(centerX, 1));
    expect(tester.getCenter(price).dx, closeTo(centerX, 1));
    expect(tester.getSize(price).width, lessThanOrEqualTo(520));
    final calculateButton = find.ancestor(
      of: calculate,
      matching: find.bySubtype<ElevatedButton>(),
    );
    expect(tester.getCenter(calculateButton).dx, closeTo(centerX, 1));
    expect(tester.getSize(calculateButton).width, tester.getSize(price).width);
  });
}
