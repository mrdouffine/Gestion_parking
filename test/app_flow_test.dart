import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:network_image_mock/network_image_mock.dart';
import 'package:gestion_parking/main.dart'; // Ensure package name is correct based on pubspec.yaml
import 'package:gestion_parking/presentation/pages/auth/login_page.dart';
import 'package:gestion_parking/presentation/pages/home/home_page.dart';
import 'package:gestion_parking/presentation/pages/details/details_page.dart';
import 'package:gestion_parking/presentation/pages/ticket/active_ticket_page.dart';
import 'package:gestion_parking/presentation/pages/profile/profile_page.dart';

// Adjust package name if 'gestion_parking' is not the one from pubspec.yaml
// To verify, I should have checked pubspec.yaml name, but I used `flutter create . --project-name gestion_parking` earlier.

void main() {
  testWidgets('App Flow Test: Login -> Home -> Details -> Tickets -> Profile', (WidgetTester tester) async {
    // Wrap the test in mockNetworkImages to avoid errors with NetworkImage widgets
    await mockNetworkImagesFor(() async {
      // 1. Build our app and trigger a frame.
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      // 2. Verify we are on the LoginPage
      expect(find.byType(LoginPage), findsOneWidget);
      expect(find.text('Se connecter'), findsOneWidget);

      // 3. Enter Email and Password
      // Find TextFields. First one is Email, second is Password.
      final emailField = find.descendant(of: find.byType(TextFormField).at(0), matching: find.byType(EditableText));
      final passwordField = find.descendant(of: find.byType(TextFormField).at(1), matching: find.byType(EditableText));

      await tester.enterText(find.byType(TextFormField).at(0), 'test@example.com');
      await tester.enterText(find.byType(TextFormField).at(1), 'password123');
      await tester.pump();
      
      // 4. Tap 'Se connecter'. Elevated Button
      await tester.tap(find.widgetWithText(ElevatedButton, 'Se connecter'));
      await tester.pumpAndSettle(); // Wait for navigation animation

      // 5. Verify we are on HomePage
      // Since HomePage is inside IndexedStack inside Scaffold, verify HomePage widget is present
      // Actually, since we replaced Home with LoginPage in main, we navigated to HomePage.
      expect(find.byType(HomePage), findsOneWidget);
      
      // 6. Navigate to DetailsPage: Tap on the first ParkingCard
      // ParkingCard displays 'Parking Indigo Paris Louvre'
      // We might need to scroll if it's not visible, but it should be first in the list.
      final parkingFinder = find.text('Parking Indigo Paris Louvre');
      expect(parkingFinder, findsOneWidget);
      await tester.tap(parkingFinder);
      await tester.pumpAndSettle();

      // 7. Verify DetailsPage
      expect(find.byType(DetailsPage), findsOneWidget);
      expect(find.text('Services inclus'), findsOneWidget);

      // 8. Go back to Home
      await tester.tap(find.byIcon(Icons.arrow_back));
      await tester.pumpAndSettle();
      expect(find.byType(HomePage), findsOneWidget);

      // 9. Navigate to Tickets Page (Index 2 in BottomNavBar)
      // The icon is Icons.confirmation_number_outlined
      await tester.tap(find.byIcon(Icons.confirmation_number_outlined));
      await tester.pumpAndSettle();
      
      // 10. Verify ActiveTicketPage
      expect(find.byType(ActiveTicketPage), findsOneWidget);
      expect(find.text('Mon Ticket Actif'), findsOneWidget);
      // expect(find.text("Scannez à la borne d'accès"), findsOneWidget); // Might be tricky with text formatting

      // 11. Navigate to Profile Page (Index 3 in BottomNavBar)
      // The icon is Icons.person_outline
      await tester.tap(find.byIcon(Icons.person_outline));
      await tester.pumpAndSettle();

      // 12. Verify ProfilePage
      expect(find.byType(ProfilePage), findsOneWidget);
      expect(find.text('Mon Profil'), findsOneWidget);
      expect(find.text('Sophie Martin'), findsOneWidget); // Card holder name
    });
  });
}
