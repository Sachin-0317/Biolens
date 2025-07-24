import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

void main() => runApp(const BioLensApp());

class BioLensApp extends StatelessWidget {
  const BioLensApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BioLens',
      debugShowCheckedModeBanner: false,
      home: WelcomeScreen(),
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  final ImagePicker _picker = ImagePicker();

  WelcomeScreen({super.key});

  Future<void> _pickImage(BuildContext context, ImageSource source) async {
    final XFile? image = await _picker.pickImage(source: source);
    if (image != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ImagePreviewScreen(imagePath: image.path),
        ),
      );
    }
  }

  void _navigateToAchievements(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AchievementsScreen()),
    );
  }

  void _navigateToMap(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => MapScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/background.png',
              fit: BoxFit.cover,
            ),
          ),
          Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.white,
                    radius: 70,
                    child: ClipOval(
                      child: Image.asset(
                        'assets/logo.png',
                        width: 120,
                        height: 120,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'BioLens',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const Text(
                    'Explore the Wildlife',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black54,
                    ),
                  ),
                  const SizedBox(height: 40),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Column(
                      children: [
                        buildButton(
                          context,
                          'Take Photo',
                          Icons.camera_alt,
                          () => _pickImage(context, ImageSource.camera),
                        ),
                        const SizedBox(height: 16),
                        buildButton(
                          context,
                          'Upload Image',
                          Icons.photo_library,
                          () => _pickImage(context, ImageSource.gallery),
                        ),
                        const SizedBox(height: 16),
                        buildButton(
                          context,
                          'View Map',
                          Icons.map,
                          () => _navigateToMap(context),
                        ),
                        const SizedBox(height: 16),
                        buildButton(
                          context,
                          'Achievements',
                          Icons.emoji_events,
                          () => _navigateToAchievements(context),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildButton(BuildContext context, String text, IconData icon,
      VoidCallback onPressed) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon),
        label: Text(text),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: Colors.green.shade800,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
      ),
    );
  }
}

class ImagePreviewScreen extends StatelessWidget {
  final String imagePath;

  const ImagePreviewScreen({required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Image Preview')),
      body: Center(
        child: Image.file(File(imagePath)),
      ),
    );
  }
}

class AchievementsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Achievements')),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Badges Earned:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            BadgeTile(title: 'First Sighting', unlocked: true),
            BadgeTile(title: '10 Unique Species', unlocked: false),
            BadgeTile(title: 'Eco-Explorer (3 zones)', unlocked: false),
            SizedBox(height: 20),
            Text(
              'Current Streak:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              '3 Days in a Row 🌿',
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}

class BadgeTile extends StatelessWidget {
  final String title;
  final bool unlocked;

  const BadgeTile({super.key, required this.title, required this.unlocked});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(
        unlocked ? Icons.emoji_events : Icons.lock,
        color: unlocked ? Colors.orange : Colors.grey,
      ),
      title: Text(title),
      subtitle: Text(unlocked ? 'Unlocked' : 'Locked'),
    );
  }
}

class MapScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Biodiversity Map')),
      body: const Center(
        child: Text(
          'Map feature coming soon...',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
