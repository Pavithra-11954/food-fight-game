import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:food_fight_game/main.dart';

void main() {
  testWidgets('Home screen shows title and Play button', (WidgetTester tester) async {
    await tester.pumpWidget(const FoodFightApp());

    expect(find.text('FOOD FIGHT'), findsOneWidget);
    expect(find.textContaining('PLAY'), findsOneWidget);
  });
}
