import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: ThemeSwitcherScreen());
  }
}

class ThemeSwitcherScreen extends StatefulWidget {
  const ThemeSwitcherScreen({super.key});

  @override
  State<ThemeSwitcherScreen> createState() => _ThemeSwitcherScreenState();
}

class _ThemeSwitcherScreenState extends State<ThemeSwitcherScreen> {
  bool _isDarkTheme = false;
  File? _pickedImage;

  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImageFromGallery() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _pickedImage = File(image.path);
      });
    }
  }

  Future<void> _pickImageFromCamera() async {
    final XFile? photo = await _picker.pickImage(source: ImageSource.camera);
    if (photo != null) {
      setState(() {
        _pickedImage = File(photo.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Colors for light and dark theme
    final Color bgColor = _isDarkTheme ? Colors.grey[900]! : Colors.white;
    final Color textColor = _isDarkTheme ? Colors.white : Colors.black;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: bgColor,
        title: Text('Theme & Image Picker', style: TextStyle(color: textColor)),
        actions: [
          Switch(
            value: _isDarkTheme,
            onChanged: (val) {
              setState(() {
                _isDarkTheme = val;
              });
            },
          ),
        ],
      ),
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        color: bgColor,
        width: double.infinity,
        height: double.infinity,
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              'Switch Theme using the toggle above',
              style: TextStyle(color: textColor, fontSize: 18),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _pickImageFromGallery,
              icon: const Icon(Icons.photo),
              label: const Text('Pick Image from Gallery'),
            ),
            ElevatedButton.icon(
              onPressed: _pickImageFromCamera,
              icon: const Icon(Icons.camera_alt),
              label: const Text('Pick Image from Camera'),
            ),
            const SizedBox(height: 20),
            _pickedImage == null
                ? Text('No image selected.', style: TextStyle(color: textColor))
                : Image.file(
                    _pickedImage!,
                    width: 200,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
          ],
        ),
      ),
    );
  }
}
