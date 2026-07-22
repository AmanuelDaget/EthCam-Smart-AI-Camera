import 'package:safe_device/safe_device.dart';
import 'package:flutter_jailbreak_detection/flutter_jailbreak_detection.dart';

class DeviceIntegrityResult {
  final bool isCompromised;
  DeviceIntegrityResult({required this.isCompromised});
}

class DeviceIntegrityService {
  static Future<DeviceIntegrityResult> check() async {
    final isJailbroken = await FlutterJailbreakDetection.jailbroken;
    final isRealDevice = await SafeDevice.isRealDevice;
    return DeviceIntegrityResult(isCompromised: isJailbroken || !isRealDevice);
  }
}