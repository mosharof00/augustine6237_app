import 'package:augustine6237/app/core/extensions/sizedbox_extension.dart';
import 'package:augustine6237/app/core/extensions/text_style_extension.dart';
import 'package:augustine6237/app/core/theme/app_color.dart';
import 'package:augustine6237/app/data/models/post_models/user_post_model.dart';
import 'package:augustine6237/app/global/widgets/app_text.dart';
import 'package:augustine6237/app/modules/social/controllers/social_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

/// Home → Social tab — posts only (R-018).
class SocialView extends GetView<SocialController> {
  const SocialView({super.key});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColor.background,
      child: Obx(() {
        if (controller.isLoading.value && controller.posts.isEmpty) {
          return const Center(
            child: CircularProgressIndicator(color: AppColor.brand),
          );
        }

        if (controller.hasError.value && controller.posts.isEmpty) {
          return _EmptyState(
            title: 'Couldn’t load Social',
            body: 'Check the API is running, then try again.',
            actionLabel: 'Retry',
            onAction: () => controller.fetchFeed(),
          );
        }

        return RefreshIndicator(
          color: AppColor.brand,
          onRefresh: () => controller.fetchFeed(refresh: true),
          child: ListView(
            padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 24.h),
            children: [
              _ComposeCard(controller: controller),
              12.height,
              Row(
                children: [
                  AppText(
                    '${controller.posts.length} post${controller.posts.length == 1 ? '' : 's'}',
                    style: context.bodySmall.copyWith(
                      color: AppColor.textSecondary,
                    ),
                  ),
                  const Spacer(),
                  if (controller.isRefreshing.value)
                    SizedBox(
                      width: 14.w,
                      height: 14.w,
                      child: const CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColor.brand,
                      ),
                    ),
                ],
              ),
              12.height,
              if (controller.posts.isEmpty)
                _EmptyState(
                  title: 'No posts yet',
                  body:
                      'Share a caption above, or follow bettors so their posts show here.',
                )
              else
                ...controller.posts.map(
                  (post) => Padding(
                    padding: EdgeInsets.only(bottom: 12.h),
                    child: _PostCard(
                      post: post,
                      onLike: () => controller.toggleLike(post.id),
                    ),
                  ),
                ),
            ],
          ),
        );
      }),
    );
  }
}

class _ComposeCard extends StatefulWidget {
  const _ComposeCard({required this.controller});

  final SocialController controller;

  @override
  State<_ComposeCard> createState() => _ComposeCardState();
}

class _ComposeCardState extends State<_ComposeCard> {
  late final TextEditingController _captionCtrl;

