class CalculationResult {
  const CalculationResult({
    required this.totalInterest,
    required this.remainingPrincipal,
    required this.remainingInterest,
    required this.totalAmount,
    required this.totalDays,
  });

  final double totalInterest;
  final double remainingPrincipal;
  final double remainingInterest;
  final double totalAmount;
  final int totalDays;
}