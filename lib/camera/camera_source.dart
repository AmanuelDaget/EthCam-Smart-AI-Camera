import 'package:camera/camera.dart';

class CameraSource {
  CameraController? controller;

  Future<void> initialize({required bool useFrontCamera}) async {
    final cameras = await availableCameras();
    final selected = cameras.firstWhere(
      (c) => c.lensDirection ==
          (useFrontCamera ? CameraLensDirection.front : CameraLensDirection.back),
      orElse: () => cameras.first,
    );
    controller = CameraController(
      selected,
      ResolutionPreset.medium,
      enableAudio: false,
      imageFormatGroup: ImageFormatGroup.yuv420,
    );
    await controller!.initialize();
  }

  void startStream(void Function(CameraImage) onFrame) {
    controller!.startImageStream((image) => onFrame(image));
  }

  Future<void> dispose() async {
    await controller?.dispose();
  }
}