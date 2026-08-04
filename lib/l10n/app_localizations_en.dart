// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Interest Master';

  @override
  String get appSubtitle => 'Simple and Compound Interest Calculator';

  @override
  String get language => 'Language';

  @override
  String get english => 'English';

  @override
  String get telugu => 'Telugu';

  @override
  String get hindi => 'Hindi';

  @override
  String get principalAmount => 'Principal Amount';

  @override
  String get principalHint => 'Example: 100000';

  @override
  String get interestType => 'Interest Type';

  @override
  String get simpleInterest => 'Simple Interest';

  @override
  String get compoundInterest => 'Compound Interest';

  @override
  String get interestRateFormat => 'Interest Rate Format';

  @override
  String get rupeesPerHundredPerMonth => '₹ per ₹100 per month';

  @override
  String get annualPercentage => 'Annual Percentage (%)';

  @override
  String get annualInterestRate => 'Annual Interest Rate';

  @override
  String get annualRateHint => 'Example: 12';

  @override
  String get perYear => '% per year';

  @override
  String get monthlyInterestPerHundred => 'Monthly Interest per ₹100';

  @override
  String get monthlyRateHint => 'Example: 1.5';

  @override
  String get monthlyRateHelp => 'Example: 1.5 means ₹1.50 per ₹100 per month';

  @override
  String get perHundredPerMonth => 'per ₹100/month';

  @override
  String get compoundEvery => 'Compound Every';

  @override
  String get everyOneYear => 'Every 1 Year';

  @override
  String get everyTwoYears => 'Every 2 Years';

  @override
  String get everyThreeYears => 'Every 3 Years';

  @override
  String get everyFourYears => 'Every 4 Years';

  @override
  String get everyFiveYears => 'Every 5 Years';

  @override
  String get paymentMethod => 'Payment Method';

  @override
  String get noPayment => 'No payment';

  @override
  String get partPaymentContinueLoan => 'Part payment - Continue loan';

  @override
  String get fullPrincipalStopInterest =>
      'Full principal payment - Stop interest';

  @override
  String get loanPeriod => 'Loan Period';

  @override
  String get loanStartDate => 'Loan Start Date';

  @override
  String get finalCalculationDate => 'Final Calculation Date';

  @override
  String get availableDates =>
      'Start date: 01-01-1990 to today; final date: up to 10 years ahead';

  @override
  String get chooseDate => 'Choose date';

  @override
  String get partPaymentDetails => 'Part Payment Details';

  @override
  String get principalSettlementDetails => 'Principal Settlement Details';

  @override
  String get partPaymentDate => 'Part-Payment Date';

  @override
  String get principalPaymentDate => 'Principal Payment Date';

  @override
  String get partPaymentAmount => 'Part-Payment Amount';

  @override
  String get paymentAmountHint => 'Example: 30000';

  @override
  String get partPaymentCalculation => 'Part-Payment Calculation';

  @override
  String get interestFirstReducePrincipal =>
      'Interest first - Reduce principal';

  @override
  String get paymentWithInterestSubtract => 'Payment with interest - Subtract';

  @override
  String get interestFirstDescription =>
      'The payment clears accrued interest first. The remaining amount reduces the principal.';

  @override
  String get paymentSubtractDescription =>
      'The original total is calculated first. The part payment and its interest value are then deducted from the original total.';

  @override
  String get fullPrincipalExplanation =>
      'The complete original principal will be treated as paid on this date.';

  @override
  String get interestPaidSettlement => 'Interest Paid on Settlement Date';

  @override
  String get interestPaidHint => 'Enter 0 if only principal was paid';

  @override
  String get calculateInterest => 'Calculate Interest';

  @override
  String get clear => 'Clear';

  @override
  String get calculationResult => 'Calculation Result';

  @override
  String get loanDetails => 'Loan Details';

  @override
  String get completeLoanPeriod => 'Complete Loan Period';

  @override
  String get loanToSettlementPeriod => 'Loan to Settlement Period';

  @override
  String get from => 'From';

  @override
  String get to => 'To';

  @override
  String get originalPrincipal => 'Original Principal';

  @override
  String get interestRate => 'Interest Rate';

  @override
  String get interestCalculation => 'Interest Calculation';

  @override
  String get interestPeriod => 'Interest Period';

  @override
  String get totalInterest => 'Total Interest';

  @override
  String get principal => 'Principal';

  @override
  String get beforePartPayment => 'Before Part Payment';

  @override
  String get interestBeforePaymentPeriod => 'Interest Before Payment';

  @override
  String get interestBeforePayment => 'Interest Before Payment';

  @override
  String get paymentReceived => 'Payment Received';

  @override
  String get afterPartPayment => 'After Part Payment';

  @override
  String get interestAfterPaymentPeriod => 'Interest After Payment';

  @override
  String get interestAfterPayment => 'Interest After Payment';

  @override
  String get remainingPrincipal => 'Remaining Principal';

  @override
  String get remainingInterest => 'Remaining Interest';

  @override
  String get originalLoanCalculation => 'Original Loan Calculation';

  @override
  String get originalLoanGrowthPeriod => 'Original Loan Growth Period';

  @override
  String get originalLoanInterest => 'Original Loan Interest';

  @override
  String get originalTotalFinalDate => 'Original Total on Final Date';

  @override
  String get partPaymentCredit => 'Part-Payment Credit';

  @override
  String get paymentInterestCreditPeriod => 'Payment Interest Credit Period';

  @override
  String get interestCreditOnPayment => 'Interest Credit on Payment';

  @override
  String get paymentValueFinalDate => 'Payment Value on Final Date';

  @override
  String get principalSettlement => 'Principal Settlement';

  @override
  String get interestUntilSettlementPeriod => 'Interest Until Settlement';

  @override
  String get settlementDate => 'Settlement Date';

  @override
  String get interestUntilSettlement => 'Interest Until Settlement';

  @override
  String get principalPaid => 'Principal Paid';

  @override
  String get interestPaid => 'Interest Paid';

  @override
  String get finalPayableAmount => 'Final Payable Amount';

  @override
  String get pleaseEnterValidPrincipal =>
      'Please enter a valid principal amount.';

  @override
  String get pleaseSelectStartDate => 'Please select the loan start date.';

  @override
  String get pleaseSelectStartDateFirst =>
      'Please select the loan start date first.';

  @override
  String get pleaseSelectFinalDate =>
      'Please select the final calculation date.';

  @override
  String get pleaseSelectPartPaymentDate =>
      'Please select the part-payment date.';

  @override
  String get pleaseEnterValidPartPayment =>
      'Please enter a valid part-payment amount.';

  @override
  String get partPaymentDateAfterStart =>
      'Part-payment date must be after the loan start date.';

  @override
  String get paymentDateAfterFinal =>
      'Part-payment date cannot be after the final date.';

  @override
  String get pleaseSelectPrincipalPaymentDate =>
      'Please select the principal payment date.';

  @override
  String get principalPaymentDateAfterStart =>
      'Principal payment date must be after the loan start date.';

  @override
  String get invalidAnnualRate => 'Please enter a valid annual interest rate.';

  @override
  String get invalidMonthlyRate =>
      'Please enter a valid monthly interest rate.';

  @override
  String get year => 'year';

  @override
  String get month => 'month';

  @override
  String get day => 'day';

  @override
  String get disclaimer =>
      'Disclaimer: Results are estimates based on the selected calculation method. Please verify amounts against your loan agreement.';

  @override
  String get deletePartPaymentTitle => 'Delete Part Payment?';

  @override
  String get clearCalculatorTitle => 'Clear Calculator?';

  @override
  String get deletePartPaymentMessage => 'This payment will be removed.';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get amount => 'Amount';

  @override
  String paymentNumber(Object number) {
    return 'Payment #$number';
  }

  @override
  String get addAtLeastOnePartPayment =>
      'Please add at least one part payment.';

  @override
  String get selectDateForEveryPartPayment =>
      'Please select a date for every part payment.';

  @override
  String get partPaymentAmountGreaterThanZero =>
      'Part-payment amount must be greater than zero.';

  @override
  String get validAmountForEveryPartPayment =>
      'Please enter a valid amount for every part payment.';

  @override
  String get duplicatePartPaymentDate =>
      'Two part payments cannot have the same date.';

  @override
  String get selectLoanStartDate => 'Please select the loan start date.';

  @override
  String get finalSummary => 'Final Summary';

  @override
  String get finalPayable => 'Final Payable';

  @override
  String get interestPaidCannotBeNegative =>
      'Interest paid cannot be negative.';

  @override
  String get paymentHistory => 'Payment History';

  @override
  String get summary => 'Summary';

  @override
  String get totalCalculatedInterest => 'Total Calculated Interest';

  @override
  String get paymentDate => 'Payment Date';

  @override
  String get paymentAmount => 'Payment Amount';

  @override
  String get appliedToInterest => 'Applied to Interest';

  @override
  String get appliedToPrincipal => 'Applied to Principal';

  @override
  String get payment => 'Payment';

  @override
  String get years => 'years';

  @override
  String get days => 'days';

  @override
  String get months => 'months';

  @override
  String get invalidDuration => 'Invalid duration';

  @override
  String get addPartPayment => 'Add Part Payment';

  @override
  String get selectLoanStartDateFirst =>
      'Please select the loan start date first.';

  @override
  String get selectValidFinalCalculationDate =>
      'Please select a valid final calculation date.';

  @override
  String get enterValidPrincipalAmount =>
      'Please enter a valid principal amount.';

  @override
  String get selectFinalCalculationDate =>
      'Please select the final calculation date.';

  @override
  String get finalDateAfterStartDate =>
      'Final date must be after the start date.';

  @override
  String get selectPartPaymentDate => 'Please select the part-payment date.';

  @override
  String get enterValidPartPaymentAmount =>
      'Please enter a valid part-payment amount.';

  @override
  String get partPaymentAfterLoanStartDate =>
      'Part-payment date must be after the loan start date.';

  @override
  String get partPaymentBeforeFinalDate =>
      'Part-payment date cannot be after the final date.';

  @override
  String get finalDateAfterLoanStartDate =>
      'Final date must be after the loan start date.';

  @override
  String get paymentDateBeforeFinalDate =>
      'Payment date cannot be after the final date.';

  @override
  String get selectPrincipalPaymentDate =>
      'Please select the principal payment date.';

  @override
  String get principalPaymentAfterLoanStartDate =>
      'Principal payment date must be after the loan start date.';

  @override
  String get partPaymentBeforeFinalCalculationDate =>
      'Part-payment date cannot be after the final calculation date.';

  @override
  String get deletePayment => 'Delete payment';

  @override
  String get clearCalculationTitle => 'Clear Calculation?';

  @override
  String get clearCalculationMessage =>
      'All entered data and calculation results will be removed.';

  @override
  String get shareCalculation => 'Share Calculation';

  @override
  String get shareAsText => 'Share as Text';

  @override
  String get exportAsPdf => 'Export as PDF';

  @override
  String get calculatedUsing => 'Calculated using';

  @override
  String get professionalInterestCalculationReport =>
      'Professional Interest Calculation Report';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get kannada => 'Kannada';

  @override
  String get tamil => 'Tamil';

  @override
  String get euro => 'Euro';

  @override
  String get singaporeDollar => 'Singapore Dollar';

  @override
  String get currencyLabel => 'Currency';

  @override
  String get indianRupee => 'Indian Rupee';

  @override
  String get britishPound => 'British Pound';

  @override
  String get australianDollar => 'Australian Dollar';

  @override
  String get japaneseYen => 'Japanese Yen';

  @override
  String get canadianDollar => 'Canadian Dollar';

  @override
  String get swissFranc => 'Swiss Franc';

  @override
  String get usDollar => 'US Dollar';

  @override
  String get uaeDirham => 'UAE Dirham';
}
