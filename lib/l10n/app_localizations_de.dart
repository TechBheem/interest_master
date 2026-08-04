// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Interest Master';

  @override
  String get appSubtitle => 'Rechner für einfache und zusammengesetzte Zinsen';

  @override
  String get language => 'Sprache';

  @override
  String get english => 'Englisch';

  @override
  String get telugu => 'Telugu';

  @override
  String get hindi => 'Hindi';

  @override
  String get principalAmount => 'Kapitalbetrag';

  @override
  String get principalHint => 'Beispiel: 100000';

  @override
  String get interestType => 'Zinsart';

  @override
  String get simpleInterest => 'Einfache Zinsen';

  @override
  String get compoundInterest => 'Zinseszins';

  @override
  String get interestRateFormat => 'Zinsformat';

  @override
  String get rupeesPerHundredPerMonth => '₹ pro ₹100 und Monat';

  @override
  String get annualPercentage => 'Jährlicher Prozentsatz (%)';

  @override
  String get annualInterestRate => 'Jährlicher Zinssatz';

  @override
  String get annualRateHint => 'Beispiel: 12';

  @override
  String get perYear => '% pro Jahr';

  @override
  String get monthlyInterestPerHundred => 'Monatlicher Zins pro ₹100';

  @override
  String get monthlyRateHint => 'Beispiel: 1,5';

  @override
  String get monthlyRateHelp =>
      'Beispiel: 1,5 bedeutet ₹1,50 pro ₹100 und Monat';

  @override
  String get perHundredPerMonth => 'pro ₹100/Monat';

  @override
  String get compoundEvery => 'Zinseszins alle';

  @override
  String get everyOneYear => 'Jedes 1 Jahr';

  @override
  String get everyTwoYears => 'Alle 2 Jahre';

  @override
  String get everyThreeYears => 'Alle 3 Jahre';

  @override
  String get everyFourYears => 'Alle 4 Jahre';

  @override
  String get everyFiveYears => 'Alle 5 Jahre';

  @override
  String get paymentMethod => 'Zahlungsmethode';

  @override
  String get noPayment => 'Keine Zahlung';

  @override
  String get partPaymentContinueLoan => 'Teilzahlung – Darlehen fortsetzen';

  @override
  String get fullPrincipalStopInterest =>
      'Vollständige Tilgung – Zinsen stoppen';

  @override
  String get loanPeriod => 'Darlehenszeitraum';

  @override
  String get loanStartDate => 'Darlehensbeginn';

  @override
  String get finalCalculationDate => 'Enddatum der Berechnung';

  @override
  String get availableDates =>
      'Startdatum: 01-01-1990 bis heute; Enddatum: bis zu 10 Jahre im Voraus';

  @override
  String get chooseDate => 'Datum auswählen';

  @override
  String get partPaymentDetails => 'Details zur Teilzahlung';

  @override
  String get principalSettlementDetails => 'Details zur Tilgung';

  @override
  String get partPaymentDate => 'Datum der Teilzahlung';

  @override
  String get principalPaymentDate => 'Datum der Kapitalzahlung';

  @override
  String get partPaymentAmount => 'Teilzahlungsbetrag';

  @override
  String get paymentAmountHint => 'Beispiel: 30000';

  @override
  String get partPaymentCalculation => 'Berechnung der Teilzahlung';

  @override
  String get interestFirstReducePrincipal =>
      'Zuerst Zinsen – dann Kapital reduzieren';

  @override
  String get paymentWithInterestSubtract => 'Zahlung mit Zinsen – abziehen';

  @override
  String get interestFirstDescription =>
      'Die Zahlung begleicht zuerst die aufgelaufenen Zinsen. Der verbleibende Betrag reduziert das Kapital.';

  @override
  String get paymentSubtractDescription =>
      'Zuerst wird der ursprüngliche Gesamtbetrag berechnet. Danach werden die Teilzahlung und ihr Zinswert vom ursprünglichen Gesamtbetrag abgezogen.';

  @override
  String get fullPrincipalExplanation =>
      'Das gesamte ursprüngliche Kapital gilt an diesem Datum als bezahlt.';

  @override
  String get interestPaidSettlement => 'Am Tilgungstag gezahlte Zinsen';

  @override
  String get interestPaidHint =>
      '0 eingeben, wenn nur das Kapital gezahlt wurde';

  @override
  String get calculateInterest => 'Zinsen berechnen';

  @override
  String get clear => 'Löschen';

  @override
  String get calculationResult => 'Berechnungsergebnis';

  @override
  String get loanDetails => 'Darlehensdetails';

  @override
  String get completeLoanPeriod => 'Gesamter Darlehenszeitraum';

  @override
  String get loanToSettlementPeriod => 'Zeitraum vom Darlehen bis zur Tilgung';

  @override
  String get from => 'Von';

  @override
  String get to => 'Bis';

  @override
  String get originalPrincipal => 'Ursprüngliches Kapital';

  @override
  String get interestRate => 'Zinssatz';

  @override
  String get interestCalculation => 'Zinsberechnung';

  @override
  String get interestPeriod => 'Zinszeitraum';

  @override
  String get totalInterest => 'Gesamtzinsen';

  @override
  String get principal => 'Kapital';

  @override
  String get beforePartPayment => 'Vor der Teilzahlung';

  @override
  String get interestBeforePaymentPeriod => 'Zinszeitraum vor der Zahlung';

  @override
  String get interestBeforePayment => 'Zinsen vor der Zahlung';

  @override
  String get paymentReceived => 'Erhaltene Zahlung';

  @override
  String get afterPartPayment => 'Nach der Teilzahlung';

  @override
  String get interestAfterPaymentPeriod => 'Zinszeitraum nach der Zahlung';

  @override
  String get interestAfterPayment => 'Zinsen nach der Zahlung';

  @override
  String get remainingPrincipal => 'Verbleibendes Kapital';

  @override
  String get remainingInterest => 'Verbleibende Zinsen';

  @override
  String get originalLoanCalculation => 'Ursprüngliche Darlehensberechnung';

  @override
  String get originalLoanGrowthPeriod =>
      'Wachstumszeitraum des ursprünglichen Darlehens';

  @override
  String get originalLoanInterest => 'Zinsen des ursprünglichen Darlehens';

  @override
  String get originalTotalFinalDate =>
      'Ursprünglicher Gesamtbetrag am Enddatum';

  @override
  String get partPaymentCredit => 'Gutschrift der Teilzahlung';

  @override
  String get paymentInterestCreditPeriod =>
      'Zinsgutschriftzeitraum der Zahlung';

  @override
  String get interestCreditOnPayment => 'Zinsgutschrift auf die Zahlung';

  @override
  String get paymentValueFinalDate => 'Wert der Zahlung am Enddatum';

  @override
  String get principalSettlement => 'Kapitaltilgung';

  @override
  String get interestUntilSettlementPeriod => 'Zinszeitraum bis zur Tilgung';

  @override
  String get settlementDate => 'Tilgungsdatum';

  @override
  String get interestUntilSettlement => 'Zinsen bis zur Tilgung';

  @override
  String get principalPaid => 'Gezahltes Kapital';

  @override
  String get interestPaid => 'Gezahlte Zinsen';

  @override
  String get finalPayableAmount => 'Endgültiger Zahlbetrag';

  @override
  String get pleaseEnterValidPrincipal =>
      'Bitte geben Sie einen gültigen Kapitalbetrag ein.';

  @override
  String get pleaseSelectStartDate =>
      'Bitte wählen Sie das Startdatum des Darlehens.';

  @override
  String get pleaseSelectStartDateFirst =>
      'Bitte wählen Sie zuerst das Startdatum des Darlehens.';

  @override
  String get pleaseSelectFinalDate =>
      'Bitte wählen Sie das Enddatum der Berechnung.';

  @override
  String get pleaseSelectPartPaymentDate =>
      'Bitte wählen Sie das Datum der Teilzahlung.';

  @override
  String get pleaseEnterValidPartPayment =>
      'Bitte geben Sie einen gültigen Teilzahlungsbetrag ein.';

  @override
  String get partPaymentDateAfterStart =>
      'Das Datum der Teilzahlung muss nach dem Darlehensbeginn liegen.';

  @override
  String get paymentDateAfterFinal =>
      'Das Datum der Teilzahlung darf nicht nach dem Enddatum liegen.';

  @override
  String get pleaseSelectPrincipalPaymentDate =>
      'Bitte wählen Sie das Datum der Kapitalzahlung.';

  @override
  String get principalPaymentDateAfterStart =>
      'Das Datum der Kapitalzahlung muss nach dem Darlehensbeginn liegen.';

  @override
  String get invalidAnnualRate =>
      'Bitte geben Sie einen gültigen jährlichen Zinssatz ein.';

  @override
  String get invalidMonthlyRate =>
      'Bitte geben Sie einen gültigen monatlichen Zinssatz ein.';

  @override
  String get year => 'Jahr';

  @override
  String get month => 'Monat';

  @override
  String get day => 'Tag';

  @override
  String get disclaimer =>
      'Hinweis: Die Ergebnisse sind Schätzungen auf Grundlage der gewählten Berechnungsmethode. Bitte prüfen Sie die Beträge anhand Ihres Darlehensvertrags.';

  @override
  String get deletePartPaymentTitle => 'Teilzahlung löschen?';

  @override
  String get clearCalculatorTitle => 'Rechner zurücksetzen?';

  @override
  String get deletePartPaymentMessage => 'Diese Zahlung wird entfernt.';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get delete => 'Löschen';

  @override
  String get amount => 'Betrag';

  @override
  String paymentNumber(Object number) {
    return 'Zahlung #$number';
  }

  @override
  String get addAtLeastOnePartPayment =>
      'Bitte fügen Sie mindestens eine Teilzahlung hinzu.';

  @override
  String get selectDateForEveryPartPayment =>
      'Bitte wählen Sie für jede Teilzahlung ein Datum.';

  @override
  String get partPaymentAmountGreaterThanZero =>
      'Der Teilzahlungsbetrag muss größer als null sein.';

  @override
  String get validAmountForEveryPartPayment =>
      'Bitte geben Sie für jede Teilzahlung einen gültigen Betrag ein.';

  @override
  String get duplicatePartPaymentDate =>
      'Zwei Teilzahlungen dürfen nicht dasselbe Datum haben.';

  @override
  String get selectLoanStartDate =>
      'Bitte wählen Sie das Startdatum des Darlehens.';

  @override
  String get finalSummary => 'Abschließende Übersicht';

  @override
  String get finalPayable => 'Endgültiger Zahlbetrag';

  @override
  String get interestPaidCannotBeNegative =>
      'Gezahlte Zinsen dürfen nicht negativ sein.';

  @override
  String get paymentHistory => 'Zahlungsverlauf';

  @override
  String get summary => 'Übersicht';

  @override
  String get totalCalculatedInterest => 'Gesamte berechnete Zinsen';

  @override
  String get paymentDate => 'Zahlungsdatum';

  @override
  String get paymentAmount => 'Zahlungsbetrag';

  @override
  String get appliedToInterest => 'Auf Zinsen angerechnet';

  @override
  String get appliedToPrincipal => 'Auf Kapital angerechnet';

  @override
  String get payment => 'Zahlung';

  @override
  String get years => 'Jahre';

  @override
  String get days => 'Tage';

  @override
  String get months => 'Monate';

  @override
  String get invalidDuration => 'Ungültiger Zeitraum';

  @override
  String get addPartPayment => 'Teilzahlung hinzufügen';

  @override
  String get selectLoanStartDateFirst =>
      'Bitte wählen Sie zuerst das Startdatum des Darlehens.';

  @override
  String get selectValidFinalCalculationDate =>
      'Bitte wählen Sie ein gültiges Enddatum der Berechnung.';

  @override
  String get enterValidPrincipalAmount =>
      'Bitte geben Sie einen gültigen Kapitalbetrag ein.';

  @override
  String get selectFinalCalculationDate =>
      'Bitte wählen Sie das Enddatum der Berechnung.';

  @override
  String get finalDateAfterStartDate =>
      'Das Enddatum muss nach dem Startdatum liegen.';

  @override
  String get selectPartPaymentDate =>
      'Bitte wählen Sie das Datum der Teilzahlung.';

  @override
  String get enterValidPartPaymentAmount =>
      'Bitte geben Sie einen gültigen Teilzahlungsbetrag ein.';

  @override
  String get partPaymentAfterLoanStartDate =>
      'Das Datum der Teilzahlung muss nach dem Darlehensbeginn liegen.';

  @override
  String get partPaymentBeforeFinalDate =>
      'Das Datum der Teilzahlung darf nicht nach dem Enddatum liegen.';

  @override
  String get finalDateAfterLoanStartDate =>
      'Das Enddatum muss nach dem Darlehensbeginn liegen.';

  @override
  String get paymentDateBeforeFinalDate =>
      'Das Zahlungsdatum darf nicht nach dem Enddatum liegen.';

  @override
  String get selectPrincipalPaymentDate =>
      'Bitte wählen Sie das Datum der Kapitalzahlung.';

  @override
  String get principalPaymentAfterLoanStartDate =>
      'Das Datum der Kapitalzahlung muss nach dem Darlehensbeginn liegen.';

  @override
  String get partPaymentBeforeFinalCalculationDate =>
      'Das Datum der Teilzahlung darf nicht nach dem Enddatum der Berechnung liegen.';

  @override
  String get deletePayment => 'Zahlung löschen';

  @override
  String get clearCalculationTitle => 'Berechnung löschen?';

  @override
  String get clearCalculationMessage =>
      'Alle eingegebenen Daten und Berechnungsergebnisse werden entfernt.';

  @override
  String get shareCalculation => 'Berechnung teilen';

  @override
  String get shareAsText => 'Als Text teilen';

  @override
  String get exportAsPdf => 'Als PDF exportieren';

  @override
  String get calculatedUsing => 'Berechnet mit';

  @override
  String get professionalInterestCalculationReport =>
      'Professioneller Zinsberechnungsbericht';

  @override
  String get comingSoon => 'Demnächst verfügbar';

  @override
  String get kannada => 'Kannada';

  @override
  String get tamil => 'Tamil';

  @override
  String get euro => 'Euro';

  @override
  String get singaporeDollar => 'Singapur-Dollar';

  @override
  String get currencyLabel => 'Währung';

  @override
  String get indianRupee => 'Indische Rupie';

  @override
  String get britishPound => 'Britisches Pfund';

  @override
  String get australianDollar => 'Australischer Dollar';

  @override
  String get japaneseYen => 'Japanischer Yen';

  @override
  String get canadianDollar => 'Kanadischer Dollar';

  @override
  String get swissFranc => 'Schweizer Franken';

  @override
  String get usDollar => 'US-Dollar';

  @override
  String get uaeDirham => 'VAE-Dirham';
}
