import 'package:flutter/material.dart';

class ContactSupportScreen extends StatelessWidget {
  const ContactSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Back Button
              GestureDetector(
                onTap: () {
                  Navigator.pop(context); // Now this works
                },
                child: const Icon(Icons.arrow_back, size: 24),
              ),
              const SizedBox(height: 16),

              // Heading
              const Text(
                'Contact Support',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                "We're here to help! Fill out the form below, and we'll get back to you soon.",
                style: TextStyle(fontSize: 14, color: Colors.black54),
              ),
              const SizedBox(height: 10),
              const Text(
                "Phone: +1-800-123-4567.\nEmail: support@example.com .",
                style: TextStyle(fontSize: 13),
              ),
              const SizedBox(height: 24),

              // Input Fields
              const CustomInputField(hintText: 'Full Name'),
              const SizedBox(height: 12),
              const CustomInputField(hintText: 'Email Address'),
              const SizedBox(height: 12),
              const CustomInputField(hintText: 'Subject'),
              const SizedBox(height: 12),
              const CustomInputField(hintText: 'Message', maxLines: 3),
              const SizedBox(height: 12),
              const CustomInputField(
                hintText: 'Attachment',
                icon: Icons.attachment,
              ),

              const SizedBox(height: 24),

              // Submit Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber,
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: () {
                    // Submit logic can be added here
                  },
                  child: const Text(
                    'Done',
                    style: TextStyle(fontSize: 16, color: Colors.black),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomInputField extends StatelessWidget {
  final String hintText;
  final int maxLines;
  final IconData? icon;

  const CustomInputField({
    super.key,
    required this.hintText,
    this.maxLines = 1,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      maxLines: maxLines,
      decoration: InputDecoration(
        hintText: hintText,
        filled: true,
        fillColor: Colors.grey.shade200,
        prefixIcon: icon != null ? Icon(icon, color: Colors.black45) : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(25),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 14,
        ),
      ),
    );
  }
}
