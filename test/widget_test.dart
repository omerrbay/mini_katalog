import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mini_katalog/main.dart';
import 'package:mini_katalog/state/cart.dart';

void main() {
  testWidgets('Ana sayfa -> detay -> sepete ekle -> sepet akışı',
      (tester) async {
    cart.clear();
    // Telefon boyutunda ekran (iPhone 14 benzeri).
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const MiniKatalogApp());

    // Yükleniyor göstergesi, ardından ürünler.
    expect(find.byType(CircularProgressIndicator), findsWidgets);
    // Simüle edilen ağ gecikmesini (fake time) ilerlet, asset okumasını bekle.
    await tester.pump(const Duration(milliseconds: 500));
    for (var i = 0; i < 20 && find.byType(GridView).evaluate().isEmpty; i++) {
      await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 50)));
      await tester.pump();
    }

    expect(find.text('Keşfet'), findsOneWidget);
    expect(find.byType(GridView), findsOneWidget);

    // Arama ile filtrele.
    await tester.enterText(find.byType(TextField), 'homepod mini');
    await tester.pump();
    expect(find.text('HomePod Mini'), findsOneWidget);

    // Detay sayfasına git (route argument).
    await tester.tap(find.text('HomePod Mini'));
    await tester.pumpAndSettle();
    expect(find.text('Açıklama'), findsOneWidget);

    // Sepete ekle -> state güncellenir.
    await tester.tap(find.text('Sepete Ekle'));
    await tester.pump();
    expect(cart.count, 1);
    expect(find.text('Sepete Ekle (1)'), findsOneWidget);

    // Sepete git.
    await tester.tap(find.byTooltip('Sepet'));
    await tester.pumpAndSettle();
    expect(find.text('Siparişi Tamamla'), findsOneWidget);
    expect(find.text('\$99.00'), findsOneWidget);
  });
}
