import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:toko_farhan/main.dart';
import 'package:toko_farhan/providers/auth_provider.dart';
import 'package:toko_farhan/providers/keranjang_provider.dart';

void main() {
  testWidgets('Home screen loads with app title', (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => AuthProvider()),
          ChangeNotifierProvider(create: (_) => KeranjangProvider()),
        ],
        child: const TokoFarhanApp(),
      ),
    );

    expect(find.text('TOKO FARHAN'), findsOneWidget);
    expect(find.text('Belanja mudah, harga terjangkau'), findsOneWidget);
  });
}
