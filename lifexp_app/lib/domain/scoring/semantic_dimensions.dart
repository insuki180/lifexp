class SemanticDimensions {
  const SemanticDimensions({
    required this.mentalEffort,
    required this.physicalEffort,
    required this.discipline,
    required this.careerValue,
    required this.healthValue,
    required this.creativity,
    required this.socialValue,
    required this.recoveryValue,
    required this.harmfulness,
    required this.meaning,
    required this.confidence,
  });

  factory SemanticDimensions.fromUntrusted({
    required num mentalEffort,
    required num physicalEffort,
    required num discipline,
    required num careerValue,
    required num healthValue,
    required num creativity,
    required num socialValue,
    required num recoveryValue,
    required num harmfulness,
    required num meaning,
    required num confidence,
  }) {
    return SemanticDimensions(
      mentalEffort: _clamp10(mentalEffort),
      physicalEffort: _clamp10(physicalEffort),
      discipline: _clamp10(discipline),
      careerValue: _clamp10(careerValue),
      healthValue: _clamp10(healthValue),
      creativity: _clamp10(creativity),
      socialValue: _clamp10(socialValue),
      recoveryValue: _clamp10(recoveryValue),
      harmfulness: _clamp10(harmfulness),
      meaning: _clamp10(meaning),
      confidence: _clamp01(confidence),
    );
  }

  final double mentalEffort;
  final double physicalEffort;
  final double discipline;
  final double careerValue;
  final double healthValue;
  final double creativity;
  final double socialValue;
  final double recoveryValue;
  final double harmfulness;
  final double meaning;
  final double confidence;

  static double _clamp10(num value) => value.toDouble().clamp(0, 10);
  static double _clamp01(num value) => value.toDouble().clamp(0, 1);
}
