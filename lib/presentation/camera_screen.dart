import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import '../core/permissions.dart';
import '../core/device_integrity.dart';
import '../camera/camera_source.dart';

class CameraScreen extends StatefulWidget {
  const CameraScreen({super.key});
  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  String statusText = "Starting...";
  bool _ready = false;
  final CameraSource _cameraSource = CameraSource();

  @override
  void initState() {
    super.initState();
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    final granted = await PermissionService.requestCameraPermission();
    if (!granted) {
      setState(() => statusText = "Camera permission required");
      return;
    }
    await DeviceIntegrityService.check(); // logged/used later; MVP just checks it runs
    await _cameraSource.initialize(useFrontCamera: true);
    setState(() {
      _ready = true;
      statusText = "Looking for faces...";
    });
  }

  @override
  void dispose() {
    _cameraSource.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_ready) {
      return Scaffold(body: Center(child: Text(statusText)));
    }
    return Scaffold(
      body: Stack(
        children: [
          CameraPreview(_cameraSource.controller!),
          Positioned(
            bottom: 32, left: 0, right: 0,
            child: Text(statusText,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white, fontSize: 16)),
          ),
        ],
      ),
    );
  }
}