class PaymentBreakdown {
  const PaymentBreakdown({
    required this.paymentDate,
    required this.paymentAmount,
    required this.interestPaid,
    required this.principalPaid,
    required this.remainingPrincipal,
    required this.remainingInterest,
  });

  final DateTime paymentDate;

  final double paymentAmount;

  final double interestPaid;

  final double principalPaid;

  final double remainingPrincipal;

  final double remainingInterest;
}