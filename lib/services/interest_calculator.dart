import 'dart:math';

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

  static CalculationResult calculateMonthlySimpleInterest({
    required double principal,
    required double monthlyRatePerHundred,
    required int totalDays,
  }) {
    final double totalMonths = totalDays / 30.436875;
    final double monthlyRate = monthlyRatePerHundred / 100;

    final double interest =
        principal * monthlyRate * totalMonths;

    return CalculationResult(
      totalInterest: interest,
      remainingPrincipal: principal,
      remainingInterest: interest,
      totalAmount: principal + interest,
      totalDays: totalDays,
    );
  }
  static CalculationResult calculateInterestFirstPayments({
    required double principal,
    required double annualRate,
    required DateTime startDate,
    required DateTime endDate,
    required List<PartPayment> payments,
  }) {
    final List<PartPayment> sortedPayments =
    List<PartPayment>.from(payments)
      ..sort((a, b) => a.date!.compareTo(b.date!));

    double remainingPrincipal = principal;
    double unpaidInterest = 0;
    double totalInterest = 0;

    DateTime currentDate = startDate;

    for (final PartPayment payment in sortedPayments) {
      final int days =
          payment.date!.difference(currentDate).inDays;

      if (days > 0 && remainingPrincipal > 0) {
        final double periodInterest =
            remainingPrincipal * annualRate * days / 36500;

        unpaidInterest += periodInterest;
        totalInterest += periodInterest;
      }

      double availablePayment = payment.amount;

      final double interestPaid =
      min(availablePayment, unpaidInterest).toDouble();

      unpaidInterest -= interestPaid;
      availablePayment -= interestPaid;

      final double principalPaid =
      min(availablePayment, remainingPrincipal).toDouble();

      remainingPrincipal -= principalPaid;
      currentDate = payment.date!;
    }

    final int finalDays =
        endDate.difference(currentDate).inDays;

    if (finalDays > 0 && remainingPrincipal > 0) {
      final double finalInterest =
          remainingPrincipal * annualRate * finalDays / 36500;

      unpaidInterest += finalInterest;
      totalInterest += finalInterest;
    }

    return CalculationResult(
      totalInterest: totalInterest,
      remainingPrincipal: remainingPrincipal,
      remainingInterest: unpaidInterest,
      totalAmount: remainingPrincipal + unpaidInterest,
      totalDays: endDate.difference(startDate).inDays,
    );
  }
}