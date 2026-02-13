import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gestion_parking/main.dart';
import 'package:gestion_parking/presentation/pages/auth/login_page.dart';

void main() {
  group('App Basic Tests', () {
    testWidgets('App should start and show LoginPage', (WidgetTester tester) async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      // Verify we are on the LoginPage
      expect(find.byType(LoginPage), findsOneWidget);
      expect(find.text('Se connecter'), findsWidgets);
      
      print('✓ LoginPage loads successfully');
    });

    testWidgets('LoginPage has required form fields', (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      // Check for TextFormFields (Email and Password)
      expect(find.byType(TextFormField), findsNWidgets(2));
      
      // Check for email field hint
      expect(find.text('exemple@parking.fr'), findsOneWidget);
      
      // Check for password field hint (obscured text)
      expect(find.text('••••••••'), findsOneWidget);
      
      print('✓ LoginPage has all required fields');
    });

    testWidgets('LoginPage has remember me checkbox', (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      // Check for checkbox
      expect(find.byType(Checkbox), findsOneWidget);
      expect(find.text('Se souvenir de moi'), findsOneWidget);
      
      print('✓ LoginPage has remember me checkbox');
    });

    testWidgets('Can toggle password visibility', (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      // Find the visibility toggle button
      final visibilityButton = find.byIcon(Icons.visibility_outlined);
      expect(visibilityButton, findsOneWidget);
      
      // Tap to toggle visibility
      await tester.tap(visibilityButton);
      await tester.pumpAndSettle();
      
      // Should now show visibility_off icon
      expect(find.byIcon(Icons.visibility_off_outlined), findsOneWidget);
      
      print('✓ Password visibility toggle works');
    });
  });
}
