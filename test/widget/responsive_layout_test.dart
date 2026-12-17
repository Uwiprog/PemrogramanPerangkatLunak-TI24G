import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_10/main.dart';
import 'package:flutter_application_10/ui/menu/widgets/menu_detail.dart';
import 'package:flutter_application_10/ui/menu/widgets/menu_grid.dart';
import 'package:flutter_application_10/ui/menu/widgets/menu_list.dart';

void main() {
  testWidgets('HP portrait menggunakan NavigationBar dan tidak overflow di 200% text scale',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MediaQuery(
        data: MediaQueryData(
          size: Size(390, 844),
          textScaler: TextScaler.linear(2.0),
        ),
        child: NusaKantinApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);
    expect(find.byType(MenuList), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('HP landscape tetap rapi dan tanpa overflow',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(844, 390);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const NusaKantinApp());
    await tester.pumpAndSettle();

    // Tambah 1 item lalu pindah ke tab Pesanan
    await tester.tap(find.byIcon(Icons.add).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pesanan'));
    await tester.pumpAndSettle();

    expect(find.text('Pesan Sekarang'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Tablet menggunakan NavigationRail, MenuGrid, dan MenuDetail berdampingan',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1024, 768);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const NusaKantinApp());
    await tester.pumpAndSettle();

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
    expect(find.byType(MenuGrid), findsOneWidget);
    expect(find.byType(MenuDetail), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}