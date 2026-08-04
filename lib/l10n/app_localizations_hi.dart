// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'इंटरेस्ट मास्टर';

  @override
  String get appSubtitle => 'साधारण और चक्रवृद्धि ब्याज कैलकुलेटर';

  @override
  String get language => 'भाषा';

  @override
  String get english => 'अंग्रेज़ी';

  @override
  String get telugu => 'तेलुगु';

  @override
  String get hindi => 'हिन्दी';

  @override
  String get principalAmount => 'मूलधन राशि';

  @override
  String get principalHint => 'उदाहरण: 100000';

  @override
  String get interestType => 'ब्याज का प्रकार';

  @override
  String get simpleInterest => 'साधारण ब्याज';

  @override
  String get compoundInterest => 'चक्रवृद्धि ब्याज';

  @override
  String get interestRateFormat => 'ब्याज दर का प्रारूप';

  @override
  String get rupeesPerHundredPerMonth => 'प्रति ₹100 प्रति माह ₹';

  @override
  String get annualPercentage => 'वार्षिक प्रतिशत (%)';

  @override
  String get annualInterestRate => 'वार्षिक ब्याज दर';

  @override
  String get annualRateHint => 'उदाहरण: 12';

  @override
  String get perYear => '% प्रति वर्ष';

  @override
  String get monthlyInterestPerHundred => 'प्रति ₹100 मासिक ब्याज';

  @override
  String get monthlyRateHint => 'उदाहरण: 1.5';

  @override
  String get monthlyRateHelp =>
      'उदाहरण: 1.5 का अर्थ है प्रति ₹100 प्रति माह ₹1.50';

  @override
  String get perHundredPerMonth => 'प्रति ₹100/माह';

  @override
  String get compoundEvery => 'चक्रवृद्धि अवधि';

  @override
  String get everyOneYear => 'हर 1 वर्ष';

  @override
  String get everyTwoYears => 'हर 2 वर्ष';

  @override
  String get everyThreeYears => 'हर 3 वर्ष';

  @override
  String get everyFourYears => 'हर 4 वर्ष';

  @override
  String get everyFiveYears => 'हर 5 वर्ष';

  @override
  String get paymentMethod => 'भुगतान का तरीका';

  @override
  String get noPayment => 'कोई भुगतान नहीं';

  @override
  String get partPaymentContinueLoan => 'आंशिक भुगतान - ऋण जारी रखें';

  @override
  String get fullPrincipalStopInterest => 'पूरा मूलधन भुगतान - ब्याज रोकें';

  @override
  String get loanPeriod => 'ऋण अवधि';

  @override
  String get loanStartDate => 'ऋण प्रारंभ तिथि';

  @override
  String get finalCalculationDate => 'अंतिम गणना तिथि';

  @override
  String get availableDates => 'उपलब्ध तिथियाँ: 01-01-1990 से आज तक';

  @override
  String get chooseDate => 'तिथि चुनें';

  @override
  String get partPaymentDetails => 'आंशिक भुगतान विवरण';

  @override
  String get principalSettlementDetails => 'मूलधन निपटान विवरण';

  @override
  String get partPaymentDate => 'आंशिक भुगतान तिथि';

  @override
  String get principalPaymentDate => 'मूलधन भुगतान तिथि';

  @override
  String get partPaymentAmount => 'आंशिक भुगतान राशि';

  @override
  String get paymentAmountHint => 'उदाहरण: 30000';

  @override
  String get partPaymentCalculation => 'आंशिक भुगतान गणना';

  @override
  String get interestFirstReducePrincipal => 'पहले ब्याज - फिर मूलधन कम करें';

  @override
  String get paymentWithInterestSubtract =>
      'भुगतान में ब्याज जोड़कर - कुल से घटाएँ';

  @override
  String get interestFirstDescription =>
      'भुगतान पहले उस तिथि तक जमा ब्याज को चुकाता है। शेष राशि मूलधन को कम करती है।';

  @override
  String get paymentSubtractDescription =>
      'पहले पूरे ऋण की अंतिम राशि की गणना की जाती है। फिर आंशिक भुगतान और उसके ब्याज मूल्य को कुल राशि से घटाया जाता है।';

  @override
  String get fullPrincipalExplanation =>
      'इस तिथि पर पूरा मूल मूलधन भुगतान किया हुआ माना जाएगा।';

  @override
  String get interestPaidSettlement => 'निपटान तिथि पर भुगतान किया गया ब्याज';

  @override
  String get interestPaidHint => 'केवल मूलधन चुकाया हो तो 0 दर्ज करें';

  @override
  String get calculateInterest => 'ब्याज की गणना करें';

  @override
  String get clear => 'साफ करें';

  @override
  String get calculationResult => 'गणना परिणाम';

  @override
  String get loanDetails => 'ऋण विवरण';

  @override
  String get completeLoanPeriod => 'पूरी ऋण अवधि';

  @override
  String get loanToSettlementPeriod => 'ऋण से निपटान तक की अवधि';

  @override
  String get from => 'से';

  @override
  String get to => 'तक';

  @override
  String get originalPrincipal => 'प्रारंभिक मूलधन';

  @override
  String get interestRate => 'ब्याज दर';

  @override
  String get interestCalculation => 'ब्याज गणना';

  @override
  String get interestPeriod => 'ब्याज अवधि';

  @override
  String get totalInterest => 'कुल ब्याज';

  @override
  String get principal => 'मूलधन';

  @override
  String get beforePartPayment => 'आंशिक भुगतान से पहले';

  @override
  String get interestBeforePaymentPeriod => 'भुगतान से पहले ब्याज अवधि';

  @override
  String get interestBeforePayment => 'भुगतान से पहले ब्याज';

  @override
  String get paymentReceived => 'प्राप्त भुगतान';

  @override
  String get afterPartPayment => 'आंशिक भुगतान के बाद';

  @override
  String get interestAfterPaymentPeriod => 'भुगतान के बाद ब्याज अवधि';

  @override
  String get interestAfterPayment => 'भुगतान के बाद ब्याज';

  @override
  String get remainingPrincipal => 'शेष मूलधन';

  @override
  String get remainingInterest => 'शेष ब्याज';

  @override
  String get originalLoanCalculation => 'मूल ऋण गणना';

  @override
  String get originalLoanGrowthPeriod => 'मूल ऋण वृद्धि अवधि';

  @override
  String get originalLoanInterest => 'मूल ऋण ब्याज';

  @override
  String get originalTotalFinalDate => 'अंतिम तिथि पर मूल कुल राशि';

  @override
  String get partPaymentCredit => 'आंशिक भुगतान क्रेडिट';

  @override
  String get paymentInterestCreditPeriod => 'भुगतान ब्याज क्रेडिट अवधि';

  @override
  String get interestCreditOnPayment => 'भुगतान पर ब्याज क्रेडिट';

  @override
  String get paymentValueFinalDate => 'अंतिम तिथि पर भुगतान मूल्य';

  @override
  String get principalSettlement => 'मूलधन निपटान';

  @override
  String get interestUntilSettlementPeriod => 'निपटान तिथि तक ब्याज अवधि';

  @override
  String get settlementDate => 'निपटान तिथि';

  @override
  String get interestUntilSettlement => 'निपटान तक ब्याज';

  @override
  String get principalPaid => 'भुगतान किया गया मूलधन';

  @override
  String get interestPaid => 'भुगतान किया गया ब्याज';

  @override
  String get finalPayableAmount => 'अंतिम देय राशि';

  @override
  String get pleaseEnterValidPrincipal => 'कृपया मान्य मूलधन राशि दर्ज करें।';

  @override
  String get pleaseSelectStartDate => 'कृपया ऋण प्रारंभ तिथि चुनें।';

  @override
  String get pleaseSelectStartDateFirst => 'कृपया पहले ऋण प्रारंभ तिथि चुनें।';

  @override
  String get pleaseSelectFinalDate => 'कृपया अंतिम गणना तिथि चुनें।';

  @override
  String get pleaseSelectPartPaymentDate => 'कृपया आंशिक भुगतान तिथि चुनें।';

  @override
  String get pleaseEnterValidPartPayment =>
      'कृपया मान्य आंशिक भुगतान राशि दर्ज करें।';

  @override
  String get partPaymentDateAfterStart =>
      'आंशिक भुगतान तिथि ऋण प्रारंभ तिथि के बाद होनी चाहिए।';

  @override
  String get paymentDateAfterFinal =>
      'आंशिक भुगतान तिथि अंतिम तिथि के बाद नहीं हो सकती।';

  @override
  String get pleaseSelectPrincipalPaymentDate =>
      'कृपया मूलधन भुगतान तिथि चुनें।';

  @override
  String get principalPaymentDateAfterStart =>
      'मूलधन भुगतान तिथि ऋण प्रारंभ तिथि के बाद होनी चाहिए।';

  @override
  String get invalidAnnualRate => 'कृपया मान्य वार्षिक ब्याज दर दर्ज करें।';

  @override
  String get invalidMonthlyRate => 'कृपया मान्य मासिक ब्याज दर दर्ज करें।';

  @override
  String get year => 'वर्ष';

  @override
  String get month => 'महीना';

  @override
  String get day => 'दिन';

  @override
  String get disclaimer =>
      'अस्वीकरण: परिणाम चुनी गई गणना विधि पर आधारित अनुमान हैं। कृपया अपनी ऋण शर्तों के अनुसार राशि की पुष्टि करें।';

  @override
  String get deletePartPaymentTitle => 'क्या पार्ट पेमेंट हटाना चाहते हैं?';

  @override
  String get clearCalculatorTitle => 'क्या कैलकुलेटर साफ़ करना चाहते हैं?';

  @override
  String get deletePartPaymentMessage => 'यह पार्ट पेमेंट हटा दी जाएगी।';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get delete => 'हटाएँ';

  @override
  String get amount => 'राशि';

  @override
  String paymentNumber(Object number) {
    return 'भुगतान #$number';
  }

  @override
  String get addAtLeastOnePartPayment =>
      'कृपया कम से कम एक पार्ट पेमेंट जोड़ें।';

  @override
  String get selectDateForEveryPartPayment =>
      'कृपया प्रत्येक पार्ट पेमेंट के लिए एक तारीख चुनें।';

  @override
  String get partPaymentAmountGreaterThanZero =>
      'पार्ट पेमेंट की राशि शून्य से अधिक होनी चाहिए।';

  @override
  String get validAmountForEveryPartPayment =>
      'कृपया प्रत्येक पार्ट पेमेंट के लिए एक वैध राशि दर्ज करें।';

  @override
  String get duplicatePartPaymentDate =>
      'दो पार्ट पेमेंट की तारीख एक जैसी नहीं हो सकती।';

  @override
  String get selectLoanStartDate => 'कृपया ऋण की प्रारंभ तिथि चुनें।';

  @override
  String get finalSummary => 'अंतिम सारांश';

  @override
  String get finalPayable => 'अंतिम देय राशि';

  @override
  String get interestPaidCannotBeNegative =>
      'भुगतान किया गया ब्याज ऋणात्मक नहीं हो सकता।';

  @override
  String get paymentHistory => 'भुगतान इतिहास';

  @override
  String get summary => 'सारांश';

  @override
  String get totalCalculatedInterest => 'कुल गणना किया गया ब्याज';

  @override
  String get paymentDate => 'भुगतान तिथि';

  @override
  String get paymentAmount => 'भुगतान राशि';

  @override
  String get appliedToInterest => 'ब्याज में समायोजित';

  @override
  String get appliedToPrincipal => 'मूलधन में समायोजित';

  @override
  String get payment => 'भुगतान';

  @override
  String get years => 'वर्ष';

  @override
  String get days => 'दिन';

  @override
  String get months => 'महीने';

  @override
  String get invalidDuration => 'अमान्य अवधि';

  @override
  String get addPartPayment => 'पार्ट पेमेंट जोड़ें';

  @override
  String get selectLoanStartDateFirst => 'कृपया पहले ऋण की प्रारंभ तिथि चुनें।';

  @override
  String get selectValidFinalCalculationDate =>
      'कृपया एक मान्य अंतिम गणना तिथि चुनें।';

  @override
  String get enterValidPrincipalAmount =>
      'कृपया एक मान्य मूलधन राशि दर्ज करें।';

  @override
  String get selectFinalCalculationDate => 'कृपया अंतिम गणना तिथि चुनें।';

  @override
  String get finalDateAfterStartDate =>
      'अंतिम तिथि प्रारंभ तिथि के बाद होनी चाहिए।';

  @override
  String get selectPartPaymentDate => 'कृपया पार्ट पेमेंट की तारीख चुनें।';

  @override
  String get enterValidPartPaymentAmount =>
      'कृपया एक मान्य पार्ट पेमेंट राशि दर्ज करें।';

  @override
  String get partPaymentAfterLoanStartDate =>
      'पार्ट पेमेंट की तारीख ऋण की प्रारंभ तिथि के बाद होनी चाहिए।';

  @override
  String get partPaymentBeforeFinalDate =>
      'पार्ट पेमेंट की तारीख अंतिम तिथि के बाद नहीं हो सकती।';

  @override
  String get finalDateAfterLoanStartDate =>
      'अंतिम तिथि ऋण की प्रारंभ तिथि के बाद होनी चाहिए।';

  @override
  String get paymentDateBeforeFinalDate =>
      'भुगतान की तारीख अंतिम तिथि के बाद नहीं हो सकती।';

  @override
  String get selectPrincipalPaymentDate => 'कृपया मूलधन भुगतान की तारीख चुनें।';

  @override
  String get principalPaymentAfterLoanStartDate =>
      'मूलधन भुगतान की तारीख ऋण की प्रारंभ तिथि के बाद होनी चाहिए।';

  @override
  String get partPaymentBeforeFinalCalculationDate =>
      'पार्ट पेमेंट की तारीख अंतिम गणना तिथि के बाद नहीं हो सकती।';

  @override
  String get deletePayment => 'भुगतान हटाएँ';

  @override
  String get clearCalculationTitle => 'गणना साफ़ करें?';

  @override
  String get clearCalculationMessage =>
      'दर्ज किया गया सारा डेटा और गणना परिणाम हटा दिए जाएँगे।';

  @override
  String get shareCalculation => 'गणना साझा करें';

  @override
  String get shareAsText => 'टेक्स्ट के रूप में साझा करें';

  @override
  String get exportAsPdf => 'PDF के रूप में निर्यात करें';

  @override
  String get calculatedUsing => 'इसका उपयोग करके गणना की गई';

  @override
  String get professionalInterestCalculationReport =>
      'व्यावसायिक ब्याज गणना रिपोर्ट';

  @override
  String get comingSoon => 'जल्द उपलब्ध होगा';

  @override
  String get kannada => 'कन्नड़';

  @override
  String get tamil => 'तमिल';

  @override
  String get euro => 'यूरो';

  @override
  String get singaporeDollar => 'सिंगापुर डॉलर';

  @override
  String get currencyLabel => 'मुद्रा';

  @override
  String get indianRupee => 'भारतीय रुपया';

  @override
  String get britishPound => 'ब्रिटिश पाउंड';

  @override
  String get australianDollar => 'ऑस्ट्रेलियाई डॉलर';

  @override
  String get japaneseYen => 'जापानी येन';

  @override
  String get canadianDollar => 'कनाडाई डॉलर';

  @override
  String get swissFranc => 'स्विस फ़्रैंक';

  @override
  String get usDollar => 'अमेरिकी डॉलर';

  @override
  String get uaeDirham => 'यूएई दिरहम';
}
