import 'package:flutter/material.dart';

class ImagePlaceholderScreen extends StatelessWidget {
  const ImagePlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Image Placeholder'),
      ),
      body: const Center(
        child: Text('Image Placeholder Screen'),
      ),
    );
  }
}
