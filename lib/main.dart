import 'package:flight_booking/welcome_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  runApp(const FlightBookingApp());
}

class FlightBookingApp extends StatelessWidget {
  const FlightBookingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flight Booking',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const WelcomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
