double computePrediction({
  required String depressionSeverity,
  required Set<String> previousTreatments,
  required String sleepPattern,
}) {
  const base = 0.55;

  final sevBoost = switch (depressionSeverity) {
    'Mild' => 0.15,
    'Moderate' => 0.10,
    'Severe' => 0.05,
    'Very Severe' => 0.02,
    _ => 0.0,
  };

  final treatPenalty = previousTreatments.length * 0.02;
  final sleepPenalty = (sleepPattern == 'Severe insomnia') ? 0.05 : 0.0;

  final value = (base + sevBoost - treatPenalty - sleepPenalty).clamp(0.1, 0.95);
  return value;
}
