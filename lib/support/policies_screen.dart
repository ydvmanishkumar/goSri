import 'package:flutter/material.dart';

class PoliciesScreen extends StatelessWidget {
  const PoliciesScreen({super.key});

  final List<Map<String, String>> policies = const [
    {
      'title': 'Terms of Service',
      'content':
          'These are the terms and conditions that govern your use of our services.',
    },
    {
      'title': 'Privacy Policy',
      'content': 'We value your privacy and describe how your data is handled.',
    },
    {
      'title': 'Cookie Policy',
      'content': 'This explains how we use cookies and similar technologies.',
    },
    {
      'title': 'Refund Policy',
      'content':
          'Our refund policy outlines the rules for getting your money back.',
    },
    {
      'title': 'Accessibility Policy',
      'content':
          'We are committed to making our services accessible to everyone.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(),
        title: const Text(
          "Policies",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),

        centerTitle: false,
        elevation: 0,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: policies.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final policy = policies[index];
          return ExpansionTile(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: const BorderSide(color: Colors.grey),
            ),
            collapsedShape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: const BorderSide(color: Colors.grey),
            ),
            tilePadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
            title: Text(
              policy['title']!,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  policy['content']!,
                  style: const TextStyle(fontSize: 14),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
