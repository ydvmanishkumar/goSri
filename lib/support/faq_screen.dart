import 'package:flutter/material.dart';

class FAQScreen extends StatelessWidget {
  const FAQScreen({super.key});

  final List<Map<String, String>> faqs = const [
    {
      'question': 'How do I update my profile details?',
      'answer': 'Go to Settings > Edit Profile to update your details.',
    },
    {
      'question': 'What payment methods are accepted?',
      'answer': 'We accept UPI, credit/debit cards, and net banking.',
    },
    {
      'question': 'How do I contact support?',
      'answer': 'Go to Help > Contact Support to reach out to us.',
    },
    {
      'question': 'Can I change my subscription plan?',
      'answer': 'Yes, visit Settings > Subscription to modify your plan.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(),
        title: const Text(
          "Frequently Asked Questions",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),

        centerTitle: false,
        elevation: 0,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: faqs.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final faq = faqs[index];
          return ExpansionTile(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: const BorderSide(color: Colors.grey),
            ),
            tilePadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
            collapsedShape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: const BorderSide(color: Colors.grey),
            ),
            title: Text(
              faq['question']!,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  faq['answer']!,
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
