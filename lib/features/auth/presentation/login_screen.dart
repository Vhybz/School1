import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/access_guard_dialog.dart';
import '../../dashboard/presentation/main_navigation_screen.dart';
import '../models/user_model.dart';
import '../providers/auth_provider.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  int _selectedTab = 0; // 0 = Sign In, 1 = Register

  // Sign In Controllers
  final _loginEmailController = TextEditingController(text: 'headmaster@cliffschools.edu.gh');
  final _loginPasswordController = TextEditingController(text: '••••••••••••');
  bool _obscureLoginPassword = true;
  UserRole _selectedLoginRole = UserRole.admin;
  bool _rememberMe = true;

  // Sign Up Controllers
  final _signUpNameController = TextEditingController();
  final _signUpEmailController = TextEditingController();
  final _signUpPasswordController = TextEditingController();
  bool _obscureSignUpPassword = true;
  UserRole _signUpRole = UserRole.shsStudent;
  bool _agreeToTerms = true;

  void _onLoginRoleChanged(UserRole role) {
    setState(() {
      _selectedLoginRole = role;
      switch (role) {
        case UserRole.admin:
          _loginEmailController.text = 'headmaster@cliffschools.edu.gh';
          break;
        case UserRole.teacher:
          _loginEmailController.text = 'k.asante@cliffschools.edu.gh';
          break;
        case UserRole.parent:
          _loginEmailController.text = 'akosua.mensah@gmail.com';
          break;
        case UserRole.shsStudent:
          _loginEmailController.text = 'kofi.mensah@student.cliffschools.edu.gh';
          break;
        case UserRole.undergradStudent:
          _loginEmailController.text = 'nkfrimpong@st.cliffuniversity.edu.gh';
          break;
      }
    });
  }

  void _navigateToDashboard() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 350),
        pageBuilder: (context, animation, secondaryAnimation) => const MainNavigationScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  void _onLoginPressed() {
    ref.read(authProvider.notifier).loginAs(_selectedLoginRole);
    _navigateToDashboard();
  }

  void _oneTapLogin(UserRole role) {
    _onLoginRoleChanged(role);
    ref.read(authProvider.notifier).loginAs(role);
    _navigateToDashboard();
  }

  void _handleStudentTierSelection(SchoolTier tier) {
    if (tier == SchoolTier.primary || tier == SchoolTier.jhs) {
      AccessGuardDialog.show(
        context,
        tierAttempted: tier == SchoolTier.primary ? 'Primary (Basic 1–6)' : 'Junior High (JHS 1–3)',
        onSwitchToParent: () {
          _oneTapLogin(UserRole.parent);
        },
      );
    } else {
      _oneTapLogin(UserRole.shsStudent);
    }
  }

  void _handleSignUp() {
    if (_signUpNameController.text.trim().isEmpty || _signUpEmailController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your full name and institutional email.')),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Account provisioned for ${_signUpNameController.text.trim()}!'),
        backgroundColor: AppColors.emerald,
      ),
    );

    ref.read(authProvider.notifier).loginAs(_signUpRole);
    _navigateToDashboard();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Minimalist Institutional Header
                  Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: const Color(0xFF0F172A),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.school_rounded, color: Colors.white, size: 24),
                      ),
                      const SizedBox(width: 14),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'CLIFF EDUCATION',
                            style: GoogleFonts.outfit(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textPrimary,
                              letterSpacing: 0.5,
                            ),
                          ),
                          Text(
                            'Academic Management Portal',
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Segmented Tab Switcher (Sign In / Register)
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF1F5F9),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: _SegmentTab(
                            label: 'Sign In',
                            isSelected: _selectedTab == 0,
                            onTap: () => setState(() => _selectedTab = 0),
                          ),
                        ),
                        Expanded(
                          child: _SegmentTab(
                            label: 'Create Account',
                            isSelected: _selectedTab == 1,
                            onTap: () => setState(() => _selectedTab = 1),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 22),

                  if (_selectedTab == 0) _buildSignInView() else _buildRegisterView(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSignInView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Credentials Form
        Text(
          'Institutional Email or Index Number',
          style: GoogleFonts.inter(fontSize: 12.5, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: _loginEmailController,
          style: GoogleFonts.inter(fontSize: 14, color: AppColors.textPrimary),
          decoration: const InputDecoration(
            hintText: 'name@cliffschools.edu.gh',
            prefixIcon: Icon(Icons.mail_outline_rounded, size: 18, color: Color(0xFF64748B)),
          ),
        ),

        const SizedBox(height: 14),

        Text(
          'Password',
          style: GoogleFonts.inter(fontSize: 12.5, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: _loginPasswordController,
          obscureText: _obscureLoginPassword,
          style: GoogleFonts.inter(fontSize: 14, color: AppColors.textPrimary),
          decoration: InputDecoration(
            hintText: 'Enter your password',
            prefixIcon: const Icon(Icons.lock_outline_rounded, size: 18, color: Color(0xFF64748B)),
            suffixIcon: IconButton(
              icon: Icon(
                _obscureLoginPassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                color: const Color(0xFF64748B),
                size: 18,
              ),
              onPressed: () => setState(() => _obscureLoginPassword = !_obscureLoginPassword),
            ),
          ),
        ),

        const SizedBox(height: 12),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                SizedBox(
                  width: 20,
                  height: 20,
                  child: Checkbox(
                    value: _rememberMe,
                    activeColor: AppColors.primary,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                    onChanged: (val) => setState(() => _rememberMe = val ?? true),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  'Remember device',
                  style: GoogleFonts.inter(fontSize: 12, color: AppColors.textSecondary),
                ),
              ],
            ),
            TextButton(
              onPressed: () {},
              style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: const Size(50, 30)),
              child: Text(
                'Forgot password?',
                style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.primaryAccent),
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),

        ElevatedButton(
          onPressed: _onLoginPressed,
          child: Text('Sign In as ${_selectedLoginRole.label}'),
        ),

        const SizedBox(height: 24),

        // Workspace Demo Accounts Section
        Row(
          children: [
            const Expanded(child: Divider()),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Text(
                'WORKSPACE DEMO ACCOUNTS',
                style: GoogleFonts.inter(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textMuted,
                  letterSpacing: 0.6,
                ),
              ),
            ),
            const Expanded(child: Divider()),
          ],
        ),

        const SizedBox(height: 14),

        _EnterprisePersonaTile(
          name: 'Dr. Kwame Nkrumah Boateng',
          role: 'Headmaster / Super Admin',
          tag: 'ADMIN',
          avatarUrl: 'https://images.unsplash.com/photo-1560250097-0b93528c311a?w=150',
          onTap: () => _oneTapLogin(UserRole.admin),
        ),
        const SizedBox(height: 8),

        _EnterprisePersonaTile(
          name: 'Mr. Kwabena Asante (M.Sc)',
          role: 'Senior Physics & Form Master',
          tag: 'TEACHER',
          avatarUrl: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150',
          onTap: () => _oneTapLogin(UserRole.teacher),
        ),
        const SizedBox(height: 8),

        _EnterprisePersonaTile(
          name: 'Mrs. Akosua Mensah',
          role: 'Parent (3 Wards: Basic, JHS, SHS)',
          tag: 'PARENT',
          avatarUrl: 'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?w=150',
          onTap: () => _oneTapLogin(UserRole.parent),
        ),
        const SizedBox(height: 8),

        _EnterprisePersonaTile(
          name: 'Kofi Mensah',
          role: 'SHS 2 General Science Scholar',
          tag: 'SHS 2',
          avatarUrl: 'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?w=150',
          onTap: () => _oneTapLogin(UserRole.shsStudent),
        ),
        const SizedBox(height: 8),

        _EnterprisePersonaTile(
          name: 'Nana Kwesi Frimpong',
          role: 'Level 300 BSc Computer Science',
          tag: 'UNDERGRAD',
          avatarUrl: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=150',
          onTap: () => _oneTapLogin(UserRole.undergradStudent),
        ),

        const SizedBox(height: 18),

        // Policy Guard Check
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFFF8FAFC),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: Row(
            children: [
              const Icon(Icons.shield_outlined, size: 16, color: Color(0xFF64748B)),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Access Policy: Only SHS & University students have direct logins.',
                  style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF475569)),
                ),
              ),
              InkWell(
                onTap: () => _handleStudentTierSelection(SchoolTier.primary),
                child: Text(
                  'Test Policy',
                  style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.primaryAccent),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRegisterView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Full Name',
          style: GoogleFonts.inter(fontSize: 12.5, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: _signUpNameController,
          style: GoogleFonts.inter(fontSize: 14, color: AppColors.textPrimary),
          decoration: const InputDecoration(hintText: 'e.g. Samuel K. Mensah'),
        ),

        const SizedBox(height: 14),

        Text(
          'Institutional Email',
          style: GoogleFonts.inter(fontSize: 12.5, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: _signUpEmailController,
          style: GoogleFonts.inter(fontSize: 14, color: AppColors.textPrimary),
          decoration: const InputDecoration(hintText: 's.mensah@cliffschools.edu.gh'),
        ),

        const SizedBox(height: 14),

        Text(
          'Role Classification',
          style: GoogleFonts.inter(fontSize: 12.5, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            Expanded(
              child: _RoleChip(
                label: 'Parent',
                isSelected: _signUpRole == UserRole.parent,
                onTap: () => setState(() => _signUpRole = UserRole.parent),
              ),
            ),
            const SizedBox(width: 6),
            Expanded(
              child: _RoleChip(
                label: 'SHS',
                isSelected: _signUpRole == UserRole.shsStudent,
                onTap: () => setState(() => _signUpRole = UserRole.shsStudent),
              ),
            ),
            const SizedBox(width: 6),
            Expanded(
              child: _RoleChip(
                label: 'Undergrad',
                isSelected: _signUpRole == UserRole.undergradStudent,
                onTap: () => setState(() => _signUpRole = UserRole.undergradStudent),
              ),
            ),
            const SizedBox(width: 6),
            Expanded(
              child: _RoleChip(
                label: 'Teacher',
                isSelected: _signUpRole == UserRole.teacher,
                onTap: () => setState(() => _signUpRole = UserRole.teacher),
              ),
            ),
          ],
        ),

        const SizedBox(height: 14),

        Text(
          'Password',
          style: GoogleFonts.inter(fontSize: 12.5, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: _signUpPasswordController,
          obscureText: _obscureSignUpPassword,
          style: GoogleFonts.inter(fontSize: 14, color: AppColors.textPrimary),
          decoration: InputDecoration(
            hintText: 'Create a password (min. 8 characters)',
            suffixIcon: IconButton(
              icon: Icon(
                _obscureSignUpPassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                color: const Color(0xFF64748B),
                size: 18,
              ),
              onPressed: () => setState(() => _obscureSignUpPassword = !_obscureSignUpPassword),
            ),
          ),
        ),

        const SizedBox(height: 14),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 20,
              height: 20,
              child: Checkbox(
                value: _agreeToTerms,
                activeColor: AppColors.primary,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                onChanged: (val) => setState(() => _agreeToTerms = val ?? true),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                'I agree to the Institutional Data Protection & Academic Terms.',
                style: GoogleFonts.inter(fontSize: 11.5, color: const Color(0xFF475569)),
              ),
            ),
          ],
        ),

        const SizedBox(height: 18),

        ElevatedButton(
          onPressed: _handleSignUp,
          child: const Text('Provision Account'),
        ),
      ],
    );
  }
}

class _SegmentTab extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _SegmentTab({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 4,
                    offset: const Offset(0, 1),
                  ),
                ]
              : null,
        ),
        child: Center(
          child: Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 13,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              color: isSelected ? const Color(0xFF0F172A) : const Color(0xFF64748B),
            ),
          ),
        ),
      ),
    );
  }
}

class _EnterprisePersonaTile extends StatelessWidget {
  final String name;
  final String role;
  final String tag;
  final String avatarUrl;
  final VoidCallback onTap;

  const _EnterprisePersonaTile({
    required this.name,
    required this.role,
    required this.tag,
    required this.avatarUrl,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 16,
              backgroundImage: NetworkImage(avatarUrl),
              backgroundColor: const Color(0xFFE2E8F0),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF0F172A),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    role,
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      color: const Color(0xFF64748B),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Text(
                tag,
                style: GoogleFonts.inter(
                  fontSize: 9.5,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF475569),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RoleChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _RoleChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF0F172A) : const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? const Color(0xFF0F172A) : const Color(0xFFE2E8F0),
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 11.5,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              color: isSelected ? Colors.white : const Color(0xFF475569),
            ),
          ),
        ),
      ),
    );
  }
}
