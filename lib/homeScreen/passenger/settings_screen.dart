import 'package:flutter/material.dart';
import 'change_password_screen.dart';
import 'change_language_screen.dart';
import 'privacy_policy_screen.dart';
import 'contact_us_screen.dart';
import 'delete_account_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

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
          'Settings',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _settingTile(
            context,
            'Change Password',
            const ChangePasswordScreen(),
          ),
          _settingTile(
            context,
            'Change Language',
            const ChangeLanguageScreen(),
          ),
          _settingTile(context, 'Privacy Policy', const PrivacyPolicyScreen()),
          _settingTile(
            context,
            'Contact Us',
            const ContactUsScreen(),
          ), // ✅ added
          _settingTile(
            context,
            'Delete Account',
            const DeleteAccountScreen(),
            isDelete: true,
          ),
        ],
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

  Widget _settingTile(
    BuildContext context,
    String title,
    Widget? screen, {
    bool isDelete = false,
  }) {
    return ListTile(
      title: Text(
        title,
        style: TextStyle(
          color: isDelete ? Colors.red : Colors.black,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {
        if (screen != null) {
          Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
        }
      },
    );
  }
}
