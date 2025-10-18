import 'package:flutter/material.dart';

class UserIdentityFormScreen extends StatefulWidget {
  const UserIdentityFormScreen({super.key});

  @override
  State<UserIdentityFormScreen> createState() => _UserIdentityFormScreenState();
}

class _UserIdentityFormScreenState extends State<UserIdentityFormScreen> {
  final _formKey = GlobalKey<FormState>();

  String? selectedCity;
  String? selectedState;
  String? selectedCountry;

  final List<String> cities = ['Dehradun', 'Delhi', 'Mumbai'];
  final List<String> states = ['Uttarakhand', 'Maharashtra', 'Delhi'];
  final List<String> countries = ['India', 'USA', 'UK'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const Align(
                  alignment: Alignment.centerLeft,
                  child: BackButton(),
                ),

                // Profile Image with Camera Button
                Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    const CircleAvatar(
                      radius: 50,
                      backgroundImage: AssetImage(
                        'images/profile.png',
                      ), // Replace with your image
                    ),
                    CircleAvatar(
                      radius: 14,
                      backgroundColor: Colors.pink,
                      child: const Icon(
                        Icons.videocam,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Text Fields
                _buildTextField(hint: "Full Name"),
                _buildTextField(
                  hint: "Email Address",
                  keyboardType: TextInputType.emailAddress,
                ),
                _buildTextField(
                  hint: "Phone Number",
                  keyboardType: TextInputType.phone,
                ),
                _buildTextField(hint: "Street Address"),

                // Dropdowns
                _buildDropdown("City", cities, selectedCity, (value) {
                  setState(() => selectedCity = value);
                }),
                _buildDropdown("State/Province", states, selectedState, (
                  value,
                ) {
                  setState(() => selectedState = value);
                }),
                _buildDropdown("Country", countries, selectedCountry, (value) {
                  setState(() => selectedCountry = value);
                }),

                const SizedBox(height: 32),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.yellow,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    minimumSize: const Size.fromHeight(50),
                  ),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      print("Form valid. Navigating to Upload Documents...");
                      Navigator.pushNamed(context, '/choose_role');
                    }
                  },

                  child: const Text("Continue"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String hint,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: TextFormField(
        keyboardType: keyboardType,
        decoration: InputDecoration(
          hintText: hint,
          filled: true,
          fillColor: Colors.grey.shade100,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none,
          ),
        ),
        validator:
            (value) => value == null || value.isEmpty ? 'Required' : null,
      ),
    );
  }

  Widget _buildDropdown(
    String label,
    List<String> items,
    String? selectedItem,
    void Function(String?) onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: DropdownButtonFormField<String>(
        value: selectedItem,
        hint: Text(label),
        items:
            items
                .map((item) => DropdownMenuItem(value: item, child: Text(item)))
                .toList(),
        onChanged: onChanged,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.grey.shade100,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none,
          ),
        ),
        validator:
            (value) => value == null || value.isEmpty ? 'Required' : null,
      ),
    );
  }
}
