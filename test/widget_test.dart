// This is a basic Flutter widget test.
// We're updating it to test our actual KaamConnect app, not the default counter.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// Make sure your package name in pubspec.yaml is 'kaamconnect'
import 'package:kaamconnect/main.dart'; 

void main() {
  testWidgets('App starts and displays SplashScreen', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(MyApp());

    // Wait for the splash screen animations and navigation logic to settle.
    // We add a longer duration to ensure all async operations (like checkAuthStatus) complete.
    await tester.pumpAndSettle(Duration(seconds: 3));

    // After the splash screen, we expect to be on the LocationPermissionScreen
    // or MainAppShell. Let's verify that the SplashScreen is gone
    // and one of the next screens is present.
    expect(find.byType(SplashScreen), findsNothing);

    // Let's check if the LocationPermissionScreen is visible,
    // as this is our initial prototype flow.
    expect(find.text('Enable Your Location'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);
  });
}
