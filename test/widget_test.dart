import 'package:dice_roller/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows a die and rolls it', (tester) async {
    await tester.pumpWidget(const DiceRoller());
    expect(find.text('Roll Dice'), findsOneWidget);

    await tester.tap(find.text('Roll Dice'));
    await tester.pump();
    expect(find.text('Roll Dice'), findsOneWidget);
  });
}
