class EvaluationResultEntity {
  final bool approved;
  final List<String> reasons;

  const EvaluationResultEntity({
    required this.approved,
    required this.reasons,
  });
}