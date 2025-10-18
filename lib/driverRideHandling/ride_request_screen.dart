import 'package:flutter/material.dart';

class RideRequestScreen extends StatelessWidget {
  const RideRequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Ride Requests',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _rideRequestCard(
            context,
            "Marina Beach, Chennai",
            "T. Nagar, Chennai",
          ),
          const SizedBox(height: 12),
          _rideRequestCard(context, "Anna Nagar, Chennai", "Tambaram, Chennai"),
        ],
      ),
    );
  }

  Widget _rideRequestCard(BuildContext context, String pickup, String drop) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Pickup: $pickup"),
            const SizedBox(height: 4),
            Text("Drop: $drop"),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(onPressed: () {}, child: const Text("Decline")),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber,
                  ),
                  onPressed: () {
                    Navigator.pushNamed(context, '/pickup');
                  },
                  child: const Text("Accept"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
