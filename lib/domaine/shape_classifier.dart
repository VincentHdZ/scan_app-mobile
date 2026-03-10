abstract class ShapeClassifier {
  Future<void> loadModel();
  Future<Map<String, double>> classify(List<int> imageBytes);
}
