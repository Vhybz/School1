import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../features/auth/models/user_model.dart';

class RoleBadge extends StatelessWidget {
  final UserRole role;
  final bool isSmall;

  const RoleBadge({
    super.key,
    required this.role,
    this.isSmall = false,
  });

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color fg;
    Color border;

    switch (role) {
      case UserRole.admin:
        bg = const Color(0xFFFFFBEB);
        fg = const Color(0xFFB45309);
        border = const Color(0xFFFDE68A);
        break;
      case UserRole.teacher:
        bg = const Color(0xFFEFF6FF);
        fg = const Color(0xFF1D4ED8);
        border = const Color(0xFFBFDBFE);
        break;
      case UserRole.parent:
        bg = const Color(0xFFF5F3FF);
        fg = const Color(0xFF6D28D9);
        border = const Color(0xFFDDD6FE);
        break;
      case UserRole.shsStudent:
        bg = const Color(0xFFECFDF5);
        fg = const Color(0xFF047857);
        border = const Color(0xFFA7F3D0);
        break;
      case UserRole.undergradStudent:
        bg = const Color(0xFFECFEFF);
        fg = const Color(0xFF0E7490);
        border = const Color(0xFFA5F3FC);
        break;
    }

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isSmall ? 7 : 10,
        vertical: isSmall ? 2.5 : 4,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: border, width: 1),
      ),
      child: Text(
        role.badgeText,
        style: GoogleFonts.inter(
          fontSize: isSmall ? 9.5 : 11,
          fontWeight: FontWeight.w700,
          color: fg,
          letterSpacing: 0.4,
        ),
      ),
    );
  }
}
