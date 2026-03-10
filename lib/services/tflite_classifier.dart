import 'dart:typed_data';
import 'dart:math';
import 'package:scan_app/domaine/shape_classifier.dart';
import 'package:tflite_flutter/tflite_flutter.dart';
import 'package:image/image.dart' as img;

class TFLiteShapeClassifier implements ShapeClassifier {
  Interpreter? _interpreter;

  final List<String> labels = ['circle', 'cross', 'square', 'triangle'];

  @override
  Future<void> loadModel() async {
    _interpreter = await Interpreter.fromAsset(
      'assets/shape_classifier.tflite',
      options: InterpreterOptions()..threads = 4,
    );
  }

  @override
  Future<Map<String, double>> classify(List<int> imageBytes) async {
    final image = img.decodeImage(imageBytes)!;

    final shape = _interpreter!.getInputTensor(0).shape;
    final height = shape[1];
    final width = shape[2];

    final resized = img.copyResize(image, width: width, height: height);

    final input = _imageToInput(resized, width, height);

    final output = List.generate(1, (_) => List.filled(labels.length, 0.0));

    _interpreter!.run(input.reshape([1, height, width, 3]), output);

    final probs = _softmax(output[0]);

    final result = <String, double>{};

    for (int i = 0; i < labels.length; i++) {
      result[labels[i]] = probs[i];
    }

    return result;
  }

  Float32List _imageToInput(img.Image image, int width, int height) {
    final input = Float32List(width * height * 3);
    int idx = 0;

    for (int y = 0; y < height; y++) {
      for (int x = 0; x < width; x++) {
        final pixel = image.getPixel(x, y);
        input[idx++] = img.getRed(pixel) / 255.0;
        input[idx++] = img.getGreen(pixel) / 255.0;
        input[idx++] = img.getBlue(pixel) / 255.0;
      }
    }

    return input;
  }

  List<double> _softmax(List<double> logits) {
    final maxLogit = logits.reduce(max);

    final exps = logits.map((l) => exp(l - maxLogit)).toList();

    final sum = exps.reduce((a, b) => a + b);

    return exps.map((e) => e / sum).toList();
  }
}
