import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

class UploadDrivingLicenseScreen extends StatefulWidget {
  const UploadDrivingLicenseScreen({super.key});

  @override
  State<UploadDrivingLicenseScreen> createState() =>
      _UploadDrivingLicenseScreenState();
}

class _UploadDrivingLicenseScreenState
    extends State<UploadDrivingLicenseScreen> {
  PlatformFile? frontFile;
  PlatformFile? backFile;

  Future<void> pickFile(bool isFront) async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['jpg', 'png', 'jpeg', 'pdf'],
    );

    if (result != null && result.files.isNotEmpty) {
      setState(() {
        if (isFront) {
          frontFile = result.files.first;
        } else {
          backFile = result.files.first;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(),
        title: const Text(
          'Upload Driving License',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Please upload the required documents for verification.",
              style: TextStyle(fontSize: 14, color: Colors.black54),
            ),
            const SizedBox(height: 20),
            const Text("Front", style: TextStyle(fontWeight: FontWeight.bold)),
            GestureDetector(
              onTap: () => pickFile(true),
              child: Container(
                height: 100,
                width: double.infinity,
                color: Colors.grey[200],
                child: Center(
                  child: Text(
                    frontFile != null
                        ? frontFile!.name
                        : 'Tap to select front image',
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text("Back", style: TextStyle(fontWeight: FontWeight.bold)),
            GestureDetector(
              onTap: () => pickFile(false),
              child: Container(
                height: 100,
                width: double.infinity,
                color: Colors.grey[200],
                child: Center(
                  child: Text(
                    backFile != null
                        ? backFile!.name
                        : 'Tap to select back image',
                  ),
                ),
              ),
            ),
            const Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                minimumSize: const Size.fromHeight(50),
              ),
              onPressed: () {
                // TODO: Submit logic
              },
              child: const Text("Submit"),
            ),
          ],
        ),
      ),
    );
  }
}
