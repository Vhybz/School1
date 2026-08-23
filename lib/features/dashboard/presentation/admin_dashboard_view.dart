import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../auth/providers/auth_provider.dart';

class AdminDashboardView extends ConsumerWidget {
  final Function(int tabIndex)? onNavigateTab;
  final VoidCallback? onOpenCreatePost;

  const AdminDashboardView({
    super.key,
    this.onNavigateTab,
    this.onOpenCreatePost,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final user = authState.currentUser;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Greeting & Executive Status Banner (Clean Slate 900)
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFF0F172A),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFF1E293B)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 22,
                      backgroundImage: NetworkImage(user?.avatarUrl ?? ''),
                      backgroundColor: const Color(0xFF334155),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            user?.name ?? 'Dr. Kwame Nkrumah Boateng',
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            'Headmaster & Executive Director',
                            style: GoogleFonts.inter(
                              color: const Color(0xFF94A3B8),
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E293B),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: const Color(0xFF334155)),
                      ),
                      child: Text(
                        'SUPER ADMIN',
                        style: GoogleFonts.inter(
                          color: const Color(0xFFCBD5E1),
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                const Divider(color: Color(0xFF1E293B), height: 1),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _ExecutiveQuickStat(
                      label: 'Academic Term',
                      value: AppStrings.currentTerm,
                      icon: Icons.calendar_today_outlined,
                    ),
                    _ExecutiveQuickStat(
                      label: 'Active Campuses',
                      value: '2 (Airport & Annex)',
                      icon: Icons.domain_outlined,
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          // Key Metric Cards Grid
          Text(
            'INSTITUTIONAL PERFORMANCE',
            style: GoogleFonts.inter(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: AppColors.textSecondary,
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 8),

          Row(
            children: [
              Expanded(
                child: _MetricCard(
                  title: 'Fee Revenue',
                  value: CurrencyFormatter.formatGhs(1485200),
                  subtitle: '84.2% collected of 1.76M',
                  trend: '+12.4%',
                  trendPositive: true,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _MetricCard(
                  title: 'Daily Attendance',
                  value: '96.4%',
                  subtitle: '1,368 of 1,420 present',
                  trend: '+1.8%',
                  trendPositive: true,
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          Row(
            children: [
              Expanded(
                child: _MetricCard(
                  title: 'Total Pupils',
                  value: '1,420',
                  subtitle: 'Basic, JHS, SHS & Tertiary',
                  trend: '+65 new',
                  trendPositive: true,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _MetricCard(
                  title: 'Pending Reports',
                  value: '48',
                  subtitle: 'Awaiting Executive Sign-Off',
                  trend: 'Action needed',
                  trendPositive: false,
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          // Tier Enrollment Breakdown
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Enrollment by Academic Tier',
                      style: GoogleFonts.outfit(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    Text(
                      '1,420 Total Students',
                      style: GoogleFonts.inter(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                SizedBox(
                  height: 120,
                  child: Row(
                    children: [
                      Expanded(
                        flex: 5,
                        child: PieChart(
                          PieChartData(
                            sectionsSpace: 2,
                            centerSpaceRadius: 28,
                            sections: [
                              PieChartSectionData(
                                color: const Color(0xFF2563EB),
                                value: 520,
                                title: '',
                                radius: 18,
                              ),
                              PieChartSectionData(
                                color: const Color(0xFF7C3AED),
                                value: 380,
                                title: '',
                                radius: 18,
                              ),
                              PieChartSectionData(
                                color: const Color(0xFF059669),
                                value: 420,
                                title: '',
                                radius: 18,
                              ),
                              PieChartSectionData(
                                color: const Color(0xFF0E7490),
                                value: 100,
                                title: '',
                                radius: 18,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      const Expanded(
                        flex: 6,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _LegendRow(color: Color(0xFF2563EB), label: 'Primary (Basic 1–6)', count: '520 (36%)'),
                            SizedBox(height: 4),
                            _LegendRow(color: Color(0xFF7C3AED), label: 'Junior High (JHS 1–3)', count: '380 (27%)'),
                            SizedBox(height: 4),
                            _LegendRow(color: Color(0xFF059669), label: 'Senior High (SHS 1–3)', count: '420 (30%)'),
                            SizedBox(height: 4),
                            _LegendRow(color: Color(0xFF0E7490), label: 'University Undergrads', count: '100 (7%)'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          // Executive Quick Actions Grid
          Text(
            'EXECUTIVE ACTIONS',
            style: GoogleFonts.inter(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: AppColors.textSecondary,
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 8),

          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: 2.3,
            children: [
              _ActionTile(
                title: 'Publish Circular',
                subtitle: 'Send broadcast note',
                icon: Icons.campaign_outlined,
                onTap: () => onOpenCreatePost?.call(),
              ),
              _ActionTile(
                title: 'Review Reports',
                subtitle: 'Sign-off 48 cards',
                icon: Icons.grading_outlined,
                onTap: () => onNavigateTab?.call(2),
              ),
              _ActionTile(
                title: 'Revenue Ledger',
                subtitle: 'MoMo & Bank reconciliation',
                icon: Icons.receipt_long_outlined,
                onTap: () => onNavigateTab?.call(3),
              ),
              _ActionTile(
                title: 'Staff Register',
                subtitle: '54 Academic staff',
                icon: Icons.badge_outlined,
                onTap: () {},
              ),
            ],
          ),

          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;
  final String trend;
  final bool trendPositive;

  const _MetricCard({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.trend,
    required this.trendPositive,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: GoogleFonts.inter(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textSecondary,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1.5),
                decoration: BoxDecoration(
                  color: trendPositive ? AppColors.emeraldLight : AppColors.amberLight,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  trend,
                  style: GoogleFonts.inter(
                    fontSize: 9.5,
                    fontWeight: FontWeight.w700,
                    color: trendPositive ? AppColors.emeraldDark : AppColors.amberDark,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: GoogleFonts.outfit(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            style: GoogleFonts.inter(
              fontSize: 10.5,
              color: AppColors.textMuted,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _ExecutiveQuickStat extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _ExecutiveQuickStat({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFF94A3B8), size: 15),
        const SizedBox(width: 6),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: GoogleFonts.inter(color: const Color(0xFF94A3B8), fontSize: 10),
            ),
            Text(
              value,
              style: GoogleFonts.inter(color: Colors.white, fontSize: 11.5, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ],
    );
  }
}

class _LegendRow extends StatelessWidget {
  final Color color;
  final String label;
  final String count;

  const _LegendRow({
    required this.color,
    required this.label,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            label,
            style: GoogleFonts.inter(fontSize: 10.5, color: AppColors.textSecondary),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        Text(
          count,
          style: GoogleFonts.inter(fontSize: 10.5, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
        ),
      ],
    );
  }
}

class _ActionTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  const _ActionTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Icon(icon, color: const Color(0xFF0F172A), size: 18),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    subtitle,
                    style: GoogleFonts.inter(fontSize: 10, color: AppColors.textSecondary),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
