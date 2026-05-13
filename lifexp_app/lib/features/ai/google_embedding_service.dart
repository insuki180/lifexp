import '../evaluation/evaluation_contracts.dart';

class GoogleEmbeddingService implements EmbeddingService {
  const GoogleEmbeddingService({required this.embedText});

  final Future<List<double>> Function(String text) embedText;

  @override
  Future<EmbeddingVector> embed(String text) async {
    final vector = await embedText(text);
    final hash = '${text.hashCode}-${vector.length}';
    return EmbeddingVector(values: vector, hash: hash);
  }
}
