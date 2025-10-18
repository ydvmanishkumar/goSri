import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

class UploadInsuranceScreen extends StatefulWidget {
  const UploadInsuranceScreen({super.key});

  @override
  State<UploadInsuranceScreen> createState() => _UploadInsuranceScreenState();
}

class _UploadInsuranceScreenState extends State<UploadInsuranceScreen> {
  PlatformFile? file;

  Future<void> pickFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['jpg', 'png', 'jpeg', 'pdf'],
    );

    if (result != null && result.files.isNotEmpty) {
      setState(() {
        file = result.files.first;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(),
        title: const Text(
          'Upload Insurance Copy',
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
            GestureDetector(
              onTap: pickFile,
              child: Container(
                height: 100,
                width: double.infinity,
                color: Colors.grey[200],
                child: Center(
                  child: Text(
                    file != null ? file!.name : 'Tap to select document',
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
