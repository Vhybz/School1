import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/feed_post_model.dart';

final List<FeedPost> _initialPosts = [
  const FeedPost(
    id: 'post-001',
    authorName: 'Dr. Kwame Nkrumah Boateng',
    authorRole: 'Headmaster / Principal',
    authorAvatar: 'https://images.unsplash.com/photo-1560250097-0b93528c311a?w=150',
    timestamp: '1 hour ago',
    title: '🎥 69th Ghana Independence Day Parade Rehearsal & Choir Video',
    content:
        'Watch our talented CLIFF Senior High Brass Band and Junior Choir perform traditional patriotic melodies during this morning\'s joint campus rehearsal at Airport Hills. Proud of their discipline and musical excellence!',
    category: PostCategory.videos,
    videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
    videoThumbnail: 'https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4?w=800',
    videoDuration: '03:15',
    isPinned: true,
    likesCount: 184,
    commentsCount: 34,
  ),
  const FeedPost(
    id: 'post-002',
    authorName: 'Dr. Kwame Nkrumah Boateng',
    authorRole: 'Headmaster / Principal',
    authorAvatar: 'https://images.unsplash.com/photo-1560250097-0b93528c311a?w=150',
    timestamp: '3 hours ago',
    title: '🎥 Highlights: National Science & Maths Quiz (NSMQ) Prelims Victory!',
    content:
        'Hearty congratulations to the CLIFF Royal Senior High NSMQ team for securing 68 points against rival schools in today\'s Greater Accra Regional qualifiers. Watch the thrilling final round problem-of-the-day solving below!',
    category: PostCategory.videos,
    videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4',
    videoThumbnail: 'https://images.unsplash.com/photo-1577495508048-b635879837f1?w=800',
    videoDuration: '02:45',
    likesCount: 242,
    commentsCount: 52,
  ),
  const FeedPost(
    id: 'post-003',
    authorName: 'Robotics & STEM Club Master',
    authorRole: 'Science & Technology Dept',
    authorAvatar: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150',
    timestamp: '5 hours ago',
    title: '📸 CLIFF Robotics Club: Solar IoT Irrigation System Prototype',
    content:
        'Our SHS 2 & JHS 3 STEM innovators unveiled their Arduino-powered automated soil moisture sensor and drip irrigation unit for the school farm project. Preparing for the Ghana National STEM Innovation Expo!',
    category: PostCategory.moments,
    imageUrl: 'https://images.unsplash.com/photo-1485827404703-89b55fcc595e?w=800',
    likesCount: 128,
    commentsCount: 22,
  ),
  const FeedPost(
    id: 'post-004',
    authorName: 'Mr. Kwabena Asante',
    authorRole: 'Senior Physics Master',
    authorAvatar: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150',
    timestamp: 'Yesterday',
    title: '📸 Hands-on Optics & Laser Diffraction Lab (SHS 2 Science A)',
    content:
        'Great engagement today as our Form 2 General Science scholars calibrated optical benches and calculated the wavelength of monochromatic red laser beams. Practical science at its finest!',
    category: PostCategory.moments,
    imageUrl: 'https://images.unsplash.com/photo-1582719508461-905c673771fd?w=800',
    likesCount: 96,
    commentsCount: 19,
  ),
  const FeedPost(
    id: 'post-005',
    authorName: 'Academic Directorate',
    authorRole: 'Official Notice',
    authorAvatar: 'https://images.unsplash.com/photo-1523240795612-9a054b0db644?w=150',
    timestamp: '2 days ago',
    title: '📢 WASSCE 2026 Mid-Semester Mock Examination Timetable Released',
    content:
        'All SHS 3 candidates and Form 2 students are informed that the standardized terminal mock exams commence on Monday, March 2nd. Study rooms at the Mmeredane Annex library will remain open until 8:30 PM.',
    category: PostCategory.notices,
    imageUrl: 'https://images.unsplash.com/photo-1434030216411-0b793f4b4173?w=800',
    likesCount: 89,
    commentsCount: 14,
  ),
  const FeedPost(
    id: 'post-006',
    authorName: 'Sports & Athletics Dept',
    authorRole: 'House Master',
    authorAvatar: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150',
    timestamp: '3 days ago',
    title: '🏆 Inter-House Athletics Championship 2026: Prempeh House Triumphs!',
    content:
        'Prempeh House clinched gold in both the 4x100m relay and High Jump finals, edging out Yaa Asantewaa and Osei Tutu houses. Full medal table posted on campus notice boards.',
    category: PostCategory.sports,
    imageUrl: 'https://images.unsplash.com/photo-1461896836934-ffe607ba8211?w=800',
    likesCount: 215,
    commentsCount: 43,
  ),
];

class FeedState {
  final List<FeedPost> posts;
  final PostCategory selectedCategory;
  final bool isLoading;

  const FeedState({
    required this.posts,
    this.selectedCategory = PostCategory.all,
    this.isLoading = false,
  });

  List<FeedPost> get filteredPosts {
    if (selectedCategory == PostCategory.all) return posts;
    return posts.where((p) => p.category == selectedCategory).toList();
  }

  FeedState copyWith({
    List<FeedPost>? posts,
    PostCategory? selectedCategory,
    bool? isLoading,
  }) {
    return FeedState(
      posts: posts ?? this.posts,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class FeedNotifier extends StateNotifier<FeedState> {
  FeedNotifier() : super(FeedState(posts: _initialPosts));

  void selectCategory(PostCategory category) {
    state = state.copyWith(selectedCategory: category);
  }

  void toggleLike(String postId) {
    final updated = state.posts.map((post) {
      if (post.id == postId) {
        final isLiked = !post.isLiked;
        return post.copyWith(
          isLiked: isLiked,
          likesCount: post.likesCount + (isLiked ? 1 : -1),
        );
      }
      return post;
    }).toList();

    state = state.copyWith(posts: updated);
  }

  void addPost(FeedPost post) {
    state = state.copyWith(posts: [post, ...state.posts]);
  }
}

final feedProvider = StateNotifierProvider<FeedNotifier, FeedState>((ref) {
  return FeedNotifier();
});
