// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:provider/provider.dart';
import 'package:brahmastra_gym/services/gym_state.dart';
import 'package:brahmastra_gym/main.dart';

void main() {
  testWidgets('Brahmastra Gym smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => GymState(),
        child: const BrahmastraGymApp(),
      ),
    );

    // Verify that the app title is present.
    expect(find.text('Brahmastra Gym'), findsOneWidget);
    expect(find.text('Choose your role'), findsOneWidget);
  });
}
