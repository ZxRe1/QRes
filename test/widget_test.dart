import 'package:flutter_test/flutter_test.dart';
import 'package:qress/main.dart';

void main() {
  testWidgets('QRess app starts', (tester) async {
    await tester.pumpWidget(const QRessApp());
    await tester.pump();
    expect(find.text('QRess'), findsOneWidget);
    expect(find.text('Buat QR'), findsOneWidget);
  });
}
