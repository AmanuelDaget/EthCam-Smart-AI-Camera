import 'package:camera/camera.dart';
import 'dart:math';

class SceneSignals {
  final double brightness, contrast, motionBlurScore, stability;
  SceneSignals({required this.brightness, required this.contrast,
                required this.motionBlurScore, required this.stability});
}

class ClassicalCV {
  static double brightness(CameraImage image) {
    final yPlane = image.planes[0].bytes;
    int sum = 0, count = 0;
    for (int i = 0; i < yPlane.length; i += 8) { sum += yPlane[i]; count++; }
    return (sum / count) / 255.0;
  }

  static double contrast(CameraImage image) {
    final yPlane = image.planes[0].bytes;
    final samples = <int>[];
    for (int i = 0; i < yPlane.length; i += 8) samples.add(yPlane[i]);
    final mean = samples.reduce((a, b) => a + b) / samples.length;
    final variance = samples.map((v) => (v - mean) * (v - mean)).reduce((a, b) => a + b) / samples.length;
    return (sqrt(variance) / 128.0).clamp(0.0, 1.0);
  }

  static double motionDelta(CameraImage prev, CameraImage curr) {
    final p = prev.planes[0].bytes, c = curr.planes[0].bytes;
    if (p.length != c.length) return 0.0;
    int diffSum = 0, count = 0;
    for (int i = 0; i < c.length; i += 12) { diffSum += (p[i] - c[i]).abs(); count++; }
    return ((diffSum / count) / 255.0).clamp(0.0, 1.0);
  }
}