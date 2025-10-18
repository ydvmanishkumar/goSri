import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

class UpdateVehicleInfoScreen extends StatefulWidget {
  const UpdateVehicleInfoScreen({Key? key}) : super(key: key);

  @override
  State<UpdateVehicleInfoScreen> createState() =>
      _UpdateVehicleInfoScreenState();
}

class _UpdateVehicleInfoScreenState extends State<UpdateVehicleInfoScreen> {
  String? selectedVehicleType;
  String? selectedFuelType;
  String? selectedTransmissionType;
  File? vehicleImage;

  Future<void> _pickVehicleImage() async {
    final result = await FilePicker.platform.pickFiles(type: FileType.image);

    if (result != null && result.files.single.path != null) {
      setState(() {
        vehicleImage = File(result.files.single.path!);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(color: Colors.black),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            GestureDetector(
              onTap: _pickVehicleImage,
              child: CircleAvatar(
                radius: 50,
                backgroundImage:
                    vehicleImage != null
                        ? FileImage(vehicleImage!)
                        : const AssetImage('assets/images/car.jpg')
                            as ImageProvider,
                child:
                    vehicleImage == null
                        ? const Icon(
                          Icons.camera_alt,
                          size: 30,
                          color: Colors.white70,
                        )
                        : null,
              ),
            ),
            const SizedBox(height: 10),
            _buildDropdownField(
              'Select vehicle type',
              ['Bike', 'Car', 'Auto'],
              (val) => setState(() => selectedVehicleType = val),
            ),
            _buildTextField('Vehicle Model'),
            _buildTextField('Vehicle Number'),
            _buildTextField('License Plate Number'),
            _buildDropdownField('Fuel Type', [
              'Petrol',
              'Diesel',
              'Electric',
            ], (val) => setState(() => selectedFuelType = val)),
            _buildDropdownField(
              'Transmission Type',
              ['Manual', 'Automatic'],
              (val) => setState(() => selectedTransmissionType = val),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                padding: const EdgeInsets.symmetric(
                  vertical: 14,
                  horizontal: 100,
                ),
              ),
              onPressed: () {
                // You can handle submission here
              },
              child: const Text('Done', style: TextStyle(color: Colors.black)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        decoration: InputDecoration(
          hintText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
          filled: true,
          fillColor: Colors.grey.shade100,
        ),
      ),
    );
  }

  Widget _buildDropdownField(
    String label,
    List<String> options,
    Function(String?) onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: DropdownButtonFormField<String>(
        decoration: InputDecoration(
          hintText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
          filled: true,
          fillColor: Colors.grey.shade100,
        ),
        items:
            options
                .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                .toList(),
        onChanged: onChanged,
      ),
    );
  }
}
