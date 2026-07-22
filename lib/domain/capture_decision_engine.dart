import '../ai/face_signals.dart';
import '../ai/classical_cv.dart';

class CaptureDecision {
  final bool shouldCapture;
  final double score;
  final List<String> failReasons;
  CaptureDecision(this.shouldCapture, this.score, this.failReasons);
}

class CaptureDecisionEngine {
  final double Function(List<FaceSignals> faces, SceneSignals scene) aggregatorFn;
  final int consecutiveFramesRequired;
  int _goodStreak = 0;

  CaptureDecisionEngine({required this.aggregatorFn, this.consecutiveFramesRequired = 3});

  CaptureDecision evaluate(List<FaceSignals> faces, SceneSignals scene) {
    final reasons = <String>[];
    if (faces.isEmpty) reasons.add('no_face');
    for (final f in faces) {
      if (!f.eyesOpen) reasons.add('eyes_closed:${f.id}');
      if (f.occluded) reasons.add('occluded:${f.id}');
      if (f.yaw.abs() > 25 || f.pitch.abs() > 20) reasons.add('bad_pose:${f.id}');
      if (f.bboxAreaRatio < 0.01) reasons.add('face_too_small:${f.id}');
    }
    if (scene.brightness < 0.2 || scene.brightness > 0.9) reasons.add('bad_brightness');
    if (scene.motionBlurScore > 0.4) reasons.add('motion_blur');

    final hardPass = reasons.isEmpty;
    final score = aggregatorFn(faces, scene);
    _goodStreak = hardPass ? _goodStreak + 1 : 0;

    return CaptureDecision(hardPass && _goodStreak >= consecutiveFramesRequired, score, reasons);
  }

  void reset() => _goodStreak = 0;
}