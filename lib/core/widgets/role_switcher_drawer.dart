import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../features/auth/models/user_model.dart';
import '../../features/auth/providers/auth_provider.dart';
import '../constants/app_colors.dart';
import 'access_guard_dialog.dart';

class RoleSwitcherDrawer extends ConsumerWidget {
  const RoleSwitcherDrawer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final currentUser = authState.currentUser;

    return Drawer(
      backgroundColor: Colors.white,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.primaryDark, AppColors.primary],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(Icons.swap_horiz_rounded, color: Colors.white, size: 22),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.amber,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'DEMO MODE',
                          style: GoogleFonts.inter(
                            color: Colors.black87,
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Role Switcher',
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Switch instantly between all system personas',
                    style: GoogleFonts.inter(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),

            // Persona Options
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                children: [
                  _RoleOptionTile(
                    title: 'Super Admin / Headmaster',
                    subtitle: 'Dr. Kwame Nkrumah Boateng (Director)',
                    role: UserRole.admin,
                    icon: Icons.admin_panel_settings_rounded,
                    color: const Color(0xFFD97706),
                    isSelected: currentUser?.role == UserRole.admin,
                    onTap: () {
                      ref.read(authProvider.notifier).loginAs(UserRole.admin);
                      Navigator.pop(context);
                    },
                  ),
                  _RoleOptionTile(
                    title: 'Subject Master (Teacher)',
                    subtitle: 'Mr. Kwabena Asante (Science Master)',
                    role: UserRole.teacher,
                    icon: Icons.school_rounded,
                    color: AppColors.primary,
                    isSelected: currentUser?.role == UserRole.teacher,
                    onTap: () {
                      ref.read(authProvider.notifier).loginAs(UserRole.teacher);
                      Navigator.pop(context);
                    },
                  ),
                  _RoleOptionTile(
                    title: 'Parent / Guardian',
                    subtitle: 'Mrs. Akosua Mensah (3 Enrolled Children)',
                    role: UserRole.parent,
                    icon: Icons.family_restroom_rounded,
                    color: const Color(0xFF9333EA),
                    isSelected: currentUser?.role == UserRole.parent,
                    onTap: () {
                      ref.read(authProvider.notifier).loginAs(UserRole.parent);
                      Navigator.pop(context);
                    },
                  ),
                  _RoleOptionTile(
                    title: 'SHS Student (Senior High)',
                    subtitle: 'Kofi Mensah (SHS 2 - General Science)',
                    role: UserRole.shsStudent,
                    icon: Icons.auto_stories_rounded,
                    color: AppColors.emerald,
                    isSelected: currentUser?.role == UserRole.shsStudent,
                    onTap: () {
                      ref.read(authProvider.notifier).loginAs(UserRole.shsStudent);
                      Navigator.pop(context);
                    },
                  ),

                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12.0),
                    child: Divider(),
                  ),

                  // Access Guard Test Action
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFEF3C7).withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: const Color(0xFFFDE68A)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.security_rounded, size: 16, color: Color(0xFFB45309)),
                            const SizedBox(width: 6),
                            Text(
                              'Test Access Policy Guard',
                              style: GoogleFonts.inter(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFF92400E),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Test attempting to log in as a Primary 4 or JHS pupil to verify the SHS-only security policy:',
                          style: GoogleFonts.inter(
                            fontSize: 11.5,
                            color: const Color(0xFF78350F),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                  AccessGuardDialog.show(
                                    context,
                                    tierAttempted: 'Primary (Basic 4)',
                                    onSwitchToParent: () {
                                      ref.read(authProvider.notifier).loginAs(UserRole.parent);
                                    },
                                  );
                                },
                                style: OutlinedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(vertical: 8),
                                  side: const BorderSide(color: Color(0xFFD97706)),
                                  backgroundColor: Colors.white,
                                ),
                                child: Text(
                                  'Test Basic 4 Pupil',
                                  style: GoogleFonts.inter(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: const Color(0xFFB45309),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                  AccessGuardDialog.show(
                                    context,
                                    tierAttempted: 'JHS 2 Pupil',
                                    onSwitchToParent: () {
                                      ref.read(authProvider.notifier).loginAs(UserRole.parent);
                                    },
                                  );
                                },
                                style: OutlinedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(vertical: 8),
                                  side: const BorderSide(color: Color(0xFFD97706)),
                                  backgroundColor: Colors.white,
                                ),
                                child: Text(
                                  'Test JHS 2 Pupil',
                                  style: GoogleFonts.inter(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: const Color(0xFFB45309),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Footer
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                'CLIFF SCHOOLS SaaS Companion v1.0.0',
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(fontSize: 11, color: AppColors.textMuted),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RoleOptionTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final UserRole role;
  final IconData icon;
  final Color color;
  final bool isSelected;
  final VoidCallback onTap;

  const _RoleOptionTile({
    required this.title,
    required this.subtitle,
    required this.role,
    required this.icon,
    required this.color,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: isSelected ? color.withValues(alpha: 0.08) : Colors.transparent,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isSelected ? color : AppColors.border,
          width: isSelected ? 1.8 : 1,
        ),
      ),
      child: ListTile(
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        leading: Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color, size: 22),
        ),
        title: Text(
          title,
          style: GoogleFonts.outfit(
            fontSize: 14,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: GoogleFonts.inter(
            fontSize: 11.5,
            color: AppColors.textSecondary,
          ),
        ),
        trailing: isSelected
            ? Icon(Icons.check_circle_rounded, color: color, size: 20)
            : const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted, size: 18),
      ),
    );
  }
}
