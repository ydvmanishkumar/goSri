import 'package:flutter/material.dart';

class ChangeLanguageScreen extends StatefulWidget {
  const ChangeLanguageScreen({super.key});

  @override
  State<ChangeLanguageScreen> createState() => _ChangeLanguageScreenState();
}

class _ChangeLanguageScreenState extends State<ChangeLanguageScreen> {
  String selectedLang = 'English';

  final languages = [
    {'flag': '🇮🇳', 'name': 'Hindi'},
    {'flag': '🇮🇳', 'name': 'English'},
    {'flag': '🇮🇳', 'name': 'Marathi'},
    {'flag': '🇮🇳', 'name': 'Tamil'},
    {'flag': '🇮🇳', 'name': 'Gujarati'},
    {'flag': '🇮🇳', 'name': 'Telugu'},
  ];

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
          'Change Language',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: languages.length,
        itemBuilder: (context, index) {
          final lang = languages[index];
          return ListTile(
            leading: Text(lang['flag']!, style: const TextStyle(fontSize: 22)),
            title: Text(
              lang['name']!,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
            trailing: Radio<String>(
              value: lang['name']!,
              groupValue: selectedLang,
              onChanged: (value) {
                setState(() {
                  selectedLang = value!;
                });
              },
              activeColor: Colors.amber,
            ),
          );
        },
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SizedBox(
          height: 45,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.amber,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () {},
            child: const Text(
              'Save',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
