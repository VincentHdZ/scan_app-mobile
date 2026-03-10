import 'dart:io';
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import '../services/camera_service.dart';
import '../services/tflite_classifier.dart';

class HomePage extends StatefulWidget {
  final List<CameraDescription> cameras;

  const HomePage({super.key, required this.cameras});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final CameraService cameraService = CameraService();
  final TFLiteShapeClassifier classifier = TFLiteShapeClassifier();

  XFile? capturedImage;

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    await cameraService.init(widget.cameras.first);
    await classifier.loadModel();
    setState(() {});
  }

  Future<void> detect() async {
    final photo = await cameraService.takePicture();
    capturedImage = photo;

    final bytes = await photo.readAsBytes();

    final result = await classifier.classify(bytes);

    final best = result.entries.reduce((a, b) => a.value > b.value ? a : b);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Résultat"),
        content: Text("${best.key} (${best.value.toStringAsFixed(2)})"),
        actions: [
          TextButton(
            child: Text("OK"),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );

    setState(() {});
  }

  @override
  void dispose() {
    cameraService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (cameraService.controller == null ||
        !cameraService.controller!.value.isInitialized) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Détection de formes")),
      body: Column(
        children: [
          AspectRatio(
            aspectRatio: cameraService.controller!.value.aspectRatio,
            child: CameraPreview(cameraService.controller!),
          ),

          if (capturedImage != null)
            Image.memory(
              File(capturedImage!.path).readAsBytesSync(),
              height: 200,
            ),

          const SizedBox(height: 10),

          ElevatedButton(
            onPressed: detect,
            child: const Text("Prendre une photo"),
          ),
        ],
      ),
    );
  }
}
