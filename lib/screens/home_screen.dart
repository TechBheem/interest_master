import '../models/currency_option.dart';
import '../services/currency_service.dart';

import 'dart:math';
import '../main.dart';
import '../l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import '../models/part_payment.dart';
import 'package:share_plus/share_plus.dart';
import '../services/interest_calculator.dart';
import '../models/payment_breakdown.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:flutter/services.dart';
import '../services/localized_pdf_page_renderer.dart';

class ValidatedPartPayment {
  const ValidatedPartPayment({required this.date, required this.amount});

  final DateTime date;
  final double amount;
}

class MultiplePaymentResult {
  const MultiplePaymentResult({
    required this.totalInterest,
    required this.finalPayable,
    required this.remainingPrincipal,
  });

  final double totalInterest;
  final double finalPayable;
  final double remainingPrincipal;
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<PartPayment> partPayments = [];
  final TextEditingController principalController = TextEditingController();

  final TextEditingController annualRateController = TextEditingController();

  final TextEditingController monthlyRateController = TextEditingController(
    text: '1.5',
  );

  final TextEditingController paymentAmountController = TextEditingController();

  final TextEditingController interestPaidController = TextEditingController(
    text: '0',
  );
  List<PaymentBreakdown> paymentBreakdowns = [];

  String interestType = 'Simple Interest';

  String rateType = 'Rupees per ₹100 per month';

  CurrencyOption selectedCurrency = CurrencyService.inr;

  String paymentMethod = 'No payment';

  String partPaymentCalculationMethod = 'Interest first - Reduce principal';

  int compoundPeriodYears = 1;

  DateTime? startDate;
  DateTime? endDate;
  DateTime? paymentDate;

  double? originalPrincipal;

  double? firstPeriodInterest;
  double? secondPeriodInterest;

  double? totalInterest;
  double? totalAmount;

  double? paymentAmount;
  double? amountAppliedToInterest;
  double? amountAppliedToPrincipal;

  double? remainingPrincipal;
  double? remainingInterest;

  double? originalFinalAmount;
  double? paymentInterestCredit;
  double? paymentValueOnFinalDate;

  int? totalDays;
  int? firstPeriodDays;
  int? secondPeriodDays;

  final DateTime firstAllowedDate = DateTime(1990, 1, 1);

  DateTime get today {
    final DateTime now = DateTime.now();

    return DateTime(now.year, now.month, now.day);
  }

  bool get isFutureValuePartPayment {
    return paymentMethod == 'Part payment - Continue loan' &&
        partPaymentCalculationMethod == 'Calculate payment value - Subtract';
  }

  Future<void> selectStartDate() async {
    final DateTime? selectedDate = await showDatePicker(
      context: context,
      initialDate: startDate ?? today,
      firstDate: firstAllowedDate,
      lastDate: today,
      helpText: 'Select Loan Start Date',
    );

    if (selectedDate == null) {
      return;
    }

    setState(() {
      startDate = selectedDate;

      if (endDate != null && endDate!.isBefore(selectedDate)) {
        endDate = null;
      }

      if (paymentDate != null && paymentDate!.isBefore(selectedDate)) {
        paymentDate = null;
      }

      clearResult();
    });
  }

  Future<void> selectEndDate() async {
    if (startDate == null) {
      showMessage(AppLocalizations.of(context)!.selectLoanStartDateFirst);

      return;
    }

    DateTime initialDate = endDate ?? today;

    if (initialDate.isBefore(startDate!)) {
      initialDate = startDate!;
    }

    final DateTime? selectedDate = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: startDate!,
      lastDate: DateTime(today.year + 10, today.month, today.day),
      helpText: 'Select Final Calculation Date',
    );

    if (selectedDate == null) {
      return;
    }

