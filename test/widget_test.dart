import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_booking/main.dart';

void main() {
  testWidgets('Hotel Booking App signup page test',
      (WidgetTester tester) async {
    await tester.pumpWidget(const HotelBookingApp());

    expect(find.text('SARAWAK HORIZON'), findsOneWidget);
    expect(find.text('HOTEL & RESORT'), findsOneWidget);

    expect(find.text('Full Name'), findsOneWidget);
    expect(find.text('Email Address'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Confirm Password'), findsOneWidget);

    expect(find.byType(TextField), findsNWidgets(4));
    expect(find.byType(ElevatedButton), findsOneWidget);
    expect(find.text('Log In'), findsOneWidget);
  });
}