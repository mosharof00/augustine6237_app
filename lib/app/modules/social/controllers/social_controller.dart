import 'package:augustine6237/app/core/theme/app_color.dart';
import 'package:augustine6237/app/data/models/post_models/user_post_model.dart';
import 'package:augustine6237/app/data/repositories/profile_repository.dart';
import 'package:augustine6237/app/global/widgets/global_snackbar.dart';
import 'package:get/get.dart';

/// Home → Social tab (R-018): posts feed with like + create.
class SocialController extends GetxController {
  final IProfileRepository _profileRepo;

  SocialController([IProfileRepository? profileRepository])
      : _profileRepo = profileRepository ?? Get.find<IProfileRepository>();

  final posts = <UserPostModel>[].obs;
  final isLoading = false.obs;
  final isRefreshing = false.obs;
  final isCreating = false.obs;
  final hasError = false.obs;
  final caption = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchFeed();
  }

  Future<void> fetchFeed({bool refresh = false}) async {
    if (refresh) {
      isRefreshing.value = true;
    } else {
      isLoading.value = true;
    }
    hasError.value = false;
    try {
      final res = await _profileRepo.getSocialFeed();
      posts.assignAll(res);
    } catch (_) {
      hasError.value = true;
    } finally {
      isLoading.value = false;
      isRefreshing.value = false;
    }
  }

  Future<void> createPost() async {
    final text = caption.value.trim();
    if (text.isEmpty || isCreating.value) return;
    try {
      isCreating.value = true;
      final created = await _profileRepo.createPost(caption: text);
      caption.value = '';
      posts.insert(0, created);
      globalSnackBar(
        title: 'Posted',
        message: 'Your post is live on Social.',
        backgroundColor: AppColor.statusSuccess,
      );
    } catch (e) {
      globalSnackBar(
        title: 'Post failed',
        message: e.toString(),
        backgroundColor: AppColor.error,
      );
    } finally {
      isCreating.value = false;
    }
  }

  Future<void> toggleLike(String postId) async {
    final index = posts.indexWhere((p) => p.id == postId);
    if (index == -1) return;

    final current = posts[index];
    final wasLiked = current.isLiked;
    final newCount = wasLiked
        ? (current.likesCount > 0 ? current.likesCount - 1 : 0)
        : current.likesCount + 1;

    posts[index] = current.copyWith(
      isLiked: !wasLiked,
      likesCount: newCount,
    );

    try {
      final res = await _profileRepo.toggleLikePost(postId);
      if (res['data'] is Map<String, dynamic>) {
        final data = res['data'] as Map<String, dynamic>;
        posts[index] = current.copyWith(
          isLiked: data['is_liked'] as bool?,
          likesCount: (data['likes_count'] as num?)?.toInt(),
        );
      }
    } catch (_) {
      posts[index] = current;
    }
  }
}
