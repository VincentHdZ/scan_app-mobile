import 'package:camera/camera.dart';

class CameraService {
  CameraController? controller;

  Future<void> init(CameraDescription camera) async {
    controller = CameraController(
      camera,
      ResolutionPreset.medium,
      enableAudio: false,
    );

    await controller!.initialize();
  }

  Future<XFile> takePicture() async {
    return await controller!.takePicture();
  }

  void dispose() {
    controller?.dispose();
  }
}
