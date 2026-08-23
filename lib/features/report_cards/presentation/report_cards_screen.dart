import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../../auth/models/user_model.dart';
import '../../auth/providers/auth_provider.dart';
import '../models/report_card_model.dart';
import '../providers/report_card_provider.dart';
import 'widgets/basic_jhs_report_view.dart';
import 'widgets/shs_wassce_report_view.dart';

class ReportCardsScreen extends ConsumerStatefulWidget {
  const ReportCardsScreen({super.key});

  @override
  ConsumerState<ReportCardsScreen> createState() => _ReportCardsScreenState();
}

class _ReportCardsScreenState extends ConsumerState<ReportCardsScreen> {
  SchoolTier _adminSelectedTier = SchoolTier.shs;

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final user = authState.currentUser;

    ReportCard currentReport;

    if (user?.role == UserRole.shsStudent) {
      currentReport = mockShsReport;
    } else if (user?.role == UserRole.parent) {
      final selectedChild = authState.selectedChild;
      if (selectedChild?.tier == SchoolTier.primary) {
        currentReport = mockPrimaryReport;
      } else if (selectedChild?.tier == SchoolTier.jhs) {
        currentReport = mockJhsReport;
      } else {
        currentReport = mockShsReport;
      }
    } else {
      // Admin / Teacher inspecting tier
      switch (_adminSelectedTier) {
        case SchoolTier.primary:
          currentReport = mockPrimaryReport;
          break;
        case SchoolTier.jhs:
          currentReport = mockJhsReport;
          break;
        case SchoolTier.shs:
        case SchoolTier.tertiary:
          currentReport = mockShsReport;
          break;
      }
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // If Admin / Teacher or Parent, show tier/child switch bar
          if (user?.role == UserRole.admin || user?.role == UserRole.teacher) ...[
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                children: [
                  Text(
                    'Preview Format:',
                    style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textSecondary),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: SegmentedButton<SchoolTier>(
                      segments: const [
                        ButtonSegment(value: SchoolTier.shs, label: Text('SHS WASSCE')),
                        ButtonSegment(value: SchoolTier.jhs, label: Text('JHS')),
                        ButtonSegment(value: SchoolTier.primary, label: Text('Primary')),
                      ],
                      selected: {_adminSelectedTier},
                      onSelectionChanged: (set) {
                        setState(() => _adminSelectedTier = set.first);
                      },
                      style: SegmentedButton.styleFrom(
                        selectedBackgroundColor: AppColors.primary,
                        selectedForegroundColor: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
          ],

          Expanded(
            child: currentReport.isShs
                ? ShsWassceReportView(report: currentReport)
                : BasicJhsReportView(report: currentReport),
          ),
        ],
      ),
    );
  }
}
