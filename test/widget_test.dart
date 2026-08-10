import 'package:flutter_test/flutter_test.dart';
import 'package:flashcard_quiz_app/main.dart';

void main() {
  testWidgets('Flashcard quiz app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const FlashcardApp());
    expect(find.text('Flashcard Quiz'), findsOneWidget);
  });
}
