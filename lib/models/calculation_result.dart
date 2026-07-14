import 'payment_breakdown.dart';
class CalculationResult {
  const CalculationResult({
    required this.totalInterest,
    required this.remainingPrincipal,
    required this.remainingInterest,
    required this.totalAmount,
    required this.totalDays,
    this.payments = const [],
  });
  final List<PaymentBreakdown> payments;
  final double totalInterest;
  final double remainingPrincipal;
  final double remainingInterest;
  final double totalAmount;
  final int totalDays;
}