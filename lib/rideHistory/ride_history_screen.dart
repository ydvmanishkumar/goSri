import 'package:flutter/material.dart';
import 'ride_details_screen.dart';

class RideHistoryScreen extends StatelessWidget {
  const RideHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text(
          "Ride History",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        actions: [
          Switch(value: true, onChanged: (value) {}),
          const Padding(
            padding: EdgeInsets.only(right: 12.0),
            child: Icon(Icons.notifications_none, color: Colors.black),
          ),
        ],
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(12.0),
            child: Row(
              children: [
                FilterChip(label: Text("Date range"), onSelected: null),
                SizedBox(width: 8),
                FilterChip(label: Text("payment type"), onSelected: null),
                SizedBox(width: 8),
                FilterChip(label: Text("ride status"), onSelected: null),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: 5,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(12),
                    title: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Icon(
                              Icons.radio_button_checked,
                              color: Colors.green,
                              size: 14,
                            ),
                            SizedBox(width: 6),
                            Text("Marina Beach, Chennai"),
                          ],
                        ),
                        const Row(
                          children: [
                            Icon(
                              Icons.radio_button_checked,
                              color: Colors.red,
                              size: 14,
                            ),
                            SizedBox(width: 6),
                            Text("T. Nagar, Chennai"),
                          ],
                        ),
                      ],
                    ),
                    subtitle: const Padding(
                      padding: EdgeInsets.only(top: 8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("02 Dec 25"),
                          Text("completed"),
                          Text(
                            "view more",
                            style: TextStyle(color: Colors.blue),
                          ),
                        ],
                      ),
                    ),
                    trailing: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Text(
                          "+\$200",
                          style: TextStyle(color: Colors.green),
                        ),
                        const Text("4.5KM"),
                      ],
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const RideDetailsScreen(),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
