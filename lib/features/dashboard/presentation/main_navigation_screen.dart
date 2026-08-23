import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/access_guard_dialog.dart';
import '../../../core/widgets/role_badge.dart';
import '../../attendance/presentation/teacher_rollcall_screen.dart';
import '../../auth/models/user_model.dart';
import '../../auth/presentation/login_screen.dart';
import '../../auth/providers/auth_provider.dart';
import '../../feed/presentation/create_post_modal.dart';
import '../../feed/presentation/feed_screen.dart';
import '../../fees/presentation/fees_screen.dart';
import '../../fees/presentation/widgets/momo_payment_modal.dart';
import '../../fees/providers/fee_provider.dart';
import '../../profile/presentation/profile_screen.dart';
import '../../report_cards/presentation/report_cards_screen.dart';
import '../../tertiary/presentation/course_registration_screen.dart';
import '../../tertiary/presentation/tertiary_transcript_screen.dart';
import '../../tertiary/presentation/undergrad_dashboard_view.dart';
import '../../timetable/presentation/timetable_screen.dart';
import 'admin_dashboard_view.dart';
import 'parent_dashboard_view.dart';
import 'student_dashboard_view.dart';
import 'teacher_dashboard_view.dart';

class _NavItemData {
  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final String description;

  const _NavItemData({
    required this.label,
    required this.icon,
    required this.selectedIcon,
    required this.description,
  });
}

