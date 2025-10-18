import 'package:flutter/material.dart';

class UploadDocumentsScreen extends StatelessWidget {
  const UploadDocumentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> options = [
      {
        "title": "Driving License",
        "route": "/uploadLicense",
        "icon": Icons.drive_eta,
      },
      {"title": "Vehicle RC", "route": "/uploadRC", "icon": Icons.car_repair},
      {
        "title": "Insurance Copy",
        "route": "/uploadInsurance",
        "icon": Icons.description,
      },
      {
        "title": "Aadhar Card",
        "route": "/uploadAadhar",
        "icon": Icons.perm_identity,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: const Text(
          "Upload Documents",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const Text(
              "Please upload the required documents for verification.",
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            // List of document upload cards
            ...options.map((item) {
              return Card(
                elevation: 3,
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: ListTile(
                  leading: Icon(item["icon"], color: Colors.amber),
                  title: Text(item["title"]),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 18),
                  onTap: () => Navigator.pushNamed(context, item["route"]),
                ),
              );
            }).toList(),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                // Final submission or next step
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Submitted for Verification")),
                );
                Navigator.pushNamed(context, '/approval_success');
              },
              child: const Text("Submit for Verification"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                foregroundColor: Colors.black,
                minimumSize: const Size.fromHeight(50),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
