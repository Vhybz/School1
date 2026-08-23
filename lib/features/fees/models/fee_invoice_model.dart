import 'package:flutter/material.dart';

enum PaymentMethod {
  mtnMoMo(name: 'MTN Mobile Money', code: 'MTN', color: Color(0xFFFFCC00), textColor: Color(0xFF000000)),
  telecelCash(name: 'Telecel Cash', code: 'TELECEL', color: Color(0xFFE60000), textColor: Color(0xFFFFFFFF)),
  atMoney(name: 'AT Money', code: 'AT', color: Color(0xFF005696), textColor: Color(0xFFFFFFFF));

  final String name;
  final String code;
  final Color color;
  final Color textColor;
  const PaymentMethod({required this.name, required this.code, required this.color, required this.textColor});
}

class FeeItem {
  final String title;
  final double amount;
  final String category;

  const FeeItem({
    required this.title,
    required this.amount,
    required this.category,
  });
}

class FeeInvoice {
  final String id;
  final String invoiceNumber;
  final String studentName;
  final String studentClass;
  final String studentId;
  final String term;
  final String academicYear;
  final double totalAmount;
  final double amountPaid;
  final double outstandingAmount;
  final String dueDate;
  final String issueDate;
  final bool isPaid;
  final List<FeeItem> items;
  final String? receiptNumber;
  final String? transactionRef;
  final String? paymentDate;
  final PaymentMethod? paymentMethod;

  const FeeInvoice({
    required this.id,
    required this.invoiceNumber,
    required this.studentName,
    required this.studentClass,
    required this.studentId,
    required this.term,
    required this.academicYear,
    required this.totalAmount,
    required this.amountPaid,
    required this.outstandingAmount,
    required this.dueDate,
    required this.issueDate,
    required this.isPaid,
    required this.items,
    this.receiptNumber,
    this.transactionRef,
    this.paymentDate,
    this.paymentMethod,
  });

  FeeInvoice copyWith({
    String? id,
    String? invoiceNumber,
    String? studentName,
    String? studentClass,
    String? studentId,
    String? term,
    String? academicYear,
    double? totalAmount,
    double? amountPaid,
    double? outstandingAmount,
    String? dueDate,
    String? issueDate,
    bool? isPaid,
    List<FeeItem>? items,
    String? receiptNumber,
    String? transactionRef,
    String? paymentDate,
    PaymentMethod? paymentMethod,
  }) {
    return FeeInvoice(
      id: id ?? this.id,
      invoiceNumber: invoiceNumber ?? this.invoiceNumber,
      studentName: studentName ?? this.studentName,
      studentClass: studentClass ?? this.studentClass,
      studentId: studentId ?? this.studentId,
      term: term ?? this.term,
      academicYear: academicYear ?? this.academicYear,
      totalAmount: totalAmount ?? this.totalAmount,
      amountPaid: amountPaid ?? this.amountPaid,
      outstandingAmount: outstandingAmount ?? this.outstandingAmount,
      dueDate: dueDate ?? this.dueDate,
      issueDate: issueDate ?? this.issueDate,
      isPaid: isPaid ?? this.isPaid,
      items: items ?? this.items,
      receiptNumber: receiptNumber ?? this.receiptNumber,
      transactionRef: transactionRef ?? this.transactionRef,
      paymentDate: paymentDate ?? this.paymentDate,
      paymentMethod: paymentMethod ?? this.paymentMethod,
    );
  }
}
