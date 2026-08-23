import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/fee_invoice_model.dart';

final List<FeeInvoice> _initialInvoices = [
  const FeeInvoice(
    id: 'inv-001',
    invoiceNumber: 'INV-2026-SHS-081',
    studentName: 'Kojo Addo Mensah',
    studentClass: 'SHS 1 - Business B',
    studentId: 'child-shs-003',
    term: 'Term 2',
    academicYear: '2025/2026',
    totalAmount: 1100.0,
    amountPaid: 0.0,
    outstandingAmount: 1100.0,
    dueDate: 'March 15, 2026',
    issueDate: 'January 10, 2026',
    isPaid: false,
    items: [
      FeeItem(title: 'Term 2 Tuition & Teaching Dues', amount: 850.0, category: 'Tuition'),
      FeeItem(title: 'Practical Science & Computer Lab Levy', amount: 180.0, category: 'Levy'),
      FeeItem(title: 'National PTA Welfare Fund', amount: 70.0, category: 'PTA'),
    ],
  ),
  const FeeInvoice(
    id: 'inv-002',
    invoiceNumber: 'INV-2026-JHS-144',
    studentName: 'Abena Serwaa Mensah',
    studentClass: 'JHS 2 - Gold',
    studentId: 'child-jhs-002',
    term: 'Term 2',
    academicYear: '2025/2026',
    totalAmount: 450.0,
    amountPaid: 0.0,
    outstandingAmount: 450.0,
    dueDate: 'March 20, 2026',
    issueDate: 'January 10, 2026',
    isPaid: false,
    items: [
      FeeItem(title: 'Term 2 Academic Tuition', amount: 350.0, category: 'Tuition'),
      FeeItem(title: 'ICT Lab Maintenance & Pre-Tech', amount: 60.0, category: 'Practical'),
      FeeItem(title: 'PTA Dues', amount: 40.0, category: 'PTA'),
    ],
  ),
  const FeeInvoice(
    id: 'inv-003',
    invoiceNumber: 'INV-2026-PRI-029',
    studentName: 'Kwame Mensah Jnr.',
    studentClass: 'Basic 4 - Emerald',
    studentId: 'child-p4-001',
    term: 'Term 2',
    academicYear: '2025/2026',
    totalAmount: 750.0,
    amountPaid: 750.0,
    outstandingAmount: 0.0,
    dueDate: 'February 10, 2026',
    issueDate: 'January 10, 2026',
    isPaid: true,
    receiptNumber: 'RCPT-GH-2026-0412',
    transactionRef: 'MOMO-MTN-2026-789312',
    paymentDate: 'Jan 15, 2026 at 10:14 AM',
    paymentMethod: PaymentMethod.mtnMoMo,
    items: [
      FeeItem(title: 'Basic 4 Terminal Tuition Fee', amount: 550.0, category: 'Tuition'),
      FeeItem(title: 'Activity & Learning Materials', amount: 150.0, category: 'Materials'),
      FeeItem(title: 'PTA Welfare Levy', amount: 50.0, category: 'PTA'),
    ],
  ),
];

class FeeState {
  final List<FeeInvoice> invoices;
  final bool isProcessingPayment;

  const FeeState({
    required this.invoices,
    this.isProcessingPayment = false,
  });

  FeeState copyWith({
    List<FeeInvoice>? invoices,
    bool? isProcessingPayment,
  }) {
    return FeeState(
      invoices: invoices ?? this.invoices,
      isProcessingPayment: isProcessingPayment ?? this.isProcessingPayment,
    );
  }
}

class FeeNotifier extends StateNotifier<FeeState> {
  FeeNotifier() : super(FeeState(invoices: _initialInvoices));

  void recordPayment({
    required String invoiceId,
    required PaymentMethod method,
    required String transactionRef,
  }) {
    final updated = state.invoices.map((inv) {
      if (inv.id == invoiceId) {
        return inv.copyWith(
          isPaid: true,
          amountPaid: inv.totalAmount,
          outstandingAmount: 0.0,
          paymentMethod: method,
          transactionRef: transactionRef,
          receiptNumber: 'RCPT-GH-2026-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
          paymentDate: 'Today at ${DateTime.now().hour}:${DateTime.now().minute.toString().padLeft(2, "0")}',
        );
      }
      return inv;
    }).toList();

    state = state.copyWith(invoices: updated);
  }
}

final feeProvider = StateNotifierProvider<FeeNotifier, FeeState>((ref) {
  return FeeNotifier();
});
