import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:typed_data'; // Used for web image data

import '../../../widgets/primary_button.dart';
// OLD import '../../home/screens/home_screen.dart';
import '../../home/screens/main_scaffold.dart'; // <-- CORRECTED: The final destination is the main scaffold

class ProfileCreationScreen extends StatefulWidget {
  const ProfileCreationScreen({super.key});

  @override
  State<ProfileCreationScreen> createState() => _ProfileCreationScreenState();
}

class _ProfileCreationScreenState extends State<ProfileCreationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _villageController = TextEditingController();

  // We store the image data as bytes (Uint8List), which works on all platforms.
  Uint8List? _profileImageData;
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _villageController.dispose();
    super.dispose();
  }

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source, imageQuality: 50);

    if (pickedFile != null) {
      // Read the image file as bytes and store it in the state.
      final bytes = await pickedFile.readAsBytes();
      setState(() {
        _profileImageData = bytes;
      });
    }
  }

  void _showImagePickerOptions() {
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Wrap(
          children: <Widget>[
            ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Photo Library'),
                onTap: () {
                  _pickImage(ImageSource.gallery);
                  Navigator.of(context).pop();
                }),
            ListTile(
              leading: const Icon(Icons.photo_camera),
              title: const Text('Camera'),
              onTap: () {
                _pickImage(ImageSource.camera);
                Navigator.of(context).pop();
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _completeSetup() async {
    if (_profileImageData == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a profile photo')),
      );
      return;
    }

    if (_formKey.currentState!.validate()) {
      setState(() { _isLoading = true; });

      // --- TODO: FIREBASE LOGIC (This logic now works on all platforms) ---
      // 1. Upload the _profileImageData (the Uint8List) to Firebase Storage.
      // 2. Get the download URL.
      // 3. Save the user's name, village, and URL to Firestore.
      print('Name: ${_nameController.text}');
      print('Village: ${_villageController.text}');
      print('Image Bytes Length: ${_profileImageData!.length}');

      await Future.delayed(const Duration(seconds: 2));

      // --- THIS IS THE CORRECTED NAVIGATION ---
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const MainScaffold()), // Navigate to the main scaffold
            (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Your Profile'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 20),
              Text(
                'Finally, let\'s set up your profile.',
                style: Theme.of(context).textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              GestureDetector(
                onTap: _showImagePickerOptions,
                child: Center(
                  child: CircleAvatar(
                    radius: 60,
                    backgroundColor: Theme.of(context).colorScheme.surfaceVariant,
                    // Use MemoryImage to display the image from bytes.
                    backgroundImage: _profileImageData != null ? MemoryImage(_profileImageData!) : null,
                    child: _profileImageData == null
                        ? Icon(
                      Icons.add_a_photo,
                      size: 50,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    )
                        : null,
                  ),
                ),
              ),
              const SizedBox(height: 40),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Your Name'),
                validator: (value) => value == null || value.isEmpty ? 'Please enter your name' : null,
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _villageController,
                decoration: const InputDecoration(labelText: 'Your Village / Town'),
                validator: (value) => value == null || value.isEmpty ? 'Please enter your village' : null,
              ),
              const SizedBox(height: 40),
              PrimaryButton(
                onPressed: _isLoading ? () {} : _completeSetup,
                text: _isLoading ? 'Saving...' : 'Complete Setup',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

