import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';

class FaceDetectorService {
  final FaceDetector _detector = FaceDetector(
    options: FaceDetectorOptions(
      enableClassification: true,
      performanceMode: FaceDetectorMode.fast,
    ),
  );

  Future<List<Face>> detect(InputImage inputImage) async {
    return _detector.processImage(inputImage);
  }

  void close() => _detector.close();
}