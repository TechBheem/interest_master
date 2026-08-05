// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'ماستر الفائدة';

  @override
  String get appSubtitle => 'حاسبة الفائدة البسيطة والمركبة';

  @override
  String get language => 'اللغة';

  @override
  String get english => 'الإنجليزية';

  @override
  String get telugu => 'التيلوغوية';

  @override
  String get hindi => 'الهندية';

  @override
  String get principalAmount => 'المبلغ الأصلي';

  @override
  String get principalHint => 'مثال: 100000';

  @override
  String get interestType => 'نوع الفائدة';

  @override
  String get simpleInterest => 'فائدة بسيطة';

  @override
  String get compoundInterest => 'فائدة مركبة';

  @override
  String get interestRateFormat => 'صيغة معدل الفائدة';

  @override
  String get rupeesPerHundredPerMonth => 'الفائدة لكل 100 شهرياً';

  @override
  String get annualPercentage => 'النسبة السنوية (%)';

  @override
  String get annualInterestRate => 'معدل الفائدة السنوي';

  @override
  String get annualRateHint => 'مثال: 12';

  @override
  String get perYear => '% سنوياً';

  @override
  String get monthlyInterestPerHundred => 'الفائدة الشهرية لكل 100';

  @override
  String get monthlyRateHint => 'مثال: 1.5';

  @override
  String get monthlyRateHelp =>
      'مثال: 1.5 تعني فائدة قدرها 1.50 لكل 100 شهرياً';

  @override
  String get perHundredPerMonth => 'لكل 100 في الشهر';

  @override
  String get compoundEvery => 'تركيب الفائدة كل';

  @override
  String get everyOneYear => 'كل سنة واحدة';

  @override
  String get everyTwoYears => 'كل سنتين';

  @override
  String get everyThreeYears => 'كل 3 سنوات';

  @override
  String get everyFourYears => 'كل 4 سنوات';

  @override
  String get everyFiveYears => 'كل 5 سنوات';

  @override
  String get paymentMethod => 'طريقة الدفع';

  @override
  String get noPayment => 'بدون دفعة';

  @override
  String get partPaymentContinueLoan => 'دفعة جزئية - متابعة القرض';

  @override
  String get fullPrincipalStopInterest =>
      'سداد أصل المبلغ بالكامل - إيقاف الفائدة';

  @override
  String get loanPeriod => 'مدة القرض';

  @override
  String get loanStartDate => 'تاريخ بدء القرض';

  @override
  String get finalCalculationDate => 'تاريخ الحساب النهائي';

  @override
  String get availableDates =>
      'تاريخ البدء: من 01-01-1990 حتى اليوم؛ التاريخ النهائي: حتى 10 سنوات قادمة';

  @override
  String get chooseDate => 'اختر التاريخ';

  @override
  String get partPaymentDetails => 'تفاصيل الدفعة الجزئية';

  @override
  String get principalSettlementDetails => 'تفاصيل تسوية أصل المبلغ';

  @override
  String get partPaymentDate => 'تاريخ الدفعة الجزئية';

  @override
  String get principalPaymentDate => 'تاريخ سداد أصل المبلغ';

  @override
  String get partPaymentAmount => 'مبلغ الدفعة الجزئية';

  @override
  String get paymentAmountHint => 'مثال: 30000';

  @override
  String get partPaymentCalculation => 'طريقة حساب الدفعة الجزئية';

  @override
  String get interestFirstReducePrincipal => 'الفائدة أولاً - تخفيض أصل المبلغ';

  @override
  String get paymentWithInterestSubtract => 'خصم الدفعة مع فائدتها';

  @override
  String get interestFirstDescription =>
      'تسدد الدفعة الفائدة المتراكمة أولاً، ثم يُستخدم المبلغ المتبقي لتخفيض أصل القرض.';

  @override
  String get paymentSubtractDescription =>
      'يتم أولاً حساب الإجمالي الأصلي، ثم تُخصم الدفعة الجزئية وقيمة فائدتها من الإجمالي الأصلي.';

  @override
  String get fullPrincipalExplanation =>
      'سيُعتبر أصل المبلغ الأصلي بالكامل مسدداً في هذا التاريخ.';

  @override
  String get interestPaidSettlement => 'الفائدة المدفوعة في تاريخ التسوية';

  @override
  String get interestPaidHint => 'أدخل 0 إذا تم دفع أصل المبلغ فقط';

  @override
  String get calculateInterest => 'احسب الفائدة';

  @override
  String get clear => 'مسح';

  @override
  String get calculationResult => 'نتيجة الحساب';

  @override
  String get loanDetails => 'تفاصيل القرض';

  @override
  String get completeLoanPeriod => 'مدة القرض الكاملة';

  @override
  String get loanToSettlementPeriod => 'الفترة من القرض إلى التسوية';

  @override
  String get from => 'من';

  @override
  String get to => 'إلى';

  @override
  String get originalPrincipal => 'أصل المبلغ الأصلي';

  @override
  String get interestRate => 'معدل الفائدة';

  @override
  String get interestCalculation => 'حساب الفائدة';

  @override
  String get interestPeriod => 'فترة الفائدة';

  @override
  String get totalInterest => 'إجمالي الفائدة';

  @override
  String get principal => 'أصل المبلغ';

  @override
  String get beforePartPayment => 'قبل الدفعة الجزئية';

  @override
  String get interestBeforePaymentPeriod => 'فترة الفائدة قبل الدفع';

  @override
  String get interestBeforePayment => 'الفائدة قبل الدفع';

  @override
  String get paymentReceived => 'الدفعة المستلمة';

  @override
  String get afterPartPayment => 'بعد الدفعة الجزئية';

  @override
  String get interestAfterPaymentPeriod => 'فترة الفائدة بعد الدفع';

  @override
  String get interestAfterPayment => 'الفائدة بعد الدفع';

  @override
  String get remainingPrincipal => 'أصل المبلغ المتبقي';

  @override
  String get remainingInterest => 'الفائدة المتبقية';

  @override
  String get originalLoanCalculation => 'حساب القرض الأصلي';

  @override
  String get originalLoanGrowthPeriod => 'فترة نمو القرض الأصلي';

  @override
  String get originalLoanInterest => 'فائدة القرض الأصلي';

  @override
  String get originalTotalFinalDate => 'الإجمالي الأصلي في التاريخ النهائي';

  @override
  String get partPaymentCredit => 'رصيد الدفعة الجزئية';

  @override
  String get paymentInterestCreditPeriod => 'فترة احتساب فائدة الدفعة';

  @override
  String get interestCreditOnPayment => 'رصيد الفائدة على الدفعة';

  @override
  String get paymentValueFinalDate => 'قيمة الدفعة في التاريخ النهائي';

  @override
  String get principalSettlement => 'تسوية أصل المبلغ';

  @override
  String get interestUntilSettlementPeriod => 'فترة الفائدة حتى التسوية';

  @override
  String get settlementDate => 'تاريخ التسوية';

  @override
  String get interestUntilSettlement => 'الفائدة حتى التسوية';

  @override
  String get principalPaid => 'أصل المبلغ المدفوع';

  @override
  String get interestPaid => 'الفائدة المدفوعة';

  @override
  String get finalPayableAmount => 'المبلغ النهائي المستحق';

  @override
  String get pleaseEnterValidPrincipal => 'يرجى إدخال مبلغ أصل صالح.';

  @override
  String get pleaseSelectStartDate => 'يرجى اختيار تاريخ البدء.';

  @override
  String get pleaseSelectStartDateFirst => 'يرجى اختيار تاريخ البدء أولاً.';

  @override
  String get pleaseSelectFinalDate => 'يرجى اختيار التاريخ النهائي.';

  @override
  String get pleaseSelectPartPaymentDate => 'يرجى اختيار تاريخ الدفعة الجزئية.';

  @override
  String get pleaseEnterValidPartPayment => 'يرجى إدخال مبلغ دفعة جزئية صالح.';

  @override
  String get partPaymentDateAfterStart =>
      'يجب أن يكون تاريخ الدفعة الجزئية بعد تاريخ البدء.';

  @override
  String get paymentDateAfterFinal =>
      'لا يمكن أن يكون تاريخ الدفع بعد التاريخ النهائي.';

  @override
  String get pleaseSelectPrincipalPaymentDate =>
      'يرجى اختيار تاريخ سداد أصل المبلغ.';

  @override
  String get principalPaymentDateAfterStart =>
      'يجب أن يكون تاريخ سداد أصل المبلغ بعد تاريخ البدء.';

  @override
  String get invalidAnnualRate => 'يرجى إدخال معدل فائدة سنوي صالح.';

  @override
  String get invalidMonthlyRate => 'يرجى إدخال معدل فائدة شهري صالح.';

  @override
  String get year => 'سنة';

  @override
  String get month => 'شهر';

  @override
  String get day => 'يوم';

  @override
  String get disclaimer => 'هذه النتائج تقديرية وتعتمد على البيانات المدخلة.';

  @override
  String get deletePartPaymentTitle => 'حذف الدفعة الجزئية؟';

  @override
  String get clearCalculatorTitle => 'مسح الحاسبة؟';

  @override
  String get deletePartPaymentMessage => 'هل تريد حذف هذه الدفعة الجزئية؟';

  @override
  String get cancel => 'إلغاء';

  @override
  String get delete => 'حذف';

  @override
  String get amount => 'المبلغ';

  @override
  String paymentNumber(Object number) {
    return 'الدفعة رقم';
  }

  @override
  String get addAtLeastOnePartPayment =>
      'يرجى إضافة دفعة جزئية واحدة على الأقل.';

  @override
  String get selectDateForEveryPartPayment =>
      'يرجى اختيار تاريخ لكل دفعة جزئية.';

  @override
  String get partPaymentAmountGreaterThanZero =>
      'يجب أن يكون مبلغ الدفعة الجزئية أكبر من صفر.';

  @override
  String get validAmountForEveryPartPayment =>
      'يرجى إدخال مبلغ صالح لكل دفعة جزئية.';

  @override
  String get duplicatePartPaymentDate =>
      'لا يمكن أن يكون لدفعتين جزئيتين التاريخ نفسه.';

  @override
  String get selectLoanStartDate => 'يرجى اختيار تاريخ بدء القرض.';

  @override
  String get finalSummary => 'الملخص النهائي';

  @override
  String get finalPayable => 'المبلغ النهائي المستحق';

  @override
  String get interestPaidCannotBeNegative =>
      'لا يمكن أن تكون الفائدة المدفوعة سالبة.';

  @override
  String get paymentHistory => 'سجل الدفعات';

  @override
  String get summary => 'الملخص';

  @override
  String get totalCalculatedInterest => 'إجمالي الفائدة المحسوبة';

  @override
  String get paymentDate => 'تاريخ الدفع';

  @override
  String get paymentAmount => 'مبلغ الدفع';

  @override
  String get appliedToInterest => 'المطبق على الفائدة';

  @override
  String get appliedToPrincipal => 'المطبق على أصل المبلغ';

  @override
  String get payment => 'دفعة';

  @override
  String get years => 'سنوات';

  @override
  String get days => 'أيام';

  @override
  String get months => 'أشهر';

  @override
  String get invalidDuration => 'مدة غير صالحة';

  @override
  String get addPartPayment => 'إضافة دفعة جزئية';

  @override
  String get selectLoanStartDateFirst => 'يرجى اختيار تاريخ بدء القرض أولاً.';

  @override
  String get selectValidFinalCalculationDate =>
      'يرجى اختيار تاريخ حساب نهائي صالح.';

  @override
  String get enterValidPrincipalAmount => 'يرجى إدخال مبلغ أصل صالح.';

  @override
  String get selectFinalCalculationDate => 'يرجى اختيار تاريخ الحساب النهائي.';

  @override
  String get finalDateAfterStartDate =>
      'يجب أن يكون التاريخ النهائي بعد تاريخ البدء.';

  @override
  String get selectPartPaymentDate => 'يرجى اختيار تاريخ الدفعة الجزئية.';

  @override
  String get enterValidPartPaymentAmount => 'يرجى إدخال مبلغ دفعة جزئية صالح.';

  @override
  String get partPaymentAfterLoanStartDate =>
      'يجب أن يكون تاريخ الدفعة الجزئية بعد تاريخ بدء القرض.';

  @override
  String get partPaymentBeforeFinalDate =>
      'لا يمكن أن يكون تاريخ الدفعة الجزئية بعد التاريخ النهائي.';

  @override
  String get finalDateAfterLoanStartDate =>
      'يجب أن يكون التاريخ النهائي بعد تاريخ بدء القرض.';

  @override
  String get paymentDateBeforeFinalDate =>
      'لا يمكن أن يكون تاريخ الدفع بعد التاريخ النهائي.';

  @override
  String get selectPrincipalPaymentDate => 'يرجى اختيار تاريخ سداد أصل المبلغ.';

  @override
  String get principalPaymentAfterLoanStartDate =>
      'يجب أن يكون تاريخ سداد أصل المبلغ بعد تاريخ بدء القرض.';

  @override
  String get partPaymentBeforeFinalCalculationDate =>
      'لا يمكن أن يكون تاريخ الدفعة الجزئية بعد تاريخ الحساب النهائي.';

  @override
  String get deletePayment => 'حذف الدفعة';

  @override
  String get clearCalculationTitle => 'مسح الحساب؟';

  @override
  String get clearCalculationMessage =>
      'سيتم حذف جميع البيانات المدخلة ونتائج الحساب.';

  @override
  String get shareCalculation => 'مشاركة الحساب';

  @override
  String get shareAsText => 'مشاركة كنص';

  @override
  String get exportAsPdf => 'تصدير بصيغة PDF';

  @override
  String get calculatedUsing => 'تم الحساب باستخدام';

  @override
  String get professionalInterestCalculationReport =>
      'تقرير احترافي لحساب الفائدة';

  @override
  String get comingSoon => 'قريباً';

  @override
  String get kannada => 'الكنادية';

  @override
  String get tamil => 'التاميلية';

  @override
  String get euro => 'اليورو';

  @override
  String get singaporeDollar => 'الدولار السنغافوري';

  @override
  String get currencyLabel => 'العملة';

  @override
  String get indianRupee => 'الروبية الهندية';

  @override
  String get britishPound => 'الجنيه الإسترليني';

  @override
  String get australianDollar => 'الدولار الأسترالي';

  @override
  String get japaneseYen => 'الين الياباني';

  @override
  String get canadianDollar => 'الدولار الكندي';

  @override
  String get swissFranc => 'الفرنك السويسري';

  @override
  String get usDollar => 'الدولار الأمريكي';

  @override
  String get uaeDirham => 'الدرهم الإماراتي';
}
