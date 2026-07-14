import '../models/calculation_result.dart';
import '../models/part_payment.dart';

class InterestCalculator {

  static CalculationResult calculateSimpleInterest({
    required double principal,
    required double annualRate,
    required int totalDays,
  }) {
    final double interest =
        principal * annualRate * totalDays / 36500;

    return CalculationResult(
      totalInterest: interest,
      remainingPrincipal: principal,
      remainingInterest: interest,
      totalAmount: principal + interest,
      totalDays: totalDays,
    );
  }

}