class MainNavigationScreen extends ConsumerStatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  ConsumerState<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends ConsumerState<MainNavigationScreen> {
  int _currentIndex = 0;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  void _onTabSelected(int index) {
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final user = authState.currentUser;
    final role = user?.role ?? UserRole.admin;

    // Build role-tailored screen tabs & drawer items
    List<Widget> screens;
    List<_NavItemData> navItems;
    String screenTitle;

    switch (role) {
      case UserRole.admin:
        screens = [
          AdminDashboardView(
            onNavigateTab: _onTabSelected,
            onOpenCreatePost: () => CreatePostModal.show(context),
          ),
          const FeedScreen(),
          const ReportCardsScreen(),
          const FeesScreen(),
          const ProfileScreen(),
        ];
        navItems = const [
          _NavItemData(
            label: 'Executive Overview',
            icon: Icons.dashboard_outlined,
            selectedIcon: Icons.dashboard_rounded,
            description: 'Financials, enrollment & key stats',
          ),
          _NavItemData(
            label: 'School Community Feed',
            icon: Icons.feed_outlined,
            selectedIcon: Icons.feed_rounded,
            description: 'Campus circulars & video reels',
          ),
          _NavItemData(
            label: 'Terminal Report Approvals',
            icon: Icons.grading_outlined,
            selectedIcon: Icons.grading_rounded,
            description: 'WASSCE & Primary reports',
          ),
          _NavItemData(
            label: 'Revenue & MoMo Audit',
            icon: Icons.account_balance_wallet_outlined,
            selectedIcon: Icons.account_balance_wallet_rounded,
            description: 'Ghana Cedis collections',
          ),
          _NavItemData(
            label: 'Administrator Profile',
            icon: Icons.person_outline_rounded,
            selectedIcon: Icons.person_rounded,
            description: 'Institutional settings & account',
          ),
        ];
        screenTitle = _getAdminTitle(_currentIndex);
        break;

      case UserRole.teacher:
        screens = [
          TeacherDashboardView(
            onNavigateTab: _onTabSelected,
            onOpenRollCall: () => _onTabSelected(1),
            onOpenCreatePost: () => CreatePostModal.show(context),
          ),
          const TeacherRollcallScreen(),
          const FeedScreen(),
          const TimetableScreen(),
          const ProfileScreen(),
        ];
        navItems = const [
          _NavItemData(
            label: 'Teacher Dashboard',
            icon: Icons.dashboard_outlined,
            selectedIcon: Icons.dashboard_rounded,
            description: 'Form classes & daily summary',
          ),
          _NavItemData(
            label: 'Daily Roll-Call Register',
            icon: Icons.how_to_reg_outlined,
            selectedIcon: Icons.how_to_reg_rounded,
            description: '1-Tap attendance marking',
          ),
          _NavItemData(
            label: 'Community & Moments',
            icon: Icons.feed_outlined,
            selectedIcon: Icons.feed_rounded,
            description: 'Post classroom photos & updates',
          ),
          _NavItemData(
            label: 'Teaching Timetable',
            icon: Icons.schedule_outlined,
            selectedIcon: Icons.schedule_rounded,
            description: 'Weekly schedule & periods',
          ),
          _NavItemData(
            label: 'Teacher Profile',
            icon: Icons.person_outline_rounded,
            selectedIcon: Icons.person_rounded,
            description: 'Subject assignments & account',
          ),
        ];
        screenTitle = _getTeacherTitle(_currentIndex);
        break;

      case UserRole.parent:
        screens = [
          ParentDashboardView(
            onNavigateTab: _onTabSelected,
            onOpenMoMoPay: () {
              final unpaid = ref.read(feeProvider).invoices.firstWhere(
                    (inv) => !inv.isPaid,
                    orElse: () => ref.read(feeProvider).invoices.first,
                  );
              MoMoPaymentModal.show(context, unpaid);
            },
          ),
          const FeedScreen(),
          const ReportCardsScreen(),
          const FeesScreen(),
          const ProfileScreen(),
        ];
        navItems = const [
          _NavItemData(
            label: 'Parent & Ward Portal',
            icon: Icons.family_restroom_outlined,
            selectedIcon: Icons.family_restroom_rounded,
            description: 'Multi-child switcher & stats',
          ),
          _NavItemData(
            label: 'School Feed & Circulars',
            icon: Icons.feed_outlined,
            selectedIcon: Icons.feed_rounded,
            description: 'Campus announcements & moments',
          ),
          _NavItemData(
            label: 'Terminal Report Cards',
            icon: Icons.grading_outlined,
            selectedIcon: Icons.grading_rounded,
            description: 'WASSCE & 5-Star Primary reports',
          ),
          _NavItemData(
            label: 'Fee Invoices & MoMo',
            icon: Icons.receipt_long_outlined,
            selectedIcon: Icons.receipt_long_rounded,
            description: 'Pay via MTN MoMo & Telecel',
          ),
          _NavItemData(
            label: 'Parent Profile',
            icon: Icons.person_outline_rounded,
            selectedIcon: Icons.person_rounded,
            description: 'Account & guardian settings',
          ),
        ];
        screenTitle = _getParentTitle(_currentIndex);
        break;

      case UserRole.shsStudent:
        screens = [
          StudentDashboardView(onNavigateTab: _onTabSelected),
          const TimetableScreen(),
          const ReportCardsScreen(),
          const FeedScreen(),
          const ProfileScreen(),
        ];
        navItems = const [
          _NavItemData(
            label: 'SHS Student Dashboard',
            icon: Icons.auto_stories_outlined,
            selectedIcon: Icons.auto_stories_rounded,
            description: 'Lecture countdown & electives',
          ),
          _NavItemData(
            label: 'Timetable & Homework',
            icon: Icons.calendar_month_outlined,
            selectedIcon: Icons.calendar_month_rounded,
            description: 'Periods & assignment tracker',
          ),
          _NavItemData(
            label: 'WASSCE 9-Point Report',
            icon: Icons.grading_outlined,
            selectedIcon: Icons.grading_rounded,
            description: 'Terminal grades & aggregate 08',
          ),
          _NavItemData(
            label: 'School Feed & Reels',
            icon: Icons.feed_outlined,
            selectedIcon: Icons.feed_rounded,
            description: 'Campus news & video clips',
          ),
          _NavItemData(
            label: 'Student Profile',
            icon: Icons.person_outline_rounded,
            selectedIcon: Icons.person_rounded,
            description: 'Index number & Prempeh house',
          ),
        ];
        screenTitle = _getStudentTitle(_currentIndex);
        break;

      case UserRole.undergradStudent:
        screens = [
          UndergradDashboardView(onNavigateTab: _onTabSelected),
          const CourseRegistrationScreen(),
          const TertiaryTranscriptScreen(),
          const FeedScreen(),
          const ProfileScreen(),
        ];
        navItems = const [
          _NavItemData(
            label: 'Undergrad Dashboard',
            icon: Icons.dashboard_outlined,
            selectedIcon: Icons.dashboard_rounded,
            description: 'CGPA 3.84, credit load & schedule',
          ),
          _NavItemData(
            label: 'Course Registration',
            icon: Icons.app_registration_rounded,
            selectedIcon: Icons.app_registration_rounded,
            description: 'Add / drop courses (15-21 Cr)',
          ),
          _NavItemData(
            label: 'Academic Transcript',
            icon: Icons.school_outlined,
            selectedIcon: Icons.school_rounded,
            description: 'Official 4.0 GP Statement',
          ),
          _NavItemData(
            label: 'University Feed',
            icon: Icons.feed_outlined,
            selectedIcon: Icons.feed_rounded,
            description: 'Campus news, SRC & noticeboard',
          ),
          _NavItemData(
            label: 'Student Profile',
            icon: Icons.person_outline_rounded,
            selectedIcon: Icons.person_rounded,
            description: 'Index, hall & academic status',
          ),
        ];
        screenTitle = _getUndergradTitle(_currentIndex);
        break;
    }

    // Safety guard on index
    if (_currentIndex >= screens.length) {
      _currentIndex = 0;
    }

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppColors.background,
      // Microsoft Teams-styled Left Navigation Drawer
      drawer: _TeamsStyleNavigationDrawer(
        currentIndex: _currentIndex,
        navItems: navItems,
        onItemSelected: (index) {
          _onTabSelected(index);
          Navigator.pop(context);
        },
      ),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, color: AppColors.border),
        ),
        // Hamburger Button on Left
        leading: IconButton(
          icon: const Icon(Icons.menu_rounded, color: AppColors.textPrimary, size: 22),
          onPressed: () => _scaffoldKey.currentState?.openDrawer(),
          tooltip: 'Open Navigation Menu',
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              screenTitle,
              style: GoogleFonts.outfit(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            Text(
              user?.schoolName ?? 'CLIFF SCHOOLS',
              style: GoogleFonts.inter(
                fontSize: 10.5,
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: InkWell(
              onTap: () => _scaffoldKey.currentState?.openDrawer(),
              borderRadius: BorderRadius.circular(20),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: AppColors.surfaceVariant,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.border),
                ),
                child: Row(
                  children: [
                    RoleBadge(role: role, isSmall: true),
                    const SizedBox(width: 4),
                    const Icon(Icons.menu_open_rounded, size: 15, color: AppColors.textSecondary),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: screens,
      ),
    );
  }

  String _getAdminTitle(int index) {
    switch (index) {
      case 0:
        return 'Executive Overview';
      case 1:
        return 'School Community Feed';
      case 2:
        return 'Terminal Report Approvals';
      case 3:
        return 'Fee Collections & MoMo';
      default:
        return 'Administrator Profile';
    }
  }

  String _getTeacherTitle(int index) {
    switch (index) {
      case 0:
        return 'Teacher Dashboard';
      case 1:
        return 'Daily Roll-Call Register';
      case 2:
        return 'Community & Moments';
      case 3:
        return 'Teaching Timetable';
      default:
        return 'Teacher Profile';
    }
  }

  String _getParentTitle(int index) {
    switch (index) {
      case 0:
        return 'Parent & Ward Portal';
      case 1:
        return 'School Feed & Circulars';
      case 2:
        return 'Terminal Report Cards';
      case 3:
        return 'Fee Invoices & MoMo';
      default:
        return 'Parent Profile';
    }
  }

  String _getStudentTitle(int index) {
    switch (index) {
      case 0:
        return 'SHS Student Portal';
      case 1:
        return 'Timetable & Homework';
      case 2:
        return 'WASSCE 9-Point Report';
      case 3:
        return 'School Feed & Reels';
      default:
        return 'Student Profile';
    }
  }

  String _getUndergradTitle(int index) {
    switch (index) {
      case 0:
        return 'Undergrad Student Portal';
      case 1:
        return 'Semester Course Registration';
      case 2:
        return 'Academic Transcript & Statement';
      case 3:
        return 'University Noticeboard & Feed';
      default:
        return 'Student Profile';
    }
  }
}

class _TeamsStyleNavigationDrawer extends ConsumerWidget {
  final int currentIndex;
  final List<_NavItemData> navItems;
  final Function(int) onItemSelected;

  const _TeamsStyleNavigationDrawer({
    required this.currentIndex,
    required this.navItems,
    required this.onItemSelected,
  });

  void _showPersonaSwitchSheet(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Container(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Switch Account / Demo Persona',
                style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 14),
              _PersonaSheetOption(
                title: 'Dr. Kwame Nkrumah Boateng',
                subtitle: 'Super Admin / Principal',
                color: const Color(0xFFD97706),
                icon: Icons.admin_panel_settings_rounded,
                onTap: () {
                  ref.read(authProvider.notifier).loginAs(UserRole.admin);
                  Navigator.pop(ctx);
                  Navigator.pop(context);
                },
              ),
              _PersonaSheetOption(
                title: 'Mr. Kwabena Asante',
                subtitle: 'Senior Teacher (Physics & Form Master)',
                color: AppColors.primary,
                icon: Icons.school_rounded,
                onTap: () {
                  ref.read(authProvider.notifier).loginAs(UserRole.teacher);
                  Navigator.pop(ctx);
                  Navigator.pop(context);
                },
              ),
              _PersonaSheetOption(
                title: 'Mrs. Akosua Mensah',
                subtitle: 'Parent (3 Wards: Primary, JHS, SHS)',
                color: const Color(0xFF9333EA),
                icon: Icons.family_restroom_rounded,
                onTap: () {
                  ref.read(authProvider.notifier).loginAs(UserRole.parent);
                  Navigator.pop(ctx);
                  Navigator.pop(context);
                },
              ),
              _PersonaSheetOption(
                title: 'Kofi Mensah',
                subtitle: 'SHS Student (SHS 2 - General Science)',
                color: AppColors.emerald,
                icon: Icons.auto_stories_rounded,
                onTap: () {
                  ref.read(authProvider.notifier).loginAs(UserRole.shsStudent);
                  Navigator.pop(ctx);
                  Navigator.pop(context);
                },
              ),
              _PersonaSheetOption(
                title: 'Nana Kwesi Frimpong',
                subtitle: 'Undergrad Student (Lvl 300 BSc Comp Sci)',
                color: const Color(0xFF0E7490),
                icon: Icons.school_rounded,
                onTap: () {
                  ref.read(authProvider.notifier).loginAs(UserRole.undergradStudent);
                  Navigator.pop(ctx);
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final user = authState.currentUser;

    return Drawer(
      backgroundColor: Colors.white,
      width: MediaQuery.of(context).size.width * 0.82,
      child: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                children: [
                  const SizedBox(height: 8),

                  // TOP USER PROFILE (Matching "John Mobbin >")
                  InkWell(
                    onTap: () => _showPersonaSwitchSheet(context, ref),
                    borderRadius: BorderRadius.circular(12),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6.0),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 24,
                            backgroundImage: NetworkImage(user?.avatarUrl ?? ''),
                            backgroundColor: const Color(0xFFE2E8F0),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Flexible(
                                      child: Text(
                                        user?.name ?? 'John Mobbin',
                                        style: GoogleFonts.outfit(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w700,
                                          color: const Color(0xFF111827),
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    const SizedBox(width: 4),
                                    const Icon(Icons.chevron_right_rounded, size: 18, color: Color(0xFF6B7280)),
                                  ],
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  user?.email ?? 'user@cliffschools.edu.gh',
                                  style: GoogleFonts.inter(
                                    fontSize: 12,
                                    color: const Color(0xFF6B7280),
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  // STATUS INDICATOR
                  _TeamsDrawerItem(
                    icon: Icons.check_circle_rounded,
                    iconColor: const Color(0xFF16A34A),
                    title: 'Available',
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Status: Active & On Duty on Campus')),
                      );
                    },
                  ),

                  // STATUS MESSAGE
                  _TeamsDrawerItem(
                    icon: Icons.edit_note_rounded,
                    iconColor: const Color(0xFF374151),
                    title: 'Set status message',
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Status message set to "Active Academic Session"')),
                      );
                    },
                  ),

                  // NOTIFICATIONS
                  _TeamsDrawerItem(
                    icon: Icons.notifications_none_rounded,
                    iconColor: const Color(0xFF374151),
                    title: 'Notifications',
                    subtitle: 'On',
                    onTap: () {},
                  ),

                  // SETTINGS
                  _TeamsDrawerItem(
                    icon: Icons.settings_outlined,
                    iconColor: const Color(0xFF374151),
                    title: 'Settings',
                    onTap: () {
                      onItemSelected(4);
                    },
                  ),

                  // CURRENT BENEFITS
                  _TeamsDrawerItem(
                    icon: Icons.diamond_outlined,
                    iconColor: const Color(0xFF374151),
                    title: 'Academic benefits & tiers',
                    onTap: () {},
                  ),

                  // INVITE / SWITCH ROLE ACTION
                  _TeamsDrawerItem(
                    icon: Icons.group_add_rounded,
                    iconColor: const Color(0xFF4F46E5),
                    title: 'Switch School Persona',
                    titleColor: const Color(0xFF4F46E5),
                    isBoldTitle: true,
                    onTap: () => _showPersonaSwitchSheet(context, ref),
                  ),

                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 10.0),
                    child: Divider(color: Color(0xFFE5E7EB), thickness: 1),
                  ),

                  // ACTIVE SCREENS NAVIGATION SECTION
                  Padding(
                    padding: const EdgeInsets.only(left: 4.0, bottom: 6.0),
                    child: Text(
                      'SECTIONS',
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF9CA3AF),
                        letterSpacing: 0.6,
                      ),
                    ),
                  ),

                  ...List.generate(navItems.length, (index) {
                    final item = navItems[index];
                    final isSelected = currentIndex == index;

                    return Container(
                      margin: const EdgeInsets.only(bottom: 2),
                      decoration: BoxDecoration(
                        color: isSelected ? const Color(0xFFEEF2FF) : Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: _TeamsDrawerItem(
                        icon: isSelected ? item.selectedIcon : item.icon,
                        iconColor: isSelected ? const Color(0xFF4F46E5) : const Color(0xFF4B5563),
                        title: item.label,
                        titleColor: isSelected ? const Color(0xFF4F46E5) : const Color(0xFF111827),
                        isBoldTitle: isSelected,
                        onTap: () => onItemSelected(index),
                      ),
                    );
                  }),

                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 10.0),
                    child: Divider(color: Color(0xFFE5E7EB), thickness: 1),
                  ),

                  // SAVED
                  _TeamsDrawerItem(
                    icon: Icons.bookmark_border_rounded,
                    iconColor: const Color(0xFF374151),
                    title: 'Saved',
                    onTap: () {},
                  ),

                  // FILES
                  _TeamsDrawerItem(
                    icon: Icons.description_outlined,
                    iconColor: const Color(0xFF374151),
                    title: 'Files & Transcripts',
                    onTap: () {},
                  ),

                  // ADD ACCOUNT
                  _TeamsDrawerItem(
                    icon: Icons.add_rounded,
                    iconColor: const Color(0xFF374151),
                    title: 'Add account',
                    onTap: () => _showPersonaSwitchSheet(context, ref),
                  ),

                  const SizedBox(height: 8),

                  // ACCESS GUARD TESTER
                  InkWell(
                    onTap: () {
                      Navigator.pop(context);
                      AccessGuardDialog.show(
                        context,
                        tierAttempted: 'Primary (Basic 4)',
                        onSwitchToParent: () {
                          ref.read(authProvider.notifier).loginAs(UserRole.parent);
                        },
                      );
                    },
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFEF3C7),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.shield_rounded, size: 16, color: Color(0xFFB45309)),
                          const SizedBox(width: 10),
                          Text(
                            'Test Policy Guard',
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFF92400E),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Drawer Footer (Sign out)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: const BoxDecoration(
                border: Border(top: BorderSide(color: Color(0xFFE5E7EB), width: 1)),
              ),
              child: InkWell(
                onTap: () {
                  Navigator.pop(context);
                  ref.read(authProvider.notifier).logout();
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                    (route) => false,
                  );
                },
                child: Row(
                  children: [
                    const Icon(Icons.logout_rounded, color: AppColors.rose, size: 20),
                    const SizedBox(width: 12),
                    Text(
                      'Sign Out',
                      style: GoogleFonts.inter(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: AppColors.rose,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TeamsDrawerItem extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String? subtitle;
  final Color? titleColor;
  final bool isBoldTitle;
  final VoidCallback onTap;

  const _TeamsDrawerItem({
    required this.icon,
    required this.iconColor,
    required this.title,
    this.subtitle,
    this.titleColor,
    this.isBoldTitle = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        child: Row(
          children: [
            Icon(icon, color: iconColor, size: 22),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: isBoldTitle ? FontWeight.w700 : FontWeight.w500,
                      color: titleColor ?? const Color(0xFF111827),
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 1),
                    Text(
                      subtitle!,
                      style: GoogleFonts.inter(
                        fontSize: 11.5,
                        color: const Color(0xFF6B7280),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PersonaSheetOption extends StatelessWidget {
  final String title;
  final String subtitle;
  final Color color;
  final IconData icon;
  final VoidCallback onTap;

  const _PersonaSheetOption({
    required this.title,
    required this.subtitle,
    required this.color,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: color, size: 22),
      ),
      title: Text(title, style: GoogleFonts.outfit(fontWeight: FontWeight.w700, fontSize: 14)),
      subtitle: Text(subtitle, style: GoogleFonts.inter(fontSize: 11.5, color: const Color(0xFF6B7280))),
      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: Color(0xFF9CA3AF)),
    );
  }
}
