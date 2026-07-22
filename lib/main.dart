import 'package:flutter/material.dart';
import 'presentation/camera_screen.dart';

void main() {
  runApp(const SmartCameraApp());
}

class SmartCameraApp extends StatelessWidget {
  const SmartCameraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const CameraScreen(),
    );
  }
}