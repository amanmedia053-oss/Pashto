import 'package:flutter_test/flutter_test.dart';
import 'package:pashto_azkar/main.dart';

void main() {
  testWidgets('کور پاڼه ښکاري', (tester) async {
    await tester.pumpWidget(const AzkarApp());
    expect(find.text('سهار اذکار'), findsOneWidget);
    expect(find.text('تسبیح شمېرونکی'), findsOneWidget);
  });
}
