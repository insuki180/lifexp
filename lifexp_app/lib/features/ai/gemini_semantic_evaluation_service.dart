import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../core/errors/app_failure.dart';
import '../../domain/scoring/semantic_dimensions.dart';
import '../evaluation/evaluation_contracts.dart';

class GeminiSemanticEvaluationParser {
  static SemanticEvaluation parse(String body) {
    final decoded = jsonDecode(body) as Map<String, dynamic>;
    return SemanticEvaluation(
      dimensions: SemanticDimensions.fromUntrusted(
        mentalEffort: decoded['mentalEffort'] as num,
        physicalEffort: decoded['physicalEffort'] as num,
        discipline: decoded['discipline'] as num,
        careerValue: decoded['careerValue'] as num,
        healthValue: decoded['healthValue'] as num,
        creativity: decoded['creativity'] as num,
        socialValue: decoded['socialValue'] as num,
        recoveryValue: decoded['recoveryValue'] as num,
        harmfulness: decoded['harmfulness'] as num,
        meaning: decoded['meaning'] as num,
        confidence: decoded['confidence'] as num,
      ),
      semanticCluster: decoded['semanticCluster'] as String,
      explanation: decoded['explanation'] as String,
    );
  }
}

class GeminiSemanticEvaluationService implements SemanticEvaluationService {
  GeminiSemanticEvaluationService({
    required this.apiKey,
    http.Client? client,
    this.model = 'gemini-2.5-flash',
  }) : _client = client ?? http.Client();

  final String apiKey;
  final String model;
  final http.Client _client;

  @override
  Future<SemanticEvaluation> evaluate(String text) async {
    if (apiKey.isEmpty) {
      throw const AppFailure('Gemini API key is missing.');
    }

    final uri = Uri.parse(
      'https://generativelanguage.googleapis.com/v1beta/models/$model:generateContent',
    );
    final response = await _client.post(
      uri,
      headers: {
        'Content-Type': 'application/json',
        'x-goog-api-key': apiKey,
      },
      body: jsonEncode({
        'contents': [
          {
            'parts': [
              {'text': _promptFor(text)},
            ],
          },
        ],
        'generationConfig': {
          'responseMimeType': 'application/json',
          'temperature': 0.2,
        },
      }),
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw AppFailure(
        'Gemini semantic evaluation failed with HTTP ${response.statusCode}.',
        cause: response.body,
      );
    }

    try {
      final decoded = jsonDecode(response.body) as Map<String, dynamic>;
      final candidates = decoded['candidates'] as List<dynamic>;
      final content = candidates.first as Map<String, dynamic>;
      final parts =
          (content['content'] as Map<String, dynamic>)['parts'] as List<dynamic>;
      final generated = (parts.first as Map<String, dynamic>)['text'] as String;
      return GeminiSemanticEvaluationParser.parse(generated);
    } on Object catch (error) {
      throw AppFailure('Gemini response was not valid semantic JSON.', cause: error);
    }
  }

  String _promptFor(String text) {
    return '''
Evaluate this completed real-life activity for LifeXP: "$text"

Return strict JSON only with:
mentalEffort, physicalEffort, discipline, careerValue, healthValue,
creativity, socialValue, recoveryValue, harmfulness, meaning,
confidence, semanticCluster, explanation.

All dimension values must be numbers from 0 to 10. Confidence must be 0 to 1.
Do not assign XP.
''';
  }
}
