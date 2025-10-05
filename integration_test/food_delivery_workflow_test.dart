import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:nestafar_assignment_app/main.dart' as app;
import 'package:nestafar_assignment_app/ui/screens/cart_screen.dart';
import 'package:nestafar_assignment_app/ui/screens/checkout_screen.dart';
import 'package:nestafar_assignment_app/ui/screens/home_screen.dart';
import 'package:nestafar_assignment_app/ui/screens/order_confirmation_screen.dart';
import 'package:nestafar_assignment_app/ui/screens/restaurant_detail_screen.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('🍔 Full Food Ordering Workflow', () {
    testWidgets('User orders food from home → confirmation', (tester) async {
      // Launch app
      app.main();
      await tester.pumpAndSettle();

      // --- Step 1: Verify home screen ---
      expect(find.byType(HomeScreen), findsOneWidget);

      // --- Step 2: Tap a restaurant card ---
      final firstRestaurant = find.byKey(Key("restaurantCard_0"));
      await tester.tap(firstRestaurant);
      await tester.pumpAndSettle();

      // --- Step 3: On Restaurant Detail Screen ---
      expect(find.byType(RestaurantDetailScreen), findsOneWidget);

      // Tap on first menu item’s “Add” button
      final addBtn0 = find.byKey(Key("menuAddBtn_menuCard_0"));
      final addBtn1 = find.byKey(Key("menuAddBtn_menuCard_1"));
      final addBtn2 = find.byKey(Key("menuAddBtn_menuCard_2"));
      await tester.tap(addBtn0);
      await tester.pumpAndSettle();
      await tester.tap(addBtn1);
      await tester.pumpAndSettle();
      await tester.tap(addBtn2);
      await tester.pumpAndSettle();

      // --- Step 4: Go back to restaurant list ---

      final backBtn = find.byKey(Key("restaurantDetailScreenBackBtn"));
      await tester.tap(backBtn);
      await tester.pumpAndSettle();
      // await tester.pageBack();
      // await tester.pumpAndSettle();

      // --- Step 5: Tap cart icon ---
      final cartIcon = find.byKey(Key("cartBtn"));
      await tester.tap(cartIcon);
      await tester.pumpAndSettle();

      // --- Step 6: Verify cart contents ---
      expect(find.byType(CartScreen), findsOneWidget);
      // expect(find.textContaining('Proceed to Checkout'), findsOneWidget);

      // Tap “Proceed to Checkout”
      await tester.tap(find.byKey(Key("placeOrderBtn")));
      await tester.pumpAndSettle();

      // --- Step 7: On Checkout screen ---
      expect(find.byType(CheckoutScreen), findsOneWidget);

      // Tap “Confirm & Pay”
      await tester.tap(find.byKey(Key("confirmPayBtn")));
      await tester.pump(const Duration(seconds: 4));
      // await tester.pumpAndSettle(const Duration(seconds: 1));

      // --- Step 8: Verify Order Confirmation screen ---
      expect(find.byType(OrderConfirmationScreen), findsOneWidget);

      // Tap back to home
      await tester.tap(find.byKey(Key("backToHomeBtn")));
      await tester.pumpAndSettle();

      // --- Step 9: Back on home screen ---
      expect(find.byType(HomeScreen), findsWidgets);
    });
  });
}
