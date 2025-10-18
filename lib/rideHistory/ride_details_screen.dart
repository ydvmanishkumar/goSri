import 'package:flutter/material.dart';

class RideDetailsScreen extends StatelessWidget {
  const RideDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text(
          "Ride Details",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            const Text(
              "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla facilisi. Sed ut perspiciatis unde omnis iste natus error.",
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 16),
            const Text(
              "Complete Ride",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const Row(
              children: [
                Icon(Icons.radio_button_checked, color: Colors.green, size: 16),
                SizedBox(width: 6),
                Text(
                  "Marina Beach, Chennai",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const Padding(
              padding: EdgeInsets.only(left: 24, top: 8, bottom: 8),
              child: Text(
                "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
              ),
            ),
            const Row(
              children: [
                Icon(Icons.radio_button_checked, color: Colors.red, size: 16),
                SizedBox(width: 6),
                Text(
                  "T. Nagar, Chennai",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const Padding(
              padding: EdgeInsets.only(left: 24, top: 8, bottom: 8),
              child: Text(
                "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
              ),
            ),
            const Divider(height: 32),
            const Text("Distance traveled: 2.5 KM"),
            const SizedBox(height: 8),
            const Text("Total Price: \$4.23"),
            const SizedBox(height: 8),
            const Text("Payment type: cash"),
            const SizedBox(height: 8),
            const Text("User Rating: 3.4"),
          ],
        ),
      ),
    );
  }
}
