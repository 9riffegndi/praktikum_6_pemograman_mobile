import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:kasir_kita/main.dart';

void main() {
  testWidgets('Katalog menampilkan 4 produk dengan harga Rupiah', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Lihat Katalog (Sumber QR)'));
    await tester.pumpAndSettle();

    expect(find.text('Roti Coklat'), findsOneWidget);
    expect(find.text('BRG-002'), findsOneWidget);
    expect(find.text('Rp 12.000'), findsOneWidget);
  });

  testWidgets('Mesin kasir awalnya kosong dengan total Rp 0', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Masuk ke Mesin Kasir'));
    await tester.pumpAndSettle();

    expect(find.text('Keranjang kosong. Scan produk!'), findsOneWidget);
    expect(find.text('Rp 0'), findsOneWidget);
    expect(find.byIcon(Icons.qr_code_scanner), findsOneWidget);
  });
}
