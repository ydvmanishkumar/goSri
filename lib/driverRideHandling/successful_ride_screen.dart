// successful_ride_screen.dart
import 'package:flutter/material.dart';

class SuccessfulRideScreen extends StatelessWidget {
  const SuccessfulRideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          'Complete Ride',
          style: TextStyle(color: Colors.black),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Successful Ride Details',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const Text('Pickup Location:'),
            const Text('Marina Beach, Chennai', style: TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            const Text('Drop Location:'),
            const Text('T. Nagar, Chennai', style: TextStyle(fontSize: 16)),
            const SizedBox(height: 16),
            const Text(
              'Distance Travelled: 2.2 KM',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 8),
            const Text('Total Fare: ₹54.23', style: TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            const Text('Payment Type: Cash', style: TextStyle(fontSize: 16)),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                minimumSize: const Size.fromHeight(50),
              ),
              child: const Text('Complete Ride'),
            ),
          ],
        ),
      ),
    );
  }
}
