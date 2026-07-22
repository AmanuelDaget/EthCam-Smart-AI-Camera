import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';

class FaceSignals {
  final int id;
  final bool eyesOpen;
  final double smileScore;
  final double yaw, pitch, roll;
  final bool occluded;
  final double bboxAreaRatio;

  FaceSignals({
    required this.id, required this.eyesOpen, required this.smileScore,
    required this.yaw, required this.pitch, required this.roll,
    required this.occluded, required this.bboxAreaRatio,
  });

  factory FaceSignals.fromMlKitFace(Face face, int frameWidth, int frameHeight) {
    final leftEye = face.leftEyeOpenProbability ?? 0.5;
    final rightEye = face.rightEyeOpenProbability ?? 0.5;
    final faceArea = face.boundingBox.width * face.boundingBox.height;
    final frameArea = (frameWidth * frameHeight).toDouble();
    return FaceSignals(
      id: face.trackingId ?? -1,
      eyesOpen: leftEye > 0.5 && rightEye > 0.5,
      smileScore: face.smilingProbability ?? 0.0,
      yaw: face.headEulerAngleY ?? 0.0,
      pitch: face.headEulerAngleX ?? 0.0,
      roll: face.headEulerAngleZ ?? 0.0,
      occluded: face.leftEyeOpenProbability == null,
      bboxAreaRatio: faceArea / frameArea,
    );
  }
}