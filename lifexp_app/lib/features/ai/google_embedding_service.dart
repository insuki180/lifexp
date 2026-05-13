import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../core/errors/app_failure.dart';
import '../evaluation/evaluation_contracts.dart';

class GoogleEmbeddingService implements EmbeddingService {
  GoogleEmbeddingService({
    required this.apiKey,
    http.Client? client,
    this.model = 'gemini-embedding-001',
  }) : _client = client ?? http.Client();

  final String apiKey;
  final String model;
  final http.Client _client;

  @override
  Future<EmbeddingVector> embed(String text) async {
    if (apiKey.isEmpty) {
      throw const AppFailure('Gemini embedding API key is missing.');
    }

    final uri = Uri.parse(
      'https://generativelanguage.googleapis.com/v1beta/models/$model:embedContent',
    );
    final response = await _client.post(
      uri,
      headers: {
        'Content-Type': 'application/json',
        'x-goog-api-key': apiKey,
      },
      body: jsonEncode({
        'model': 'models/$model',
        'content': {
          'parts': [
            {'text': text},
          ],
        },
      }),
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw AppFailure(
        'Gemini embedding failed with HTTP ${response.statusCode}.',
        cause: response.body,
      );
    }

    final vector = _parseVector(response.body);
    final hash = '${text.hashCode}-${vector.length}';
    return EmbeddingVector(values: vector, hash: hash);
  }

  List<double> _parseVector(String body) {
    try {
      final decoded = jsonDecode(body) as Map<String, dynamic>;
      final embedding = decoded['embedding'] as Map<String, dynamic>;
      final values = embedding['values'] as List<dynamic>;
      return values.map((value) => (value as num).toDouble()).toList();
    } on Object catch (error) {
      throw AppFailure('Gemini embedding response was malformed.', cause: error);
    }
  }
}