  @override
  void initState() {
    super.initState();
    _captionCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _captionCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    await widget.controller.createPost();
    if (widget.controller.caption.value.isEmpty) {
      _captionCtrl.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: AppColor.surface,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: AppColor.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppText(
            'NEW POST',
            style: context.labelSmall.copyWith(
              color: AppColor.textSecondary,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
            ),
          ),
          8.height,
          TextField(
            controller: _captionCtrl,
            onChanged: (value) => widget.controller.caption.value = value,
            maxLines: 3,
            style: TextStyle(
              color: AppColor.textPrimary,
              fontSize: 14.sp,
            ),
            decoration: InputDecoration(
              hintText: 'Share something — stays on Social, never in Bets.',
              hintStyle: TextStyle(
                color: AppColor.textDim,
                fontSize: 13.sp,
              ),
              filled: true,
              fillColor: AppColor.surfaceSubtle,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14.r),
                borderSide: BorderSide.none,
              ),
              contentPadding: EdgeInsets.all(12.w),
            ),
          ),
          10.height,
          Align(
            alignment: Alignment.centerRight,
            child: Obx(() {
              final canPost =
                  widget.controller.caption.value.trim().isNotEmpty &&
                      !widget.controller.isCreating.value;
              return GestureDetector(
                onTap: canPost ? _submit : null,
                child: Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                  decoration: BoxDecoration(
                    gradient: canPost ? AppColor.brandGradient : null,
                    color: canPost ? null : AppColor.surfaceSubtle,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: AppText(
                    widget.controller.isCreating.value ? 'Posting…' : 'Post',
                    style: context.labelLarge.copyWith(
                      color: canPost ? AppColor.white : AppColor.textDim,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

class _PostCard extends StatelessWidget {
  const _PostCard({required this.post, required this.onLike});

  final UserPostModel post;
  final VoidCallback onLike;

  @override
  Widget build(BuildContext context) {
    final initial = (post.author?.name.trim().isNotEmpty == true)
        ? post.author!.name.trim()[0].toUpperCase()
        : 'M';
    final when = post.createdAt != null && post.createdAt!.isNotEmpty
        ? _formatWhen(post.createdAt!)
        : '';

    return Container(
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: AppColor.surface,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: AppColor.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40.w,
                height: 40.w,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: AppColor.brandGradient,
                ),
                child: Text(
                  initial,
                  style: TextStyle(
                    color: AppColor.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 14.sp,
                  ),
                ),
              ),
              10.width,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      post.author?.name.isNotEmpty == true
                          ? post.author!.name
                          : 'Meggram user',
                      style: context.titleSmall.copyWith(
                        color: AppColor.textPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    AppText(
                      [
                        if (post.author?.username != null &&
                            post.author!.username!.isNotEmpty)
                          '@${post.author!.username}',
                        if (when.isNotEmpty) when,
                      ].join(' · '),
                      style: context.bodySmall.copyWith(
                        color: AppColor.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (post.caption.isNotEmpty) ...[
            12.height,
            AppText(
              post.caption,
              style: context.bodyMedium.copyWith(
                color: AppColor.textPrimary,
                height: 1.4,
              ),
            ),
          ],
          if (post.imageUrl != null && post.imageUrl!.isNotEmpty) ...[
            12.height,
            ClipRRect(
              borderRadius: BorderRadius.circular(14.r),
              child: Image.network(
                post.imageUrl!,
                height: 180.h,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  height: 120.h,
                  color: AppColor.surfaceSubtle,
                  child: const Center(
                    child: Icon(Icons.broken_image, color: AppColor.textDim),
                  ),
                ),
              ),
            ),
          ],
          12.height,
          Row(
            children: [
              GestureDetector(
                onTap: onLike,
                child: Row(
                  children: [
                    Icon(
                      post.isLiked ? Icons.favorite : Icons.favorite_border,
                      size: 18.sp,
                      color: post.isLiked
                          ? AppColor.brand
                          : AppColor.textSecondary,
                    ),
                    6.width,
                    AppText(
                      '${post.likesCount}',
                      style: context.labelLarge.copyWith(
                        color: post.isLiked
                            ? AppColor.brand
                            : AppColor.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              16.width,
              AppText(
                '${post.commentsCount} comments',
                style: context.bodySmall.copyWith(
                  color: AppColor.textDim,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatWhen(String raw) {
    try {
      final dt = DateTime.parse(raw).toLocal();
      const months = [
        'Jan',
        'Feb',
        'Mar',
        'Apr',
        'May',
        'Jun',
        'Jul',
        'Aug',
        'Sep',
        'Oct',
        'Nov',
        'Dec',
      ];
      final h = dt.hour.toString().padLeft(2, '0');
      final m = dt.minute.toString().padLeft(2, '0');
      return '${months[dt.month - 1]} ${dt.day}, $h:$m';
    } catch (_) {
      return '';
    }
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({
    required this.title,
    required this.body,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String body;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 48.h, horizontal: 8.w),
      child: Column(
        children: [
          Container(
            width: 64.w,
            height: 64.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: AppColor.brandGradient,
            ),
            child: Icon(
              Icons.forum_rounded,
              color: AppColor.white,
              size: 28.sp,
            ),
          ),
          16.height,
          AppText(
            title,
            textAlign: TextAlign.center,
            style: context.titleMedium.copyWith(
              color: AppColor.textPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
          8.height,
          AppText(
            body,
            textAlign: TextAlign.center,
            style: context.bodyMedium.copyWith(
              color: AppColor.textSecondary,
              height: 1.4,
            ),
          ),
          if (actionLabel != null && onAction != null) ...[
            16.height,
            TextButton(
              onPressed: onAction,
              child: Text(
                actionLabel!,
                style: const TextStyle(
                  color: AppColor.brand,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
