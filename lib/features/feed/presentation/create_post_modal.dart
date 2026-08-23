import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../auth/providers/auth_provider.dart';
import '../models/feed_post_model.dart';
import '../providers/feed_provider.dart';

class CreatePostModal extends ConsumerStatefulWidget {
  const CreatePostModal({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => const CreatePostModal(),
    );
  }

  @override
  ConsumerState<CreatePostModal> createState() => _CreatePostModalState();
}

class _CreatePostModalState extends ConsumerState<CreatePostModal> {
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  PostCategory _selectedCategory = PostCategory.moments;
  bool _includeVideo = false;

  void _onCategorySelected(PostCategory category, bool isAdmin) {
    if (category == PostCategory.videos && !isAdmin) {
      // Non-admin tried to select video reels!
      _showAdminOnlyVideoDialog();
      return;
    }
    setState(() {
      _selectedCategory = category;
      _includeVideo = (category == PostCategory.videos);
    });
  }

  void _showAdminOnlyVideoDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            const Icon(Icons.lock_rounded, color: Color(0xFFD97706), size: 22),
            const SizedBox(width: 8),
            Text(
              AppStrings.adminVideoOnlyTitle,
              style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        content: Text(
          AppStrings.adminVideoOnlyMessage,
          style: GoogleFonts.inter(fontSize: 13, color: AppColors.textSecondary, height: 1.4),
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            child: const Text('Understood'),
          ),
        ],
      ),
    );
  }

  void _submitPost() {
    if (_titleController.text.trim().isEmpty || _contentController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a title and description for your update.')),
      );
      return;
    }

    final user = ref.read(authProvider).currentUser;
    final newPost = FeedPost(
      id: 'post-${DateTime.now().millisecondsSinceEpoch}',
      authorName: user?.name ?? 'Staff Member',
      authorRole: user?.designation ?? (user?.isAdmin == true ? 'Headmaster' : 'Teacher'),
      authorAvatar: user?.avatarUrl ?? 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150',
      timestamp: 'Just now',
      title: _titleController.text.trim(),
      content: _contentController.text.trim(),
      category: _selectedCategory,
      imageUrl: _includeVideo ? null : 'https://images.unsplash.com/photo-1509062522246-3755977927d7?w=800',
      videoUrl: _includeVideo
          ? 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4'
          : null,
      videoThumbnail:
          _includeVideo ? 'https://images.unsplash.com/photo-1577495508048-b635879837f1?w=800' : null,
      videoDuration: _includeVideo ? '01:45' : null,
    );

    ref.read(feedProvider.notifier).addPost(newPost);
    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Update published to Community Feed successfully!'),
        backgroundColor: AppColors.emerald,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authProvider).currentUser;
    final isAdmin = user?.isAdmin == true;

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
            const SizedBox(height: 14),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Post Community Update',
                  style: GoogleFonts.outfit(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close_rounded, size: 20),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Category Chips
            Text(
              'SELECT UPDATE TYPE',
              style: GoogleFonts.inter(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: AppColors.textMuted,
                letterSpacing: 0.6,
              ),
            ),
            const SizedBox(height: 8),

            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _CategoryChip(
                  label: '📢 Notices',
                  isSelected: _selectedCategory == PostCategory.notices,
                  onTap: () => _onCategorySelected(PostCategory.notices, isAdmin),
                ),
                _CategoryChip(
                  label: '📸 Photo Moments',
                  isSelected: _selectedCategory == PostCategory.moments,
                  onTap: () => _onCategorySelected(PostCategory.moments, isAdmin),
                ),
                _CategoryChip(
                  label: '🎥 Video Reels ${isAdmin ? "" : "👑"}',
                  isSelected: _selectedCategory == PostCategory.videos,
                  color: const Color(0xFFEF4444),
                  onTap: () => _onCategorySelected(PostCategory.videos, isAdmin),
                ),
                _CategoryChip(
                  label: '🏆 Sports',
                  isSelected: _selectedCategory == PostCategory.sports,
                  onTap: () => _onCategorySelected(PostCategory.sports, isAdmin),
                ),
              ],
            ),

            if (!isAdmin && _selectedCategory != PostCategory.videos) ...[
              const SizedBox(height: 8),
              Text(
                'Note: Video reel uploads are restricted to School Administrators & Headmasters.',
                style: GoogleFonts.inter(fontSize: 10.5, color: const Color(0xFFB45309)),
              ),
            ],

            const SizedBox(height: 16),

            // Input Fields
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                hintText: 'Headline or Announcement Title',
                fillColor: AppColors.surfaceVariant,
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              style: GoogleFonts.outfit(fontWeight: FontWeight.w600, fontSize: 15),
            ),
            const SizedBox(height: 12),

            TextField(
              controller: _contentController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: 'Write the details of your update...',
                fillColor: AppColors.surfaceVariant,
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              style: GoogleFonts.inter(fontSize: 13.5),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _submitPost,
                icon: const Icon(Icons.send_rounded, size: 18),
                label: const Text('Publish Update to School Feed'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final Color? color;
  final VoidCallback onTap;

  const _CategoryChip({
    required this.label,
    required this.isSelected,
    this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final activeColor = color ?? AppColors.primary;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? activeColor : AppColors.surfaceVariant,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? activeColor : AppColors.border,
          ),
        ),
        child: Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            color: isSelected ? Colors.white : AppColors.textPrimary,
          ),
        ),
      ),
    );
  }
}
