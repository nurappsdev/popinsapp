import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:popinsapp/core/services/tts_service.dart';
import 'package:popinsapp/features/auth/presentation/create_account_screen.dart';
import 'package:popinsapp/features/setup_profile/presentation/setup_profile_screen.dart';

void main() {
  testWidgets('Create Account click goes to Setup Profile before API', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(home: CreateAccountScreen(ttsService: TtsService())),
    );
    await tester.pump();

    // Fields are empty: before the API, the click must still navigate.
    await tester.tap(find.text('Create Account').last);
    await tester.pumpAndSettle();

    expect(find.byType(SetupProfileScreen), findsOneWidget);
  });
}
