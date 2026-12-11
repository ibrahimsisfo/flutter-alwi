import 'package:flutter_test/flutter_test.dart';
import 'package:miawmiaw/main.dart';

void main() {
  testWidgets('App renders ArenaPlay home', (WidgetTester tester) async {
    await tester.pumpWidget(const ArenaPlayApp());
    expect(find.text('ArenaPlay'), findsWidgets);
  });
}
