import 'package:flutter_test/flutter_test.dart';
import 'package:memory_app/main.dart';

void main() {
  testWidgets('App loads successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const MemoryApp());
    expect(find.text('场景'), findsWidgets);
    expect(find.text('日历'), findsWidgets);
    expect(find.text('成长'), findsWidgets);
  });
}