    setState(() {
      endDate = selectedDate;

      if (paymentDate != null && paymentDate!.isAfter(selectedDate)) {
        paymentDate = null;
      }

      clearResult();
    });
  }

  Future<void> selectPaymentDate() async {
    if (startDate == null) {
      showMessage(AppLocalizations.of(context)!.selectLoanStartDateFirst);

      return;
    }

    DateTime lastDate = today;

    if (paymentMethod == 'Part payment - Continue loan' && endDate != null) {
      lastDate = endDate!;
    }

    if (lastDate.isBefore(startDate!)) {
      showMessage(
        AppLocalizations.of(context)!.selectValidFinalCalculationDate,
      );

      return;
    }

    DateTime initialDate = paymentDate ?? lastDate;

    if (initialDate.isBefore(startDate!)) {
      initialDate = startDate!;
    }

    if (initialDate.isAfter(lastDate)) {
      initialDate = lastDate;
    }

    final DateTime? selectedDate = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: startDate!,
      lastDate: lastDate,
      helpText: 'Select Payment Date',
    );

    if (selectedDate == null) {
      return;
    }

    setState(() {
      paymentDate = selectedDate;
      clearResult();
    });
  }

  void calculateInterest() {
    FocusScope.of(context).unfocus();

    clearResult();

    final double? principal = double.tryParse(principalController.text.trim());

    if (principal == null || principal <= 0) {
      showMessage(AppLocalizations.of(context)!.enterValidPrincipalAmount);
      return;
    }

    if (startDate == null) {
      showMessage(AppLocalizations.of(context)!.selectLoanStartDate);
      return;
    }

    if (paymentMethod == 'No payment') {
      calculateWithoutPayment(principal);
      return;
    }

    if (paymentMethod == 'Part payment - Continue loan') {
      if (partPayments.isEmpty) {
        showMessage(AppLocalizations.of(context)!.addAtLeastOnePartPayment);
        return;
      }
      debugPrint('Multiple payments count: ${partPayments.length}');
      if (partPayments.isNotEmpty) {
        if (endDate == null) {
          showMessage(AppLocalizations.of(context)!.selectFinalCalculationDate);
          return;
        }

        if (!validatePartPayments(principal)) {
          return;
        }

        final double annualRate = rateType == 'Annual Percentage'
            ? (double.tryParse(annualRateController.text.trim()) ?? 0)
            : (double.tryParse(monthlyRateController.text.trim()) ?? 0) * 12;

        final result =
            partPaymentCalculationMethod == 'Calculate payment value - Subtract'
            ? InterestCalculator.calculatePaymentValueSubtract(
                principal: principal,
                annualRate: annualRate,
                startDate: startDate!,
                endDate: endDate!,
                payments: partPayments,
              )
            : InterestCalculator.calculateInterestFirstPayments(
                principal: principal,
                annualRate: annualRate,
                startDate: startDate!,
                endDate: endDate!,
                payments: partPayments,
              );

        setState(() {
          originalPrincipal = principal;
          totalInterest = result.totalInterest;
          remainingPrincipal = result.remainingPrincipal;
          remainingInterest = result.remainingInterest;

          totalAmount = result.totalAmount;
          totalDays = endDate!.difference(startDate!).inDays;

          paymentBreakdowns = result.payments;
        });

        return;
      }

      calculatePartPayment(principal);
      return;
    }

    calculateFullPrincipalSettlement(principal);
  }

  void calculateWithoutPayment(double principal) {
    if (endDate == null) {
      showMessage(AppLocalizations.of(context)!.selectFinalCalculationDate);
      return;
    }

    final int days = endDate!.difference(startDate!).inDays;

    if (days <= 0) {
      showMessage(AppLocalizations.of(context)!.finalDateAfterStartDate);
      return;
    }

    final result = rateType == 'Annual Percentage'
        ? InterestCalculator.calculateSimpleInterest(
            principal: principal,
            annualRate: double.tryParse(annualRateController.text.trim()) ?? 0,
            totalDays: days,
          )
        : InterestCalculator.calculateMonthlySimpleInterest(
            principal: principal,
            monthlyRatePerHundred:
                double.tryParse(monthlyRateController.text.trim()) ?? 0,
            totalDays: days,
          );

    setState(() {
      originalPrincipal = principal;
      totalDays = result.totalDays;
      totalInterest = result.totalInterest;
      remainingPrincipal = result.remainingPrincipal;
      remainingInterest = result.remainingInterest;
      totalAmount = result.totalAmount;
    });
  }

  void calculatePartPayment(double principal) {
    if (endDate == null) {
      showMessage(AppLocalizations.of(context)!.selectFinalCalculationDate);
      return;
    }

    if (paymentDate == null) {
      showMessage(AppLocalizations.of(context)!.selectPartPaymentDate);

      return;
    }

    final double? paidAmount = double.tryParse(
      paymentAmountController.text.trim(),
    );

    if (paidAmount == null || paidAmount <= 0) {
      showMessage(AppLocalizations.of(context)!.enterValidPartPaymentAmount);

      return;
    }

    if (!paymentDate!.isAfter(startDate!)) {
      showMessage(AppLocalizations.of(context)!.partPaymentAfterLoanStartDate);

      return;
    }

    if (paymentDate!.isAfter(endDate!)) {
      showMessage(AppLocalizations.of(context)!.partPaymentBeforeFinalDate);

      return;
    }

    if (partPaymentCalculationMethod == 'Calculate payment value - Subtract') {
      calculateFutureValuePartPayment(
        principal: principal,
        paidAmount: paidAmount,
      );

      return;
    }

    calculateInterestFirstPartPayment(
      principal: principal,
      paidAmount: paidAmount,
    );
  }

  void calculateInterestFirstPartPayment({
    required double principal,
    required double paidAmount,
  }) {
    final int daysBeforePayment = paymentDate!.difference(startDate!).inDays;

    final int daysAfterPayment = endDate!.difference(paymentDate!).inDays;

    final double interestBeforePayment = calculatePeriodInterest(
      principal,
      daysBeforePayment,
    );

    final double appliedToInterest = min(
      paidAmount,
      interestBeforePayment,
    ).toDouble();

    final double paymentRemaining = paidAmount - appliedToInterest;

    final double appliedToPrincipal = min(
      paymentRemaining,
      principal,
    ).toDouble();

    final double principalBalance = max(
      0,
      principal - appliedToPrincipal,
    ).toDouble();

    final double unpaidPreviousInterest = max(
      0,
      interestBeforePayment - appliedToInterest,
    ).toDouble();

    final double interestAfterPayment =
        principalBalance > 0 && daysAfterPayment > 0
        ? calculatePeriodInterest(principalBalance, daysAfterPayment)
        : 0;

    final double finalInterest = unpaidPreviousInterest + interestAfterPayment;

    final double finalPayable = principalBalance + finalInterest;

    setState(() {
      originalPrincipal = principal;

      paymentAmount = paidAmount;

      firstPeriodDays = daysBeforePayment;
      secondPeriodDays = daysAfterPayment;

      totalDays = daysBeforePayment + daysAfterPayment;

      firstPeriodInterest = interestBeforePayment;

      secondPeriodInterest = interestAfterPayment;

      amountAppliedToInterest = appliedToInterest;

      amountAppliedToPrincipal = appliedToPrincipal;

      remainingPrincipal = principalBalance;

      remainingInterest = finalInterest;

      totalInterest = interestBeforePayment + interestAfterPayment;

      totalAmount = finalPayable;
    });
  }

  void calculateFutureValuePartPayment({
    required double principal,
    required double paidAmount,
  }) {
    final int fullLoanDays = endDate!.difference(startDate!).inDays;

    final int paymentGrowthDays = endDate!.difference(paymentDate!).inDays;

    final int daysBeforePayment = paymentDate!.difference(startDate!).inDays;

    if (fullLoanDays <= 0) {
      showMessage(AppLocalizations.of(context)!.finalDateAfterLoanStartDate);

      return;
    }

    if (paymentGrowthDays < 0) {
      showMessage(AppLocalizations.of(context)!.paymentDateBeforeFinalDate);

      return;
    }

    final double fullLoanInterest = calculatePeriodInterest(
      principal,
      fullLoanDays,
    );

    final double fullLoanFinalAmount = principal + fullLoanInterest;

    final double paymentCreditInterest = paymentGrowthDays > 0
        ? calculatePeriodInterest(paidAmount, paymentGrowthDays)
        : 0;

    final double paymentFinalValue = paidAmount + paymentCreditInterest;

    final double finalPayable = max(
      0,
      fullLoanFinalAmount - paymentFinalValue,
    ).toDouble();

    setState(() {
      originalPrincipal = principal;

      totalDays = fullLoanDays;

      firstPeriodDays = daysBeforePayment;
      secondPeriodDays = paymentGrowthDays;

      firstPeriodInterest = fullLoanInterest;

      secondPeriodInterest = paymentCreditInterest;

      totalInterest = fullLoanInterest;

      paymentAmount = paidAmount;

      originalFinalAmount = fullLoanFinalAmount;

      paymentInterestCredit = paymentCreditInterest;

      paymentValueOnFinalDate = paymentFinalValue;

      remainingPrincipal = null;
      remainingInterest = null;

      amountAppliedToPrincipal = null;
      amountAppliedToInterest = null;

      totalAmount = finalPayable;
    });
  }

  void calculateFullPrincipalSettlement(double principal) {
    if (paymentDate == null) {
      showMessage(AppLocalizations.of(context)!.selectPrincipalPaymentDate);

      return;
    }

    if (!paymentDate!.isAfter(startDate!)) {
      showMessage(
        AppLocalizations.of(context)!.principalPaymentAfterLoanStartDate,
      );

      return;
    }

    final double enteredInterestPaid =
        double.tryParse(interestPaidController.text.trim()) ?? 0;

    if (enteredInterestPaid < 0) {
      showMessage(AppLocalizations.of(context)!.interestPaidCannotBeNegative);

      return;
    }

    final int settlementDays = paymentDate!.difference(startDate!).inDays;

    final double interestUntilSettlement = calculatePeriodInterest(
      principal,
      settlementDays,
    );

    final double interestPaid = min(
      enteredInterestPaid,
      interestUntilSettlement,
    ).toDouble();

    final double interestBalance = max(
      0,
      interestUntilSettlement - interestPaid,
    ).toDouble();

    setState(() {
      originalPrincipal = principal;

      totalDays = settlementDays;
      firstPeriodDays = settlementDays;

      firstPeriodInterest = interestUntilSettlement;

      secondPeriodInterest = 0;

      paymentAmount = principal + interestPaid;

      amountAppliedToPrincipal = principal;

      amountAppliedToInterest = interestPaid;

      remainingPrincipal = 0;
      remainingInterest = interestBalance;

      totalInterest = interestUntilSettlement;

      totalAmount = interestBalance;
    });
  }

  double calculatePeriodInterest(double principal, int days) {
    if (days <= 0 || principal <= 0) {
      return 0;
    }

    final double totalYears = days / 365.2425;

    final double totalMonths = days / 30.436875;

    if (rateType == 'Annual Percentage') {
      final double? annualPercentage = double.tryParse(
        annualRateController.text.trim(),
      );

      if (annualPercentage == null || annualPercentage <= 0) {
        throw const FormatException(
          'Please enter a valid annual interest rate.',
        );
      }

      final double annualRate = annualPercentage / 100;

      if (interestType == 'Simple Interest') {
        return principal * annualRate * totalYears;
      }

      return calculateYearBlockCompoundInterest(
        principal: principal,
        totalYears: totalYears,
        annualRate: annualRate,
        compoundEveryYears: compoundPeriodYears,
      );
    }

    final double? monthlyRatePerHundred = double.tryParse(
      monthlyRateController.text.trim(),
    );

    if (monthlyRatePerHundred == null || monthlyRatePerHundred <= 0) {
      throw const FormatException(
        'Please enter a valid monthly interest rate.',
      );
    }

    final double monthlyRate = monthlyRatePerHundred / 100;

    if (interestType == 'Simple Interest') {
      return principal * monthlyRate * totalMonths;
    }

    return calculateMonthBlockCompoundInterest(
      principal: principal,
      totalMonths: totalMonths,
      monthlyRate: monthlyRate,
      compoundEveryYears: compoundPeriodYears,
    );
  }

  double calculateYearBlockCompoundInterest({
    required double principal,
    required double totalYears,
    required double annualRate,
    required int compoundEveryYears,
  }) {
    double currentPrincipal = principal;
    double remainingYears = totalYears;

    final double blockYears = compoundEveryYears.toDouble();

    while (remainingYears >= blockYears) {
      final double blockInterest = currentPrincipal * annualRate * blockYears;

      currentPrincipal += blockInterest;
      remainingYears -= blockYears;
    }

    if (remainingYears > 0) {
      final double remainingInterest =
          currentPrincipal * annualRate * remainingYears;

      currentPrincipal += remainingInterest;
    }

    return currentPrincipal - principal;
  }

  double calculateMonthBlockCompoundInterest({
    required double principal,
    required double totalMonths,
    required double monthlyRate,
    required int compoundEveryYears,
  }) {
    double currentPrincipal = principal;
    double remainingMonths = totalMonths;

    final double blockMonths = compoundEveryYears * 12.0;

    while (remainingMonths >= blockMonths) {
      final double blockInterest = currentPrincipal * monthlyRate * blockMonths;

      currentPrincipal += blockInterest;
      remainingMonths -= blockMonths;
    }

    if (remainingMonths > 0) {
      final double remainingInterest =
          currentPrincipal * monthlyRate * remainingMonths;

      currentPrincipal += remainingInterest;
    }

    return currentPrincipal - principal;
  }

  void clearCalculator() {
    principalController.clear();
    annualRateController.clear();

    monthlyRateController.text = '1.5';

    paymentAmountController.clear();
    interestPaidController.text = '0';

    setState(() {
      interestType = 'Simple Interest';

      rateType = 'Rupees per ₹100 per month';

      paymentMethod = 'No payment';

      partPaymentCalculationMethod = 'Interest first - Reduce principal';

      compoundPeriodYears = 1;

      startDate = null;
      endDate = null;
      paymentDate = null;

      clearResult();
    });
  }

  void clearResult() {
    originalPrincipal = null;

    firstPeriodInterest = null;
    secondPeriodInterest = null;

    totalInterest = null;
    totalAmount = null;

    paymentAmount = null;

    amountAppliedToInterest = null;
    amountAppliedToPrincipal = null;

    remainingPrincipal = null;
    remainingInterest = null;

    originalFinalAmount = null;
    paymentInterestCredit = null;
    paymentValueOnFinalDate = null;

    totalDays = null;
    firstPeriodDays = null;
    secondPeriodDays = null;
    paymentBreakdowns = [];
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }

  String formatDate(DateTime? date) {
    if (date == null) {
      return AppLocalizations.of(context)!.chooseDate;
    }

    final String day = date.day.toString().padLeft(2, '0');

    final String month = date.month.toString().padLeft(2, '0');

    return '$day-$month-${date.year}';
  }

  String formatDetailedDuration(
    DateTime from,
    DateTime to,
    AppLocalizations l10n,
  ) {
    if (to.isBefore(from)) {
      return l10n.invalidDuration;
    }

    int years = to.year - from.year;
    int months = to.month - from.month;
    int days = to.day - from.day;

    if (days < 0) {
      months--;

      final DateTime previousMonth = DateTime(to.year, to.month, 0);

      days += previousMonth.day;
    }

    if (months < 0) {
      years--;
      months += 12;
    }

    final List<String> parts = [];

    if (years > 0) {
      parts.add('$years ${l10n.years}');
    }

    if (months > 0) {
      parts.add('$months ${l10n.months}');
    }

    if (days > 0 || parts.isEmpty) {
      parts.add('$days ${l10n.days}');
    }

    return parts.join(', ');
  }

  String formatCurrency(double value) {
    return CurrencyService.format(value, selectedCurrency);
  }

  Widget _currencyPrefixIcon() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Center(
        widthFactor: 1,
        child: Text(
          selectedCurrency.symbol,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  String _replaceRupeeSymbol(String text) {
    return text.replaceAll('₹', selectedCurrency.symbol);
  }

  String _localizedCurrencyRateLabel() {
    final l10n = AppLocalizations.of(context)!;
    return _replaceRupeeSymbol(l10n.rupeesPerHundredPerMonth);
  }

  String _localizedMonthlyRateLabel() {
    final l10n = AppLocalizations.of(context)!;
    return _replaceRupeeSymbol(l10n.monthlyInterestPerHundred);
  }

  String _localizedMonthlyRateHelp() {
    final l10n = AppLocalizations.of(context)!;
    return _replaceRupeeSymbol(l10n.monthlyRateHelp);
  }

  String _localizedPerHundredPerMonth() {
    final l10n = AppLocalizations.of(context)!;
    return _replaceRupeeSymbol(l10n.perHundredPerMonth);
  }

  String _localizedCurrencyName(CurrencyOption currency) {
    final l10n = AppLocalizations.of(context)!;

    return switch (currency.code) {
      'INR' => l10n.indianRupee,
      'USD' => l10n.usDollar,
      'EUR' => l10n.euro,
      'GBP' => l10n.britishPound,
      'JPY' => l10n.japaneseYen,
      'AED' => l10n.uaeDirham,
      'CHF' => l10n.swissFranc,
      'CAD' => l10n.canadianDollar,
      'AUD' => l10n.australianDollar,
      'SGD' => l10n.singaporeDollar,
      _ => currency.name,
    };
  }

  Widget _buildCurrencySelector() {
    return DropdownButtonFormField<CurrencyOption>(
      key: ValueKey<String>(selectedCurrency.code),
      initialValue: selectedCurrency,
      decoration: InputDecoration(
        labelText: AppLocalizations.of(context)!.currencyLabel,
        prefixIcon: _currencyPrefixIcon(),
        border: const OutlineInputBorder(),
      ),
      isExpanded: true,
      items: CurrencyService.supportedCurrencies
          .map(
            (CurrencyOption currency) => DropdownMenuItem<CurrencyOption>(
              value: currency,
              child: Text(
                '${currency.flag} ${_localizedCurrencyName(currency)} (${currency.code})',
                overflow: TextOverflow.ellipsis,
              ),
            ),
          )
          .toList(),
      onChanged: (CurrencyOption? currency) {
        if (currency == null || currency == selectedCurrency) {
          return;
        }

        setState(() {
          selectedCurrency = currency;
          clearResult();
        });
      },
    );
  }

  @override
  void dispose() {
    principalController.dispose();
    annualRateController.dispose();
    monthlyRateController.dispose();

    paymentAmountController.dispose();
    interestPaidController.dispose();

    super.dispose();
  }

  void addPartPayment() {
    setState(() {
      partPayments.add(PartPayment());
    });
  }

  List<PartPayment> getSortedPartPayments() {
    final payments = List<PartPayment>.from(partPayments);

    payments.sort((a, b) {
      if (a.date == null && b.date == null) return 0;
      if (a.date == null) return 1;
      if (b.date == null) return -1;
      return a.date!.compareTo(b.date!);
    });

    return payments;
  }

  bool validatePartPayments(double principal) {
    if (startDate == null || endDate == null) {
      return false;
    }
    final Set<String> usedDates = {};
    for (final payment in partPayments) {
      final double? amount = double.tryParse(
        payment.amountController.text.trim(),
      );

      if (payment.date == null) {
        showMessage(
          AppLocalizations.of(context)!.selectDateForEveryPartPayment,
        );
        return false;
      }

      final String dateKey =
          '${payment.date!.year}-'
          '${payment.date!.month}-'
          '${payment.date!.day}';

      if (!usedDates.add(dateKey)) {
        showMessage(AppLocalizations.of(context)!.duplicatePartPaymentDate);
        return false;
      }
      if (amount == null || !amount.isFinite) {
        showMessage(
          AppLocalizations.of(context)!.validAmountForEveryPartPayment,
        );
        return false;
      }

      if (amount <= 0) {
        showMessage(
          AppLocalizations.of(context)!.partPaymentAmountGreaterThanZero,
        );
        return false;
      }

      if (!payment.date!.isAfter(startDate!)) {
        showMessage(
          AppLocalizations.of(context)!.partPaymentAfterLoanStartDate,
        );
        return false;
      }

      if (payment.date!.isAfter(endDate!)) {
        showMessage(
          AppLocalizations.of(context)!.partPaymentBeforeFinalCalculationDate,
        );
        return false;
      }
    }

    return true;
  }

  List<ValidatedPartPayment> getValidatedPartPayments() {
    final List<ValidatedPartPayment> payments = partPayments.map((entry) {
      return ValidatedPartPayment(
        date: entry.date!,
        amount: double.parse(entry.amountController.text.trim()),
      );
    }).toList();

    payments.sort((a, b) => a.date.compareTo(b.date));

    return payments;
  }

  MultiplePaymentResult calculateMultiplePaymentsInterestFirst({
    required double principal,
    required List<ValidatedPartPayment> payments,
  }) {
    double currentPrincipal = principal;
    double unpaidInterest = 0;
    double totalCalculatedInterest = 0;

    DateTime currentDate = startDate!;

    for (final payment in payments) {
      debugPrint(
        'Payment: ${payment.date} - ${formatCurrency(payment.amount)}',
      );
      final int days = payment.date.difference(currentDate).inDays;

      if (days > 0 && currentPrincipal > 0) {
        final double periodInterest = calculatePeriodInterest(
          currentPrincipal,
          days,
        );

        unpaidInterest += periodInterest;
        totalCalculatedInterest += periodInterest;
      }

      double paymentBalance = payment.amount;

      final double paidTowardsInterest = min(
        paymentBalance,
        unpaidInterest,
      ).toDouble();

      unpaidInterest -= paidTowardsInterest;
      paymentBalance -= paidTowardsInterest;

      final double paidTowardsPrincipal = min(
        paymentBalance,
        currentPrincipal,
      ).toDouble();

      currentPrincipal -= paidTowardsPrincipal;
      currentDate = payment.date;
    }

    final int finalDays = endDate!.difference(currentDate).inDays;

    if (finalDays > 0 && currentPrincipal > 0) {
      final double finalInterest = calculatePeriodInterest(
        currentPrincipal,
        finalDays,
      );

      unpaidInterest += finalInterest;
      totalCalculatedInterest += finalInterest;
    }

    final double finalPayable = currentPrincipal + unpaidInterest;

    return MultiplePaymentResult(
      totalInterest: totalCalculatedInterest,
      finalPayable: finalPayable,
      remainingPrincipal: currentPrincipal,
    );
  }

  String localizedInterestRate() {
    final l10n = AppLocalizations.of(context)!;

    if (rateType == 'Annual Percentage') {
      return '${annualRateController.text.trim()} ${l10n.perYear}';
    }

    return '${monthlyRateController.text.trim()} ${_localizedPerHundredPerMonth()}';
  }

  String formatPdfCurrency(double amount) {
    return CurrencyService.format(amount, selectedCurrency);
  }

  String buildShareText() {
    final l10n = AppLocalizations.of(context)!;

    final StringBuffer buffer = StringBuffer()
      ..writeln(l10n.appTitle)
      ..writeln()
      ..writeln(
        '${l10n.originalPrincipal}: '
        '${formatPdfCurrency(originalPrincipal ?? 0)}',
      )
      ..writeln(
        '${l10n.interestType}: '
        '${interestType == 'Simple Interest' ? l10n.simpleInterest : l10n.compoundInterest}',
      )
      ..writeln('${l10n.interestRate}: ${localizedInterestRate()}')
      ..writeln('${l10n.loanStartDate}: ${formatDate(startDate)}');

    if (endDate != null) {
      buffer.writeln('${l10n.finalCalculationDate}: ${formatDate(endDate)}');
    }

    if (partPayments.isNotEmpty) {
      buffer
        ..writeln()
        ..writeln(l10n.paymentHistory);

      final payments = getValidatedPartPayments();

      for (int index = 0; index < payments.length; index++) {
        final payment = payments[index];

        buffer.writeln(
          '${l10n.paymentNumber(index + 1)}: '
          '${formatDate(payment.date)} — '
          '${formatPdfCurrency(payment.amount)}',
        );
      }
    }

    buffer
      ..writeln()
      ..writeln(
        '${l10n.totalInterest}: ${formatPdfCurrency(totalInterest ?? 0)}',
      )
      ..writeln(
        '${l10n.remainingPrincipal}: '
        '${formatPdfCurrency(remainingPrincipal ?? originalPrincipal ?? 0)}',
      )
      ..writeln('${l10n.finalPayable}: ${formatPdfCurrency(totalAmount ?? 0)}')
      ..writeln()
      ..writeln('${l10n.calculatedUsing} ${l10n.appTitle}');

    return buffer.toString();
  }

  Future<void> exportCalculationAsPdf() async {
    final document = pw.Document();
    final String languageCode = Localizations.localeOf(context).languageCode;

    final String fontAsset = switch (languageCode) {
      'te' => 'assets/fonts/NotoSansTelugu-Regular.ttf',
      'hi' => 'assets/fonts/NotoSansDevanagari-Regular.ttf',
      'mr' => 'assets/fonts/NotoSansDevanagari-Regular.ttf',
      'ml' => 'assets/fonts/NotoSansMalayalam-Regular.ttf',
      'or' => 'assets/fonts/NotoSansOriya-Regular.ttf',
      'de' => 'assets/fonts/NotoSans-Regular.ttf',
      'kn' => 'assets/fonts/NotoSansKannada-Regular.ttf',
      'ta' => 'assets/fonts/NotoSansTamil-Regular.ttf',
      'bn' => 'assets/fonts/NotoSansBengali-Regular.ttf',
      'gu' => 'assets/fonts/NotoSansGujarati-Regular.ttf',
      _ => 'assets/fonts/NotoSans-Regular.ttf',
    };

    final ByteData fontData = await rootBundle.load(fontAsset);
    final pw.Font regularFont = pw.Font.ttf(fontData);
    final pw.Font boldFont = regularFont;
    final logoBytes = await rootBundle.load(
      'assets/images/interest_master_logo.png',
    );

    final logoImage = pw.MemoryImage(logoBytes.buffer.asUint8List());
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    final shareText = buildShareText();

    if (<String>{
      'te',
      'hi',
      'kn',
      'ta',
      'bn',
      'gu',
      'mr',
    }.contains(languageCode)) {
      final Uint8List localizedPage = await LocalizedPdfPageRenderer.render(
        languageCode: languageCode,
        title: l10n.appTitle,
        subtitle: l10n.professionalInterestCalculationReport,
        body: shareText,
      );

      final pw.MemoryImage pageImage = pw.MemoryImage(localizedPage);

      document.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          margin: pw.EdgeInsets.zero,
          build: (pw.Context context) {
            return pw.FullPage(
              ignoreMargins: true,
              child: pw.Image(pageImage, fit: pw.BoxFit.contain),
            );
          },
        ),
      );

      await Printing.sharePdf(
        bytes: await document.save(),
        filename: 'interest_master_calculation.pdf',
      );

      return;
    }

    document.addPage(
      pw.MultiPage(
        pageTheme: pw.PageTheme(
          pageFormat: PdfPageFormat.a4,
          margin: const pw.EdgeInsets.all(32),
          theme: pw.ThemeData.withFont(base: regularFont, bold: boldFont),
        ),
        build: (pw.Context pdfContext) {
          return [
            pw.Row(
              children: [
                pw.Image(logoImage, width: 55, height: 55),
                pw.SizedBox(width: 16),
                pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      l10n.appTitle,
                      style: pw.TextStyle(font: boldFont, fontSize: 24),
                    ),
                    pw.Text(
                      'Professional Interest Calculation Report',
                      style: pw.TextStyle(
                        font: regularFont,
                        fontSize: 12,
                        color: PdfColors.grey700,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            pw.SizedBox(height: 16),

            pw.Divider(),

            pw.SizedBox(height: 16),

            pw.Text(
              shareText,
              style: pw.TextStyle(
                font: regularFont,
                fontSize: 12,
                lineSpacing: 5,
              ),
            ),
          ];
        },
      ),
    );

    await Printing.sharePdf(
      bytes: await document.save(),
      filename: 'interest_master_calculation.pdf',
    );
  }

  void showShareOptions() {
    final String languageCode = Localizations.localeOf(context).languageCode;

    final bool isPdfAvailable = <String>{
      'en',
      'te',
      'hi',
      'kn',
      'ta',
      'bn',
      'gu',
      'mr',
      'ml',
      'or',
      'de',
    }.contains(languageCode);
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (BuildContext sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  AppLocalizations.of(context)!.shareCalculation,
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 12),

                ListTile(
                  leading: const Icon(Icons.share_outlined),
                  title: Text(AppLocalizations.of(context)!.shareAsText),
                  onTap: () {
                    Navigator.pop(sheetContext);

                    SharePlus.instance.share(
                      ShareParams(text: buildShareText()),
                    );
                  },
                ),

                ListTile(
                  leading: const Icon(Icons.picture_as_pdf_outlined),
                  title: Text(AppLocalizations.of(context)!.exportAsPdf),
                  subtitle: !isPdfAvailable
                      ? Text(AppLocalizations.of(context)!.comingSoon)
                      : null,
                  enabled: isPdfAvailable,
                  onTap: isPdfAvailable
                      ? () async {
                          Navigator.pop(sheetContext);

                          await Future<void>.delayed(
                            const Duration(milliseconds: 250),
                          );

                          if (!mounted) return;

                          try {
                            await exportCalculationAsPdf();
                          } catch (error, stackTrace) {
                            debugPrint('PDF export error: $error');
                            debugPrintStack(stackTrace: stackTrace);

                            if (!mounted) return;

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Unable to export PDF: $error'),
                              ),
                            );
                          }
                        }
                      : null,
                ),

                ListTile(
                  leading: const Icon(Icons.close),
                  title: Text(
                    MaterialLocalizations.of(context).cancelButtonLabel,
                  ),
                  onTap: () {
                    Navigator.pop(sheetContext);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppLocalizations.of(context)!.appTitle,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          PopupMenuButton<Locale>(
            icon: const Icon(Icons.language),

            onSelected: (locale) {
              InterestMasterApp.of(context)?.changeLanguage(locale);
            },

            itemBuilder: (context) => [
              const PopupMenuItem(value: Locale('en'), child: Text('English')),

              const PopupMenuItem(value: Locale('te'), child: Text('తెలుగు')),

              const PopupMenuItem(value: Locale('hi'), child: Text('हिन्दी')),

              const PopupMenuItem(value: Locale('kn'), child: Text('ಕನ್ನಡ')),

              const PopupMenuItem(value: Locale('ta'), child: Text('தமிழ்')),

              const PopupMenuItem(value: Locale('bn'), child: Text('বাংলা')),

              const PopupMenuItem(value: Locale('gu'), child: Text('ગુજરાતી')),

              const PopupMenuItem(value: Locale('mr'), child: Text('मराठी')),

              const PopupMenuItem(value: Locale('ml'), child: Text('മലയാളം')),

              const PopupMenuItem(value: Locale('or'), child: Text('ଓଡ଼ିଆ')),

              const PopupMenuItem(value: Locale('de'), child: Text('Deutsch')),
            ],
          ),
        ],
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildHeaderCard(),
              const SizedBox(height: 18),

              _buildCurrencySelector(),
              const SizedBox(height: 18),

              _buildPrincipalField(),
              const SizedBox(height: 16),

              _buildInterestTypeSelector(),
              const SizedBox(height: 16),

              _buildRateTypeSelector(),
              const SizedBox(height: 16),

              _buildRateInput(),

              if (interestType == 'Compound Interest') ...[
                const SizedBox(height: 16),
                _buildCompoundPeriodSelector(),
              ],

              const SizedBox(height: 20),

              _buildPaymentMethodSelector(),
              const SizedBox(height: 16),

              _buildDateSection(),

              if (paymentMethod != 'No payment') ...[
                const SizedBox(height: 16),

                if (paymentMethod == 'Full principal payment - Stop interest')
                  _buildPaymentSection()
                else
                  _buildPartPaymentCalculationSelector(),
              ],

              const SizedBox(height: 24),

              const SizedBox(height: 20),

              if (paymentMethod == 'Part payment - Continue loan') ...[
                ElevatedButton.icon(
                  onPressed: addPartPayment,
                  icon: const Icon(Icons.add),
                  label: Text(AppLocalizations.of(context)!.addPartPayment),
                ),

                const SizedBox(height: 16),

                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: partPayments.length,
                  itemBuilder: (context, index) {
                    return Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.primaryContainer,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    AppLocalizations.of(
                                      context,
                                    )!.paymentNumber(index + 1),
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),

                                const Spacer(),

                                IconButton(
                                  tooltip: AppLocalizations.of(
                                    context,
                                  )!.deletePayment,
                                  onPressed: () async {
                                    final bool?
                                    shouldDelete = await showDialog<bool>(
                                      context: context,
                                      builder: (context) {
                                        return AlertDialog(
                                          title: Text(
                                            AppLocalizations.of(
                                              context,
                                            )!.deletePartPaymentTitle,
                                          ),
                                          content: Text(
                                            AppLocalizations.of(
                                              context,
                                            )!.deletePartPaymentMessage,
                                          ),
                                          actions: [
                                            TextButton(
                                              onPressed: () {
                                                Navigator.pop(context, false);
                                              },
                                              child: Text(
                                                AppLocalizations.of(
                                                  context,
                                                )!.cancel,
                                              ),
                                            ),
                                            FilledButton(
                                              onPressed: () {
                                                Navigator.pop(context, true);
                                              },
                                              child: Text(
                                                AppLocalizations.of(
                                                  context,
                                                )!.delete,
                                              ),
                                            ),
                                          ],
                                        );
                                      },
                                    );

                                    if (shouldDelete != true) {
                                      return;
                                    }

                                    setState(() {
                                      partPayments[index].dispose();
                                      partPayments.removeAt(index);
                                      clearResult();
                                    });
                                  },
                                  icon: const Icon(Icons.delete_outline),
                                ),
                              ],
                            ),

                            const SizedBox(height: 8),

                            Row(
                              children: [
                                Expanded(
                                  child: OutlinedButton.icon(
                                    onPressed: () async {
                                      final DateTime initialDate =
                                          partPayments[index].date ??
                                          startDate ??
                                          today;

                                      final DateTime? selectedDate =
                                          await showDatePicker(
                                            context: context,
                                            initialDate: initialDate,
                                            firstDate:
                                                startDate ?? firstAllowedDate,
                                            lastDate: endDate ?? today,
                                          );

                                      if (selectedDate == null) {
                                        return;
                                      }

                                      setState(() {
                                        partPayments[index].date = selectedDate;
                                        clearResult();
                                      });
                                    },
                                    icon: const Icon(
                                      Icons.calendar_month,
                                      size: 20,
                                    ),
                                    label: Text(
                                      partPayments[index].date == null
                                          ? AppLocalizations.of(
                                              context,
                                            )!.chooseDate
                                          : formatDate(
                                              partPayments[index].date,
                                            ),
                                    ),
                                  ),
                                ),

                                const SizedBox(width: 10),

                                Expanded(
                                  child: TextField(
                                    controller:
                                        partPayments[index].amountController,
                                    keyboardType:
                                        const TextInputType.numberWithOptions(
                                          decimal: true,
                                        ),
                                    onChanged: (_) {
                                      setState(clearResult);
                                    },
                                    decoration: InputDecoration(
                                      labelText: AppLocalizations.of(
                                        context,
                                      )!.amount,
                                      prefixIcon: _currencyPrefixIcon(),
                                      border: OutlineInputBorder(),
                                      isDense: true,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],

              FilledButton.icon(
                onPressed: () {
                  try {
                    calculateInterest();
                  } on FormatException catch (error) {
                    showMessage(error.message);
                  }
                },
                icon: const Icon(Icons.calculate),
                label: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  child: Text(
                    AppLocalizations.of(context)!.calculateInterest,
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              OutlinedButton.icon(
                onPressed: () async {
                  final bool? shouldClear = await showDialog<bool>(
                    context: context,
                    builder: (BuildContext dialogContext) {
                      return AlertDialog(
                        title: Text(
                          AppLocalizations.of(context)!.clearCalculatorTitle,
                        ),
                        content: Text(
                          AppLocalizations.of(context)!.clearCalculationMessage,
                        ),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.of(dialogContext).pop(false);
                            },
                            child: Text(AppLocalizations.of(context)!.cancel),
                          ),
                          FilledButton(
                            onPressed: () {
                              Navigator.of(dialogContext).pop(true);
                            },
                            child: Text(AppLocalizations.of(context)!.clear),
                          ),
                        ],
                      );
                    },
                  );

                  if (shouldClear == true) {
                    clearCalculator();
                  }
                },
                icon: const Icon(Icons.refresh),
                label: Text(AppLocalizations.of(context)!.clear),
              ),

              if (totalAmount != null) ...[
                const SizedBox(height: 24),
                _buildResultCard(),
                const SizedBox(height: 16),
                OutlinedButton.icon(
                  onPressed: () => showShareOptions(),
                  icon: const Icon(Icons.share),
                  label: Text(AppLocalizations.of(context)!.shareCalculation),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderCard() {
    final l10n = AppLocalizations.of(context)!;

    return Card(
      elevation: 0,
      color: Theme.of(context).colorScheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Icon(Icons.account_balance_wallet, size: 50),
            const SizedBox(height: 10),
            Text(
              l10n.appTitle,
              style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(l10n.appSubtitle, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }

  Widget _buildPrincipalField() {
    final l10n = AppLocalizations.of(context)!;

    return TextField(
      controller: principalController,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(
        labelText: l10n.principalAmount,
        hintText: l10n.principalHint,
        prefixIcon: _currencyPrefixIcon(),
        border: const OutlineInputBorder(),
      ),
    );
  }

  Widget _buildInterestTypeSelector() {
    final l10n = AppLocalizations.of(context)!;

    return DropdownButtonFormField<String>(
      initialValue: interestType,
      decoration: InputDecoration(
        labelText: l10n.interestType,
        prefixIcon: const Icon(Icons.trending_up),
        border: const OutlineInputBorder(),
      ),
      items: [
        DropdownMenuItem(
          value: 'Simple Interest',
          child: Text(l10n.simpleInterest),
        ),
        DropdownMenuItem(
          value: 'Compound Interest',
          child: Text(l10n.compoundInterest),
        ),
      ],
      onChanged: (String? value) {
        if (value == null) return;

        setState(() {
          interestType = value;
          clearResult();
        });
      },
    );
  }

  Widget _buildRateTypeSelector() {
    final l10n = AppLocalizations.of(context)!;

    return DropdownButtonFormField<String>(
      initialValue: rateType,
      decoration: InputDecoration(
        labelText: l10n.interestRateFormat,
        prefixIcon: const Icon(Icons.percent),
        border: const OutlineInputBorder(),
      ),
      items: [
        DropdownMenuItem(
          value: 'Rupees per ₹100 per month',
          child: Text(_localizedCurrencyRateLabel()),
        ),
        DropdownMenuItem(
          value: 'Annual Percentage',
          child: Text(l10n.annualPercentage),
        ),
      ],
      onChanged: (String? value) {
        if (value == null) return;

        setState(() {
          rateType = value;
          clearResult();
        });
      },
    );
  }

  Widget _buildRateInput() {
    final l10n = AppLocalizations.of(context)!;

    if (rateType == 'Annual Percentage') {
      return TextField(
        controller: annualRateController,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        onChanged: (_) {
          setState(clearResult);
        },
        decoration: InputDecoration(
          labelText: l10n.annualInterestRate,
          hintText: l10n.annualRateHint,
          prefixIcon: const Icon(Icons.percent),
          suffixText: l10n.perYear,
          border: const OutlineInputBorder(),
        ),
      );
    }

    return TextField(
      controller: monthlyRateController,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      onChanged: (_) {
        setState(clearResult);
      },
      decoration: InputDecoration(
        labelText: _localizedMonthlyRateLabel(),
        hintText: l10n.monthlyRateHint,
        helperText: _localizedMonthlyRateHelp(),
        prefixIcon: _currencyPrefixIcon(),
        suffixText: _localizedPerHundredPerMonth(),
        border: const OutlineInputBorder(),
      ),
    );
  }

  Widget _buildCompoundPeriodSelector() {
    final l10n = AppLocalizations.of(context)!;
    return DropdownButtonFormField<int>(
      key: ValueKey(compoundPeriodYears),
      initialValue: compoundPeriodYears,
      decoration: InputDecoration(
        labelText: l10n.compoundEvery,
        prefixIcon: Icon(Icons.autorenew),
        border: OutlineInputBorder(),
      ),
      items: [
        DropdownMenuItem(value: 1, child: Text('1 ${l10n.year}')),

        DropdownMenuItem(value: 2, child: Text('2 ${l10n.years}')),

        DropdownMenuItem(value: 3, child: Text('3 ${l10n.years}')),

        DropdownMenuItem(value: 5, child: Text('5 ${l10n.years}')),
      ],
      onChanged: (int? value) {
        if (value == null) {
          return;
        }

        setState(() {
          compoundPeriodYears = value;
          clearResult();
        });
      },
    );
  }

  Widget _buildPaymentMethodSelector() {
    final l10n = AppLocalizations.of(context)!;

    return DropdownButtonFormField<String>(
      initialValue: paymentMethod,
      decoration: InputDecoration(
        labelText: l10n.paymentMethod,
        prefixIcon: const Icon(Icons.payments),
        border: const OutlineInputBorder(),
      ),
      items: [
        DropdownMenuItem(value: 'No payment', child: Text(l10n.noPayment)),
        DropdownMenuItem(
          value: 'Part payment - Continue loan',
          child: Text(l10n.partPaymentContinueLoan),
        ),
        DropdownMenuItem(
          value: 'Full principal payment - Stop interest',
          child: Text(l10n.fullPrincipalStopInterest),
        ),
      ],
      onChanged: (String? value) {
        if (value == null) return;

        setState(() {
          paymentMethod = value;
          partPaymentCalculationMethod = 'Interest first - Reduce principal';
          paymentDate = null;
          paymentAmountController.clear();
          interestPaidController.text = '0';

          for (final payment in partPayments) {
            payment.dispose();
          }
          partPayments.clear();
          clearResult();
        });
      },
    );
  }

  Widget _buildDateSection() {
    final l10n = AppLocalizations.of(context)!;

    return Card(
      elevation: 0,
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.loanPeriod,
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 14),
            _buildDateButton(
              label: l10n.loanStartDate,
              value: formatDate(startDate),
              onPressed: selectStartDate,
            ),
            if (paymentMethod != 'Full principal payment - Stop interest') ...[
              const SizedBox(height: 12),
              _buildDateButton(
                label: l10n.finalCalculationDate,
                value: formatDate(endDate),
                onPressed: selectEndDate,
              ),
            ],
            const SizedBox(height: 8),
            Text(l10n.availableDates, style: const TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _buildPartPaymentCalculationSelector() {
    final l10n = AppLocalizations.of(context)!;

    return Card(
      elevation: 0,
      color: Theme.of(context).colorScheme.secondaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.partPaymentCalculation,
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 14),

            DropdownButtonFormField<String>(
              initialValue: partPaymentCalculationMethod,
              decoration: InputDecoration(
                labelText: l10n.partPaymentCalculation,
                prefixIcon: const Icon(Icons.calculate_outlined),
                border: const OutlineInputBorder(),
              ),
              items: [
                DropdownMenuItem(
                  value: 'Interest first - Reduce principal',
                  child: Text(l10n.interestFirstReducePrincipal),
                ),
                DropdownMenuItem(
                  value: 'Calculate payment value - Subtract',
                  child: Text(l10n.paymentWithInterestSubtract),
                ),
              ],
              onChanged: (String? value) {
                if (value == null) return;

                setState(() {
                  partPaymentCalculationMethod = value;
                  clearResult();
                });
              },
            ),

            const SizedBox(height: 10),

            Text(
              partPaymentCalculationMethod ==
                      'Calculate payment value - Subtract'
                  ? l10n.paymentSubtractDescription
                  : l10n.interestFirstDescription,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentSection() {
    final l10n = AppLocalizations.of(context)!;

    final bool isPartPayment = paymentMethod == 'Part payment - Continue loan';

    return Card(
      elevation: 0,
      color: Theme.of(context).colorScheme.secondaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              isPartPayment
                  ? l10n.partPaymentDetails
                  : l10n.principalSettlementDetails,
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 14),

            _buildDateButton(
              label: isPartPayment
                  ? l10n.partPaymentDate
                  : l10n.principalPaymentDate,
              value: formatDate(paymentDate),
              onPressed: selectPaymentDate,
            ),

            const SizedBox(height: 14),

            if (isPartPayment) ...[
              TextField(
                controller: paymentAmountController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                onChanged: (_) {
                  setState(clearResult);
                },
                decoration: InputDecoration(
                  labelText: l10n.partPaymentAmount,
                  hintText: l10n.paymentAmountHint,
                  prefixIcon: _currencyPrefixIcon(),
                  border: const OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 14),

              DropdownButtonFormField<String>(
                initialValue: partPaymentCalculationMethod,
                decoration: InputDecoration(
                  labelText: l10n.partPaymentCalculation,
                  prefixIcon: const Icon(Icons.calculate_outlined),
                  border: const OutlineInputBorder(),
                ),
                items: [
                  DropdownMenuItem(
                    value: 'Interest first - Reduce principal',
                    child: Text(
                      l10n.interestFirstReducePrincipal,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  DropdownMenuItem(
                    value: 'Calculate payment value - Subtract',
                    child: Text(
                      l10n.paymentWithInterestSubtract,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
                onChanged: (String? value) {
                  if (value == null) return;

                  setState(() {
                    partPaymentCalculationMethod = value;
                    clearResult();
                  });
                },
              ),

              const SizedBox(height: 10),

              Text(
                partPaymentCalculationMethod ==
                        'Calculate payment value - Subtract'
                    ? l10n.paymentSubtractDescription
                    : l10n.interestFirstDescription,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ] else ...[
              Text(l10n.fullPrincipalExplanation),

              const SizedBox(height: 14),

              TextField(
                controller: interestPaidController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                onChanged: (_) {
                  setState(clearResult);
                },
                decoration: InputDecoration(
                  labelText: l10n.interestPaidSettlement,
                  hintText: l10n.interestPaidHint,
                  prefixIcon: _currencyPrefixIcon(),
                  border: const OutlineInputBorder(),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildDateButton({
    required String label,
    required String value,
    required VoidCallback onPressed,
  }) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
      ),
      child: Row(
        children: [
          const Icon(Icons.calendar_month),
          const SizedBox(width: 12),
          Expanded(child: Text(label)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildPeriodCard({
    required String title,
    required DateTime? fromDate,
    required DateTime? toDate,
    required IconData icon,
  }) {
    final l10n = AppLocalizations.of(context)!;
    if (fromDate == null || toDate == null) {
      return const SizedBox.shrink();
    }

    final int days = toDate.difference(fromDate).inDays;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                size: 20,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _buildDateValue(
                  label: l10n.from,
                  value: formatDate(fromDate),
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 10),
                child: Icon(Icons.arrow_forward, size: 20),
              ),
              Expanded(
                child: _buildDateValue(
                  label: l10n.to,
                  value: formatDate(toDate),
                  alignEnd: true,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            '${formatDetailedDuration(fromDate, toDate, AppLocalizations.of(context)!)} • $days ${AppLocalizations.of(context)!.days}',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }

  Widget _buildDateValue({
    required String label,
    required String value,
    bool alignEnd = false,
  }) {
    return Column(
      crossAxisAlignment: alignEnd
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 3),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildResultRow(String label, String value, {bool highlight = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontWeight: highlight ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: highlight ? 19 : 16,
              fontWeight: FontWeight.bold,
              color: highlight ? Theme.of(context).colorScheme.primary : null,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentBreakdownList() {
    if (paymentBreakdowns.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Divider(height: 26),

        Text(
          AppLocalizations.of(context)!.paymentHistory,
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 12),

        ...paymentBreakdowns.asMap().entries.map((entry) {
          final int index = entry.key;
          final PaymentBreakdown payment = entry.value;

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    '${AppLocalizations.of(context)!.payment} ${index + 1}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  _buildResultRow(
                    AppLocalizations.of(context)!.paymentDate,
                    formatDate(payment.paymentDate),
                  ),

                  _buildResultRow(
                    AppLocalizations.of(context)!.paymentAmount,
                    formatCurrency(payment.paymentAmount),
                  ),

                  _buildResultRow(
                    AppLocalizations.of(context)!.appliedToInterest,
                    formatCurrency(payment.interestPaid),
                  ),

                  _buildResultRow(
                    AppLocalizations.of(context)!.appliedToPrincipal,
                    formatCurrency(payment.principalPaid),
                  ),

                  _buildResultRow(
                    AppLocalizations.of(context)!.remainingPrincipal,
                    formatCurrency(payment.remainingPrincipal),
                  ),

                  _buildResultRow(
                    AppLocalizations.of(context)!.remainingInterest,
                    formatCurrency(payment.remainingInterest),
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildResultCard() {
    final l10n = AppLocalizations.of(context)!;

    final bool isPartPayment = paymentMethod == 'Part payment - Continue loan';

    final bool isFullSettlement =
        paymentMethod == 'Full principal payment - Stop interest';

    final DateTime? effectiveFinalDate = isFullSettlement
        ? paymentDate
        : endDate;

    String localizedInterestType() {
      return interestType == 'Simple Interest'
          ? l10n.simpleInterest
          : l10n.compoundInterest;
    }

    String localizedInterestRate() {
      if (rateType == 'Annual Percentage') {
        return '${annualRateController.text.trim()} ${l10n.perYear}';
      }

      return '${monthlyRateController.text.trim()} ${_localizedPerHundredPerMonth()}';
    }

    return Card(
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.receipt_long),
                const SizedBox(width: 8),
                Text(
                  l10n.calculationResult,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const Divider(height: 28),

            Text(
              l10n.loanDetails,
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            const Divider(height: 28),

            Text(
              AppLocalizations.of(context)!.summary,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            _buildResultRow(
              AppLocalizations.of(context)!.principal,
              formatCurrency(originalPrincipal ?? 0),
            ),

            _buildResultRow(
              AppLocalizations.of(context)!.totalInterest,
              formatCurrency(totalInterest ?? 0),
            ),

            _buildResultRow(
              AppLocalizations.of(context)!.finalPayable,
              formatCurrency(totalAmount ?? 0),
              highlight: true,
            ),

            _buildPeriodCard(
              title: isFullSettlement
                  ? l10n.loanToSettlementPeriod
                  : l10n.completeLoanPeriod,
              fromDate: startDate,
              toDate: effectiveFinalDate,
              icon: Icons.date_range,
            ),

            _buildResultRow(
              l10n.originalPrincipal,
              formatCurrency(originalPrincipal ?? 0),
            ),

            _buildResultRow(l10n.interestType, localizedInterestType()),

            _buildResultRow(l10n.interestRate, localizedInterestRate()),
            if (isPartPayment || isFullSettlement)
              _buildResultRow(
                isFullSettlement
                    ? 'Interest on Original Principal'
                    : partPaymentCalculationMethod ==
                          'Calculate payment value - Subtract'
                    ? AppLocalizations.of(context)!.originalLoanInterest
                    : AppLocalizations.of(context)!.totalCalculatedInterest,
                formatCurrency(totalInterest ?? 0),
              ),

            if (interestType == 'Compound Interest')
              _buildResultRow(
                l10n.compoundEvery,
                '$compoundPeriodYears '
                '${compoundPeriodYears == 1 ? l10n.year : l10n.years}',
              ),

            if (paymentMethod == 'No payment') ...[
              const Divider(height: 26),

              Text(
                l10n.interestCalculation,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              _buildPeriodCard(
                title: l10n.interestPeriod,
                fromDate: startDate,
                toDate: endDate,
                icon: Icons.trending_up,
              ),

              _buildResultRow(
                l10n.totalInterest,
                formatCurrency(totalInterest ?? 0),
              ),

              _buildResultRow(
                l10n.principal,
                formatCurrency(originalPrincipal ?? 0),
              ),
            ],

            if (isPartPayment &&
                !isFutureValuePartPayment &&
                paymentBreakdowns.isEmpty) ...[
              const Divider(height: 26),

              Text(
                l10n.beforePartPayment,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              _buildPeriodCard(
                title: l10n.interestBeforePaymentPeriod,
                fromDate: startDate,
                toDate: paymentDate,
                icon: Icons.history,
              ),

              _buildResultRow(
                l10n.interestBeforePayment,
                formatCurrency(firstPeriodInterest ?? 0),
              ),
              const Divider(height: 24),

              Text(
                l10n.partPaymentDetails,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              _buildResultRow(l10n.paymentDate, formatDate(paymentDate)),

              _buildResultRow(
                l10n.paymentReceived,
                formatCurrency(paymentAmount ?? 0),
              ),

              _buildResultRow(
                l10n.appliedToInterest,
                formatCurrency(amountAppliedToInterest ?? 0),
              ),

              _buildResultRow(
                l10n.appliedToPrincipal,
                formatCurrency(amountAppliedToPrincipal ?? 0),
              ),

              const Divider(height: 24),

              Text(
                l10n.afterPartPayment,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              _buildPeriodCard(
                title: l10n.interestAfterPaymentPeriod,
                fromDate: paymentDate,
                toDate: endDate,
                icon: Icons.update,
              ),

              _buildResultRow(
                l10n.interestAfterPayment,
                formatCurrency(secondPeriodInterest ?? 0),
              ),

              _buildResultRow(
                l10n.remainingPrincipal,
                formatCurrency(remainingPrincipal ?? 0),
              ),

              _buildResultRow(
                l10n.remainingInterest,
                formatCurrency(remainingInterest ?? 0),
              ),
            ],

            if (isFullSettlement) ...[
              const Divider(height: 26),

              Text(
                l10n.principalSettlement,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              _buildPeriodCard(
                title: l10n.interestUntilSettlementPeriod,
                fromDate: startDate,
                toDate: paymentDate,
                icon: Icons.handshake,
              ),

              _buildResultRow(l10n.settlementDate, formatDate(paymentDate)),

              _buildResultRow(
                l10n.interestUntilSettlement,
                formatCurrency(firstPeriodInterest ?? 0),
              ),

              _buildResultRow(
                l10n.principalPaid,
                formatCurrency(amountAppliedToPrincipal ?? 0),
              ),

              _buildResultRow(
                l10n.interestPaid,
                formatCurrency(amountAppliedToInterest ?? 0),
              ),

              _buildResultRow(
                l10n.remainingPrincipal,
                formatCurrency(remainingPrincipal ?? 0),
              ),

              _buildResultRow(
                l10n.remainingInterest,
                formatCurrency(remainingInterest ?? 0),
              ),
            ],

            const Divider(height: 28),

            if (paymentBreakdowns.isNotEmpty) _buildPaymentBreakdownList(),

            const Divider(height: 30),

            Text(
              AppLocalizations.of(context)!.finalSummary,
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 14),

            _buildResultRow(
              AppLocalizations.of(context)!.originalPrincipal,
              formatCurrency(originalPrincipal ?? 0),
            ),

            _buildResultRow(
              AppLocalizations.of(context)!.totalInterest,
              formatCurrency(totalInterest ?? 0),
            ),

            const Divider(height: 22),

            _buildResultRow(
              l10n.finalPayableAmount,
              formatCurrency(totalAmount ?? 0),
              highlight: true,
            ),
          ],
        ),
      ),
    );
  }
}
