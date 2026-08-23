import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../models/fee_invoice_model.dart';
import '../../providers/fee_provider.dart';
import 'digital_receipt_view.dart';

class MoMoPaymentModal extends ConsumerStatefulWidget {
  final FeeInvoice invoice;

  const MoMoPaymentModal({super.key, required this.invoice});

  static Future<void> show(BuildContext context, FeeInvoice invoice) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => MoMoPaymentModal(invoice: invoice),
    );
  }

  @override
  ConsumerState<MoMoPaymentModal> createState() => _MoMoPaymentModalState();
}

class _MoMoPaymentModalState extends ConsumerState<MoMoPaymentModal> {
  PaymentMethod _selectedMethod = PaymentMethod.mtnMoMo;
  final _phoneController = TextEditingController(text: '024 987 6543');
  bool _isProcessing = false;
  String _statusMessage = 'Awaiting payment authorization...';
  int _processStep = 0; // 0: Idle, 1: Prompt Sent, 2: Approved, 3: Finished

  void _startPaymentSimulation() {
    setState(() {
      _isProcessing = true;
      _processStep = 1;
      _statusMessage = 'Sending USSD prompt to ${_phoneController.text}...';
    });

    Timer(const Duration(milliseconds: 1400), () {
      if (!mounted) return;
      setState(() {
        _processStep = 2;
        _statusMessage =
            'USSD prompt delivered to your phone.\nPlease enter your ${_selectedMethod.code} PIN on your handset to authorize ${CurrencyFormatter.formatGhs(widget.invoice.outstandingAmount)}.';
      });

      Timer(const Duration(milliseconds: 1800), () {
        if (!mounted) return;
        final txRef = 'MOMO-${_selectedMethod.code}-2026-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';

        ref.read(feeProvider.notifier).recordPayment(
              invoiceId: widget.invoice.id,
              method: _selectedMethod,
              transactionRef: txRef,
            );

        setState(() {
          _processStep = 3;
          _statusMessage = 'Payment Successful! Receipt generated.';
        });

        Timer(const Duration(milliseconds: 900), () {
          if (!mounted) return;
          Navigator.pop(context);

          final updatedInvoice = widget.invoice.copyWith(
            isPaid: true,
            amountPaid: widget.invoice.totalAmount,
            outstandingAmount: 0.0,
            paymentMethod: _selectedMethod,
            transactionRef: txRef,
            receiptNumber: 'RCPT-GH-2026-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
            paymentDate: 'Today at ${DateTime.now().hour}:${DateTime.now().minute.toString().padLeft(2, "0")}',
          );

          DigitalReceiptView.show(context, updatedInvoice);
        });
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: EdgeInsets.fromLTRB(
        20,
        16,
        20,
        MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Handle Bar
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.border,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Modal Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Ghana Mobile Money (MoMo)',
                      style: GoogleFonts.outfit(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    Text(
                      'Pay for ${widget.invoice.studentName} (${widget.invoice.studentClass})',
                      style: GoogleFonts.inter(fontSize: 12, color: AppColors.textSecondary),
                    ),
                  ],
                ),
                IconButton(
                  icon: const Icon(Icons.close_rounded, size: 20),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Amount Due Display Banner
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.primaryLight,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Total Payable Amount',
                        style: GoogleFonts.inter(fontSize: 11, color: AppColors.primaryDark),
                      ),
                      Text(
                        CurrencyFormatter.formatGhs(widget.invoice.outstandingAmount),
                        style: GoogleFonts.outfit(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: AppColors.primaryDark,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      widget.invoice.invoiceNumber,
                      style: GoogleFonts.inter(fontSize: 10.5, fontWeight: FontWeight.w700, color: AppColors.primary),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            // Payment Network Selector
            Text(
              'SELECT MOMO NETWORK',
              style: GoogleFonts.inter(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: AppColors.textMuted,
                letterSpacing: 0.6,
              ),
            ),
            const SizedBox(height: 8),

            Row(
              children: [
                _MoMoNetworkTile(
                  name: 'MTN MoMo',
                  code: 'MTN',
                  bgColor: AppColors.momoMtn,
                  fgColor: Colors.black87,
                  isSelected: _selectedMethod == PaymentMethod.mtnMoMo,
                  onTap: () => setState(() => _selectedMethod = PaymentMethod.mtnMoMo),
                ),
                const SizedBox(width: 8),
                _MoMoNetworkTile(
                  name: 'Telecel Cash',
                  code: 'TELECEL',
                  bgColor: AppColors.momoTelecel,
                  fgColor: Colors.white,
                  isSelected: _selectedMethod == PaymentMethod.telecelCash,
                  onTap: () => setState(() => _selectedMethod = PaymentMethod.telecelCash),
                ),
                const SizedBox(width: 8),
                _MoMoNetworkTile(
                  name: 'AT Money',
                  code: 'AT',
                  bgColor: AppColors.momoAtMoney,
                  fgColor: Colors.white,
                  isSelected: _selectedMethod == PaymentMethod.atMoney,
                  onTap: () => setState(() => _selectedMethod = PaymentMethod.atMoney),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Phone Number Input
            Text(
              'MoMo Wallet Number',
              style: GoogleFonts.inter(fontSize: 12.5, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 6),
            TextField(
              controller: _phoneController,
              enabled: !_isProcessing,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.phone_android_rounded, size: 20, color: AppColors.textSecondary),
                hintText: 'e.g. 024 123 4567',
                filled: true,
                fillColor: AppColors.surfaceVariant,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 18),

            // Processing Status Indicator
            if (_isProcessing) ...[
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: _processStep == 3 ? AppColors.emeraldLight : const Color(0xFFFEF3C7),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: _processStep == 3 ? AppColors.emerald : const Color(0xFFFDE68A),
                  ),
                ),
                child: Row(
                  children: [
                    if (_processStep < 3)
                      const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2.5, color: Color(0xFFD97706)),
                      )
                    else
                      const Icon(Icons.check_circle_rounded, color: AppColors.emerald, size: 24),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        _statusMessage,
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: _processStep == 3 ? const Color(0xFF065F46) : const Color(0xFF92400E),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
            ],

            // Action Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _isProcessing ? null : _startPaymentSimulation,
                icon: const Icon(Icons.lock_rounded, size: 18),
                label: Text(
                  _isProcessing
                      ? 'Processing Authorization...'
                      : 'Authorize ${CurrencyFormatter.formatGhs(widget.invoice.outstandingAmount)} via ${_selectedMethod.code}',
                  style: GoogleFonts.outfit(fontSize: 14.5, fontWeight: FontWeight.w700),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF047857),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),

            const SizedBox(height: 10),
            Center(
              child: Text(
                'Secured via Bank of Ghana & Telco Partner APIs',
                style: GoogleFonts.inter(fontSize: 10.5, color: AppColors.textMuted),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MoMoNetworkTile extends StatelessWidget {
  final String name;
  final String code;
  final Color bgColor;
  final Color fgColor;
  final bool isSelected;
  final VoidCallback onTap;

  const _MoMoNetworkTile({
    required this.name,
    required this.code,
    required this.bgColor,
    required this.fgColor,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          decoration: BoxDecoration(
            color: isSelected ? bgColor.withValues(alpha: 0.15) : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected ? bgColor : AppColors.border,
              width: isSelected ? 2 : 1,
            ),
          ),
          child: Column(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
                child: Center(
                  child: Text(
                    code[0],
                    style: GoogleFonts.inter(fontWeight: FontWeight.bold, color: fgColor, fontSize: 13),
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                code,
                style: GoogleFonts.inter(
                  fontSize: 11,
                  fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
