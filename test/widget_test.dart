import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

import 'package:android_electrical_inventory/main.dart';

void main() {
  testWidgets('Aplikasi Android Electrical Inventory berhasil dibuka', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byType(GetMaterialApp), findsOneWidget);
    expect(find.text('Android Electrical Inventory'), findsNothing);
  });
}
