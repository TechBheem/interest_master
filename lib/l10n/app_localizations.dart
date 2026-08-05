import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_gu.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_kn.dart';
import 'app_localizations_ml.dart';
import 'app_localizations_mr.dart';
import 'app_localizations_or.dart';
import 'app_localizations_ta.dart';
import 'app_localizations_te.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('bn'),
    Locale('de'),
    Locale('en'),
    Locale('gu'),
    Locale('hi'),
    Locale('kn'),
    Locale('ml'),
    Locale('mr'),
    Locale('or'),
    Locale('ta'),
    Locale('te'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Interest Master'**
  String get appTitle;

  /// No description provided for @appSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Simple and Compound Interest Calculator'**
  String get appSubtitle;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @telugu.
  ///
  /// In en, this message translates to:
  /// **'Telugu'**
  String get telugu;

  /// No description provided for @hindi.
  ///
  /// In en, this message translates to:
  /// **'Hindi'**
  String get hindi;

  /// No description provided for @principalAmount.
  ///
  /// In en, this message translates to:
  /// **'Principal Amount'**
  String get principalAmount;

  /// No description provided for @principalHint.
  ///
  /// In en, this message translates to:
  /// **'Example: 100000'**
  String get principalHint;

  /// No description provided for @interestType.
  ///
  /// In en, this message translates to:
  /// **'Interest Type'**
  String get interestType;

  /// No description provided for @simpleInterest.
  ///
  /// In en, this message translates to:
  /// **'Simple Interest'**
  String get simpleInterest;

  /// No description provided for @compoundInterest.
  ///
  /// In en, this message translates to:
  /// **'Compound Interest'**
  String get compoundInterest;

  /// No description provided for @interestRateFormat.
  ///
  /// In en, this message translates to:
  /// **'Interest Rate Format'**
  String get interestRateFormat;

  /// No description provided for @rupeesPerHundredPerMonth.
  ///
  /// In en, this message translates to:
  /// **'₹ per ₹100 per month'**
  String get rupeesPerHundredPerMonth;

  /// No description provided for @annualPercentage.
  ///
  /// In en, this message translates to:
  /// **'Annual Percentage (%)'**
  String get annualPercentage;

  /// No description provided for @annualInterestRate.
  ///
  /// In en, this message translates to:
  /// **'Annual Interest Rate'**
  String get annualInterestRate;

  /// No description provided for @annualRateHint.
  ///
  /// In en, this message translates to:
  /// **'Example: 12'**
  String get annualRateHint;

  /// No description provided for @perYear.
  ///
  /// In en, this message translates to:
  /// **'% per year'**
  String get perYear;

  /// No description provided for @monthlyInterestPerHundred.
  ///
  /// In en, this message translates to:
  /// **'Monthly Interest per ₹100'**
  String get monthlyInterestPerHundred;

  /// No description provided for @monthlyRateHint.
  ///
  /// In en, this message translates to:
  /// **'Example: 1.5'**
  String get monthlyRateHint;

  /// No description provided for @monthlyRateHelp.
  ///
  /// In en, this message translates to:
  /// **'Example: 1.5 means ₹1.50 per ₹100 per month'**
  String get monthlyRateHelp;

  /// No description provided for @perHundredPerMonth.
  ///
  /// In en, this message translates to:
  /// **'per ₹100/month'**
  String get perHundredPerMonth;

  /// No description provided for @compoundEvery.
  ///
  /// In en, this message translates to:
  /// **'Compound Every'**
  String get compoundEvery;

  /// No description provided for @everyOneYear.
  ///
  /// In en, this message translates to:
  /// **'Every 1 Year'**
  String get everyOneYear;

  /// No description provided for @everyTwoYears.
  ///
  /// In en, this message translates to:
  /// **'Every 2 Years'**
  String get everyTwoYears;

  /// No description provided for @everyThreeYears.
  ///
  /// In en, this message translates to:
  /// **'Every 3 Years'**
  String get everyThreeYears;

  /// No description provided for @everyFourYears.
  ///
  /// In en, this message translates to:
  /// **'Every 4 Years'**
  String get everyFourYears;

  /// No description provided for @everyFiveYears.
  ///
  /// In en, this message translates to:
  /// **'Every 5 Years'**
  String get everyFiveYears;

  /// No description provided for @paymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Payment Method'**
  String get paymentMethod;

  /// No description provided for @noPayment.
  ///
  /// In en, this message translates to:
  /// **'No payment'**
  String get noPayment;

  /// No description provided for @partPaymentContinueLoan.
  ///
  /// In en, this message translates to:
  /// **'Part payment - Continue loan'**
  String get partPaymentContinueLoan;

  /// No description provided for @fullPrincipalStopInterest.
  ///
  /// In en, this message translates to:
  /// **'Full principal payment - Stop interest'**
  String get fullPrincipalStopInterest;

  /// No description provided for @loanPeriod.
  ///
  /// In en, this message translates to:
  /// **'Loan Period'**
  String get loanPeriod;

  /// No description provided for @loanStartDate.
  ///
  /// In en, this message translates to:
  /// **'Loan Start Date'**
  String get loanStartDate;

  /// No description provided for @finalCalculationDate.
  ///
  /// In en, this message translates to:
  /// **'Final Calculation Date'**
  String get finalCalculationDate;

  /// No description provided for @availableDates.
  ///
  /// In en, this message translates to:
  /// **'Start date: 01-01-1990 to today; final date: up to 10 years ahead'**
  String get availableDates;

  /// No description provided for @chooseDate.
  ///
  /// In en, this message translates to:
  /// **'Choose date'**
  String get chooseDate;

  /// No description provided for @partPaymentDetails.
  ///
  /// In en, this message translates to:
  /// **'Part Payment Details'**
  String get partPaymentDetails;

  /// No description provided for @principalSettlementDetails.
  ///
  /// In en, this message translates to:
  /// **'Principal Settlement Details'**
  String get principalSettlementDetails;

  /// No description provided for @partPaymentDate.
  ///
  /// In en, this message translates to:
  /// **'Part-Payment Date'**
  String get partPaymentDate;

  /// No description provided for @principalPaymentDate.
  ///
  /// In en, this message translates to:
  /// **'Principal Payment Date'**
  String get principalPaymentDate;

  /// No description provided for @partPaymentAmount.
  ///
  /// In en, this message translates to:
  /// **'Part-Payment Amount'**
  String get partPaymentAmount;

  /// No description provided for @paymentAmountHint.
  ///
  /// In en, this message translates to:
  /// **'Example: 30000'**
  String get paymentAmountHint;

  /// No description provided for @partPaymentCalculation.
  ///
  /// In en, this message translates to:
  /// **'Part-Payment Calculation'**
  String get partPaymentCalculation;

  /// No description provided for @interestFirstReducePrincipal.
  ///
  /// In en, this message translates to:
  /// **'Interest first - Reduce principal'**
  String get interestFirstReducePrincipal;

  /// No description provided for @paymentWithInterestSubtract.
  ///
  /// In en, this message translates to:
  /// **'Payment with interest - Subtract'**
  String get paymentWithInterestSubtract;

  /// No description provided for @interestFirstDescription.
  ///
  /// In en, this message translates to:
  /// **'The payment clears accrued interest first. The remaining amount reduces the principal.'**
  String get interestFirstDescription;

  /// No description provided for @paymentSubtractDescription.
  ///
  /// In en, this message translates to:
  /// **'The original total is calculated first. The part payment and its interest value are then deducted from the original total.'**
  String get paymentSubtractDescription;

  /// No description provided for @fullPrincipalExplanation.
  ///
  /// In en, this message translates to:
  /// **'The complete original principal will be treated as paid on this date.'**
  String get fullPrincipalExplanation;

  /// No description provided for @interestPaidSettlement.
  ///
  /// In en, this message translates to:
  /// **'Interest Paid on Settlement Date'**
  String get interestPaidSettlement;

  /// No description provided for @interestPaidHint.
  ///
  /// In en, this message translates to:
  /// **'Enter 0 if only principal was paid'**
  String get interestPaidHint;

  /// No description provided for @calculateInterest.
  ///
  /// In en, this message translates to:
  /// **'Calculate Interest'**
  String get calculateInterest;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @calculationResult.
  ///
  /// In en, this message translates to:
  /// **'Calculation Result'**
  String get calculationResult;

  /// No description provided for @loanDetails.
  ///
  /// In en, this message translates to:
  /// **'Loan Details'**
  String get loanDetails;

  /// No description provided for @completeLoanPeriod.
  ///
  /// In en, this message translates to:
  /// **'Complete Loan Period'**
  String get completeLoanPeriod;

  /// No description provided for @loanToSettlementPeriod.
  ///
  /// In en, this message translates to:
  /// **'Loan to Settlement Period'**
  String get loanToSettlementPeriod;

  /// No description provided for @from.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get from;

  /// No description provided for @to.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get to;

  /// No description provided for @originalPrincipal.
  ///
  /// In en, this message translates to:
  /// **'Original Principal'**
  String get originalPrincipal;

  /// No description provided for @interestRate.
  ///
  /// In en, this message translates to:
  /// **'Interest Rate'**
  String get interestRate;

  /// No description provided for @interestCalculation.
  ///
  /// In en, this message translates to:
  /// **'Interest Calculation'**
  String get interestCalculation;

  /// No description provided for @interestPeriod.
  ///
  /// In en, this message translates to:
  /// **'Interest Period'**
  String get interestPeriod;

  /// No description provided for @totalInterest.
  ///
  /// In en, this message translates to:
  /// **'Total Interest'**
  String get totalInterest;

  /// No description provided for @principal.
  ///
  /// In en, this message translates to:
  /// **'Principal'**
  String get principal;

  /// No description provided for @beforePartPayment.
  ///
  /// In en, this message translates to:
  /// **'Before Part Payment'**
  String get beforePartPayment;

  /// No description provided for @interestBeforePaymentPeriod.
  ///
  /// In en, this message translates to:
  /// **'Interest Before Payment'**
  String get interestBeforePaymentPeriod;

  /// No description provided for @interestBeforePayment.
  ///
  /// In en, this message translates to:
  /// **'Interest Before Payment'**
  String get interestBeforePayment;

  /// No description provided for @paymentReceived.
  ///
  /// In en, this message translates to:
  /// **'Payment Received'**
  String get paymentReceived;

  /// No description provided for @afterPartPayment.
  ///
  /// In en, this message translates to:
  /// **'After Part Payment'**
  String get afterPartPayment;

  /// No description provided for @interestAfterPaymentPeriod.
  ///
  /// In en, this message translates to:
  /// **'Interest After Payment'**
  String get interestAfterPaymentPeriod;

  /// No description provided for @interestAfterPayment.
  ///
  /// In en, this message translates to:
  /// **'Interest After Payment'**
  String get interestAfterPayment;

  /// No description provided for @remainingPrincipal.
  ///
  /// In en, this message translates to:
  /// **'Remaining Principal'**
  String get remainingPrincipal;

  /// No description provided for @remainingInterest.
  ///
  /// In en, this message translates to:
  /// **'Remaining Interest'**
  String get remainingInterest;

  /// No description provided for @originalLoanCalculation.
  ///
  /// In en, this message translates to:
  /// **'Original Loan Calculation'**
  String get originalLoanCalculation;

  /// No description provided for @originalLoanGrowthPeriod.
  ///
  /// In en, this message translates to:
  /// **'Original Loan Growth Period'**
  String get originalLoanGrowthPeriod;

  /// No description provided for @originalLoanInterest.
  ///
  /// In en, this message translates to:
  /// **'Original Loan Interest'**
  String get originalLoanInterest;

  /// No description provided for @originalTotalFinalDate.
  ///
  /// In en, this message translates to:
  /// **'Original Total on Final Date'**
  String get originalTotalFinalDate;

  /// No description provided for @partPaymentCredit.
  ///
  /// In en, this message translates to:
  /// **'Part-Payment Credit'**
  String get partPaymentCredit;

  /// No description provided for @paymentInterestCreditPeriod.
  ///
  /// In en, this message translates to:
  /// **'Payment Interest Credit Period'**
  String get paymentInterestCreditPeriod;

  /// No description provided for @interestCreditOnPayment.
  ///
  /// In en, this message translates to:
  /// **'Interest Credit on Payment'**
  String get interestCreditOnPayment;

  /// No description provided for @paymentValueFinalDate.
  ///
  /// In en, this message translates to:
  /// **'Payment Value on Final Date'**
  String get paymentValueFinalDate;

  /// No description provided for @principalSettlement.
  ///
  /// In en, this message translates to:
  /// **'Principal Settlement'**
  String get principalSettlement;

  /// No description provided for @interestUntilSettlementPeriod.
  ///
  /// In en, this message translates to:
  /// **'Interest Until Settlement'**
  String get interestUntilSettlementPeriod;

  /// No description provided for @settlementDate.
  ///
  /// In en, this message translates to:
  /// **'Settlement Date'**
  String get settlementDate;

  /// No description provided for @interestUntilSettlement.
  ///
  /// In en, this message translates to:
  /// **'Interest Until Settlement'**
  String get interestUntilSettlement;

  /// No description provided for @principalPaid.
  ///
  /// In en, this message translates to:
  /// **'Principal Paid'**
  String get principalPaid;

  /// No description provided for @interestPaid.
  ///
  /// In en, this message translates to:
  /// **'Interest Paid'**
  String get interestPaid;

  /// No description provided for @finalPayableAmount.
  ///
  /// In en, this message translates to:
  /// **'Final Payable Amount'**
  String get finalPayableAmount;

  /// No description provided for @pleaseEnterValidPrincipal.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid principal amount.'**
  String get pleaseEnterValidPrincipal;

  /// No description provided for @pleaseSelectStartDate.
  ///
  /// In en, this message translates to:
  /// **'Please select the loan start date.'**
  String get pleaseSelectStartDate;

  /// No description provided for @pleaseSelectStartDateFirst.
  ///
  /// In en, this message translates to:
  /// **'Please select the loan start date first.'**
  String get pleaseSelectStartDateFirst;

  /// No description provided for @pleaseSelectFinalDate.
  ///
  /// In en, this message translates to:
  /// **'Please select the final calculation date.'**
  String get pleaseSelectFinalDate;

  /// No description provided for @pleaseSelectPartPaymentDate.
  ///
  /// In en, this message translates to:
  /// **'Please select the part-payment date.'**
  String get pleaseSelectPartPaymentDate;

  /// No description provided for @pleaseEnterValidPartPayment.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid part-payment amount.'**
  String get pleaseEnterValidPartPayment;

  /// No description provided for @partPaymentDateAfterStart.
  ///
  /// In en, this message translates to:
  /// **'Part-payment date must be after the loan start date.'**
  String get partPaymentDateAfterStart;

  /// No description provided for @paymentDateAfterFinal.
  ///
  /// In en, this message translates to:
  /// **'Part-payment date cannot be after the final date.'**
  String get paymentDateAfterFinal;

  /// No description provided for @pleaseSelectPrincipalPaymentDate.
  ///
  /// In en, this message translates to:
  /// **'Please select the principal payment date.'**
  String get pleaseSelectPrincipalPaymentDate;

  /// No description provided for @principalPaymentDateAfterStart.
  ///
  /// In en, this message translates to:
  /// **'Principal payment date must be after the loan start date.'**
  String get principalPaymentDateAfterStart;

  /// No description provided for @invalidAnnualRate.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid annual interest rate.'**
  String get invalidAnnualRate;

  /// No description provided for @invalidMonthlyRate.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid monthly interest rate.'**
  String get invalidMonthlyRate;

  /// No description provided for @year.
  ///
  /// In en, this message translates to:
  /// **'year'**
  String get year;

  /// No description provided for @month.
  ///
  /// In en, this message translates to:
  /// **'month'**
  String get month;

  /// No description provided for @day.
  ///
  /// In en, this message translates to:
  /// **'day'**
  String get day;

  /// No description provided for @disclaimer.
  ///
  /// In en, this message translates to:
  /// **'Disclaimer: Results are estimates based on the selected calculation method. Please verify amounts against your loan agreement.'**
  String get disclaimer;

  /// No description provided for @deletePartPaymentTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Part Payment?'**
  String get deletePartPaymentTitle;

  /// No description provided for @clearCalculatorTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear Calculator?'**
  String get clearCalculatorTitle;

  /// No description provided for @deletePartPaymentMessage.
  ///
  /// In en, this message translates to:
  /// **'This payment will be removed.'**
  String get deletePartPaymentMessage;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amount;

  /// No description provided for @paymentNumber.
  ///
  /// In en, this message translates to:
  /// **'Payment #{number}'**
  String paymentNumber(Object number);

  /// No description provided for @addAtLeastOnePartPayment.
  ///
  /// In en, this message translates to:
  /// **'Please add at least one part payment.'**
  String get addAtLeastOnePartPayment;

  /// No description provided for @selectDateForEveryPartPayment.
  ///
  /// In en, this message translates to:
  /// **'Please select a date for every part payment.'**
  String get selectDateForEveryPartPayment;

  /// No description provided for @partPaymentAmountGreaterThanZero.
  ///
  /// In en, this message translates to:
  /// **'Part-payment amount must be greater than zero.'**
  String get partPaymentAmountGreaterThanZero;

  /// No description provided for @validAmountForEveryPartPayment.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid amount for every part payment.'**
  String get validAmountForEveryPartPayment;

  /// No description provided for @duplicatePartPaymentDate.
  ///
  /// In en, this message translates to:
  /// **'Two part payments cannot have the same date.'**
  String get duplicatePartPaymentDate;

  /// No description provided for @selectLoanStartDate.
  ///
  /// In en, this message translates to:
  /// **'Please select the loan start date.'**
  String get selectLoanStartDate;

  /// No description provided for @finalSummary.
  ///
  /// In en, this message translates to:
  /// **'Final Summary'**
  String get finalSummary;

  /// No description provided for @finalPayable.
  ///
  /// In en, this message translates to:
  /// **'Final Payable'**
  String get finalPayable;

  /// No description provided for @interestPaidCannotBeNegative.
  ///
  /// In en, this message translates to:
  /// **'Interest paid cannot be negative.'**
  String get interestPaidCannotBeNegative;

  /// No description provided for @paymentHistory.
  ///
  /// In en, this message translates to:
  /// **'Payment History'**
  String get paymentHistory;

  /// No description provided for @summary.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get summary;

  /// No description provided for @totalCalculatedInterest.
  ///
  /// In en, this message translates to:
  /// **'Total Calculated Interest'**
  String get totalCalculatedInterest;

  /// No description provided for @paymentDate.
  ///
  /// In en, this message translates to:
  /// **'Payment Date'**
  String get paymentDate;

  /// No description provided for @paymentAmount.
  ///
  /// In en, this message translates to:
  /// **'Payment Amount'**
  String get paymentAmount;

  /// No description provided for @appliedToInterest.
  ///
  /// In en, this message translates to:
  /// **'Applied to Interest'**
  String get appliedToInterest;

  /// No description provided for @appliedToPrincipal.
  ///
  /// In en, this message translates to:
  /// **'Applied to Principal'**
  String get appliedToPrincipal;

  /// No description provided for @payment.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get payment;

  /// No description provided for @years.
  ///
  /// In en, this message translates to:
  /// **'years'**
  String get years;

  /// No description provided for @days.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get days;

  /// No description provided for @months.
  ///
  /// In en, this message translates to:
  /// **'months'**
  String get months;

  /// No description provided for @invalidDuration.
  ///
  /// In en, this message translates to:
  /// **'Invalid duration'**
  String get invalidDuration;

  /// No description provided for @addPartPayment.
  ///
  /// In en, this message translates to:
  /// **'Add Part Payment'**
  String get addPartPayment;

  /// No description provided for @selectLoanStartDateFirst.
  ///
  /// In en, this message translates to:
  /// **'Please select the loan start date first.'**
  String get selectLoanStartDateFirst;

  /// No description provided for @selectValidFinalCalculationDate.
  ///
  /// In en, this message translates to:
  /// **'Please select a valid final calculation date.'**
  String get selectValidFinalCalculationDate;

  /// No description provided for @enterValidPrincipalAmount.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid principal amount.'**
  String get enterValidPrincipalAmount;

  /// No description provided for @selectFinalCalculationDate.
  ///
  /// In en, this message translates to:
  /// **'Please select the final calculation date.'**
  String get selectFinalCalculationDate;

  /// No description provided for @finalDateAfterStartDate.
  ///
  /// In en, this message translates to:
  /// **'Final date must be after the start date.'**
  String get finalDateAfterStartDate;

  /// No description provided for @selectPartPaymentDate.
  ///
  /// In en, this message translates to:
  /// **'Please select the part-payment date.'**
  String get selectPartPaymentDate;

  /// No description provided for @enterValidPartPaymentAmount.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid part-payment amount.'**
  String get enterValidPartPaymentAmount;

  /// No description provided for @partPaymentAfterLoanStartDate.
  ///
  /// In en, this message translates to:
  /// **'Part-payment date must be after the loan start date.'**
  String get partPaymentAfterLoanStartDate;

  /// No description provided for @partPaymentBeforeFinalDate.
  ///
  /// In en, this message translates to:
  /// **'Part-payment date cannot be after the final date.'**
  String get partPaymentBeforeFinalDate;

  /// No description provided for @finalDateAfterLoanStartDate.
  ///
  /// In en, this message translates to:
  /// **'Final date must be after the loan start date.'**
  String get finalDateAfterLoanStartDate;

  /// No description provided for @paymentDateBeforeFinalDate.
  ///
  /// In en, this message translates to:
  /// **'Payment date cannot be after the final date.'**
  String get paymentDateBeforeFinalDate;

  /// No description provided for @selectPrincipalPaymentDate.
  ///
  /// In en, this message translates to:
  /// **'Please select the principal payment date.'**
  String get selectPrincipalPaymentDate;

  /// No description provided for @principalPaymentAfterLoanStartDate.
  ///
  /// In en, this message translates to:
  /// **'Principal payment date must be after the loan start date.'**
  String get principalPaymentAfterLoanStartDate;

  /// No description provided for @partPaymentBeforeFinalCalculationDate.
  ///
  /// In en, this message translates to:
  /// **'Part-payment date cannot be after the final calculation date.'**
  String get partPaymentBeforeFinalCalculationDate;

  /// No description provided for @deletePayment.
  ///
  /// In en, this message translates to:
  /// **'Delete payment'**
  String get deletePayment;

  /// No description provided for @clearCalculationTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear Calculation?'**
  String get clearCalculationTitle;

  /// No description provided for @clearCalculationMessage.
  ///
  /// In en, this message translates to:
  /// **'All entered data and calculation results will be removed.'**
  String get clearCalculationMessage;

  /// No description provided for @shareCalculation.
  ///
  /// In en, this message translates to:
  /// **'Share Calculation'**
  String get shareCalculation;

  /// No description provided for @shareAsText.
  ///
  /// In en, this message translates to:
  /// **'Share as Text'**
  String get shareAsText;

  /// No description provided for @exportAsPdf.
  ///
  /// In en, this message translates to:
  /// **'Export as PDF'**
  String get exportAsPdf;

  /// No description provided for @calculatedUsing.
  ///
  /// In en, this message translates to:
  /// **'Calculated using'**
  String get calculatedUsing;

  /// No description provided for @professionalInterestCalculationReport.
  ///
  /// In en, this message translates to:
  /// **'Professional Interest Calculation Report'**
  String get professionalInterestCalculationReport;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get comingSoon;

  /// No description provided for @kannada.
  ///
  /// In en, this message translates to:
  /// **'Kannada'**
  String get kannada;

  /// No description provided for @tamil.
  ///
  /// In en, this message translates to:
  /// **'Tamil'**
  String get tamil;

  /// No description provided for @euro.
  ///
  /// In en, this message translates to:
  /// **'Euro'**
  String get euro;

  /// No description provided for @singaporeDollar.
  ///
  /// In en, this message translates to:
  /// **'Singapore Dollar'**
  String get singaporeDollar;

  /// No description provided for @currencyLabel.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get currencyLabel;

  /// No description provided for @indianRupee.
  ///
  /// In en, this message translates to:
  /// **'Indian Rupee'**
  String get indianRupee;

  /// No description provided for @britishPound.
  ///
  /// In en, this message translates to:
  /// **'British Pound'**
  String get britishPound;

  /// No description provided for @australianDollar.
  ///
  /// In en, this message translates to:
  /// **'Australian Dollar'**
  String get australianDollar;

  /// No description provided for @japaneseYen.
  ///
  /// In en, this message translates to:
  /// **'Japanese Yen'**
  String get japaneseYen;

  /// No description provided for @canadianDollar.
  ///
  /// In en, this message translates to:
  /// **'Canadian Dollar'**
  String get canadianDollar;

  /// No description provided for @swissFranc.
  ///
  /// In en, this message translates to:
  /// **'Swiss Franc'**
  String get swissFranc;

  /// No description provided for @usDollar.
  ///
  /// In en, this message translates to:
  /// **'US Dollar'**
  String get usDollar;

  /// No description provided for @uaeDirham.
  ///
  /// In en, this message translates to:
  /// **'UAE Dirham'**
  String get uaeDirham;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'bn',
    'de',
    'en',
    'gu',
    'hi',
    'kn',
    'ml',
    'mr',
    'or',
    'ta',
    'te',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bn':
      return AppLocalizationsBn();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'gu':
      return AppLocalizationsGu();
    case 'hi':
      return AppLocalizationsHi();
    case 'kn':
      return AppLocalizationsKn();
    case 'ml':
      return AppLocalizationsMl();
    case 'mr':
      return AppLocalizationsMr();
    case 'or':
      return AppLocalizationsOr();
    case 'ta':
      return AppLocalizationsTa();
    case 'te':
      return AppLocalizationsTe();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
