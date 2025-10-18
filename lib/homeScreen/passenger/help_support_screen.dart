import 'package:flutter/material.dart';

class HelpSupportScreen extends StatefulWidget {
  const HelpSupportScreen({super.key});

  @override
  State<HelpSupportScreen> createState() => _HelpSupportScreenState();
}

class _HelpSupportScreenState extends State<HelpSupportScreen> {
  int? expandedIndex;

  final List<Map<String, String>> faqs = [
    {
      'q': 'How do I use this service?',
      'a':
          'Lorem ipsum dolor sit amet consectetur. Ultrici es tincidunt eleifend vitae.',
    },
    {
      'q': 'How do I pay for local ride?',
      'a':
          'Lorem ipsum dolor sit amet consectetur. Ultrici es tincidunt eleifend vitae.',
    },
    {
      'q': 'How do I pay for local ride?',
      'a':
          'Lorem ipsum dolor sit amet consectetur. Ultrici es tincidunt eleifend vitae.',
    },
    {
      'q': 'How do I pay for local ride?',
      'a':
          'Lorem ipsum dolor sit amet consectetur. Ultrici es tincidunt eleifend vitae.',
    },
    {
      'q': 'How do I use this service?',
      'a':
          'Lorem ipsum dolor sit amet consectetur. Ultrici es tincidunt eleifend vitae.',
    },
    {
      'q': 'How do I use this service?',
      'a':
          'Lorem ipsum dolor sit amet consectetur. Ultrici es tincidunt eleifend vitae.',
    },
    {
      'q': 'How do I use this service?',
      'a':
          'Lorem ipsum dolor sit amet consectetur. Ultrici es tincidunt eleifend vitae.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: const Text(
          'Help & Support',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            const Text(
              'FAQs',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ...faqs.asMap().entries.map((entry) {
              int index = entry.key;
              String question = entry.value['q']!;
              String answer = entry.value['a']!;

              return Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                  side: const BorderSide(color: Colors.grey, width: 0.4),
                ),
                margin: const EdgeInsets.only(bottom: 8),
                child: ExpansionTile(
                  tilePadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  title: Text(question, style: const TextStyle(fontSize: 14)),
                  initiallyExpanded: expandedIndex == index,
                  onExpansionChanged: (expanded) {
                    setState(() {
                      expandedIndex = expanded ? index : null;
                    });
                  },
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: Text(
                        answer,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Colors.black87,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.amber,
        unselectedItemColor: Colors.black54,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: 'Favorite',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
