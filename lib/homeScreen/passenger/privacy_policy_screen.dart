import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: const Text(
          'Privacy Policy',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: const Text(
          'Privacy Policy for Ride share\n\n'
          'Lorem ipsum dolor sit amet consectetur. Ornare adipiscing odio egestas nulla. '
          'Egestas non malesuada ornare at. Pharetra diam turpis sed sed arcu sit. '
          'Neque ac eget at feugiat feugiat maecenas quisque integer. Vulputate quis '
          'massa gravida sed dictum. Orci imperdiet lectus neque justo nisl euismod.\n\n'
          'This is a sample privacy policy text that you can replace with your actual content.',
          style: TextStyle(fontSize: 14, color: Colors.black87, height: 1.4),
        ),
      ),
    );
  }
}
