import 'package:flutter/material.dart';

class PartPayment {
  PartPayment({
    this.date,
    TextEditingController? amountController,
  }) : amountController =
      amountController ?? TextEditingController();

  DateTime? date;
  final TextEditingController amountController;

  double get amount =>
      double.tryParse(amountController.text.trim()) ?? 0;

  void dispose() {
    amountController.dispose();
  }
}