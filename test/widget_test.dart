import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shopsy/main.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  Future<void> launchToHome(WidgetTester tester) async {
    tester.view.physicalSize = const Size(414 * 2, 896 * 2);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Continue with Google'));
    await tester.pumpAndSettle();
  }

  testWidgets('Navigates Onboarding -> Sign In -> Home -> Product Detail',
      (WidgetTester tester) async {
    await launchToHome(tester);

    // Home Screen checks
    expect(find.text('Dhaka, Banassre'), findsOneWidget);
    expect(find.text('Exclusive Offer'), findsOneWidget);
    expect(find.text('Best Selling'), findsOneWidget);
    expect(find.text('Groceries'), findsOneWidget);

    // Tap Red Apple card to open Product Detail
    await tester.tap(find.text('Red Apple'));
    await tester.pumpAndSettle();

    expect(find.text('Product Detail'), findsOneWidget);
    expect(find.text('Nutritions'), findsOneWidget);
    expect(find.text('100gr'), findsOneWidget);
    expect(find.text('Review'), findsOneWidget);
    expect(find.text('Add To Basket'), findsOneWidget);

    // Increment quantity and add to basket
    await tester.tap(find.byIcon(Icons.add_rounded));
    await tester.pumpAndSettle();
    expect(find.text('2'), findsOneWidget);
    expect(find.text('\$9.98'), findsOneWidget);

    await tester.tap(find.text('Add To Basket'));
    await tester.pumpAndSettle();

    // Go back and open Cart tab
    await tester.tap(find.byIcon(Icons.arrow_back_ios_new_rounded));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Cart'));
    await tester.pumpAndSettle();

    expect(find.text('My Cart'), findsOneWidget);
    expect(find.text('Go to Checkout'), findsOneWidget);

    await tester.tap(find.text('Go to Checkout'));
    await tester.pumpAndSettle();

    expect(find.text('Checkout'), findsOneWidget);
    expect(find.text('Place Order'), findsOneWidget);
  });

  testWidgets('Explore category grid, search, favourite, and account tabs work',
      (WidgetTester tester) async {
    await launchToHome(tester);

    // Explore tab
    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();

    expect(find.text('Find Products'), findsOneWidget);
    expect(find.text('Dairy & Eggs'), findsOneWidget);
    expect(find.text('Beverages'), findsOneWidget);

    // Search for Egg
    await tester.enterText(find.byType(TextField), 'Egg');
    await tester.pumpAndSettle();

    expect(find.text('Egg Chicken Red'), findsOneWidget);
    expect(find.text('Egg Chicken White'), findsOneWidget);
    expect(find.byIcon(Icons.tune_rounded), findsOneWidget);

    // Favourite tab (wishlist first product first)
    await tester.tap(find.byIcon(Icons.favorite_border_rounded).first);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Favourite'));
    await tester.pumpAndSettle();

    expect(find.text('Add All To Cart'), findsOneWidget);

    // Account tab
    await tester.tap(find.text('Account'));
    await tester.pumpAndSettle();

    expect(find.text('Afsar Hossen'), findsOneWidget);
    expect(find.text('Imshuvo97@gmail.com'), findsOneWidget);
    expect(find.text('Orders'), findsOneWidget);
    expect(find.text('Delivery Address'), findsOneWidget);
    expect(find.text('Log Out'), findsOneWidget);
  });
}
