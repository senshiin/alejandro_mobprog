import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

// One post in the newsfeed: avatar, name, date, post text,
// an optional image, and the like, comment, and share row.
// Enhancement 1: the image area is its own widget (PostImage, uses Image).
// Enhancement 2: the avatar is a CircleAvatar with a profile image.
// Enhancement 3: Like, Comment, and Share are widget-based buttons.

class NewsFeedCard extends StatelessWidget {
  const NewsFeedCard({
    super.key,
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    required this.onLike,
    this.liked = false,
    this.avatarAsset,
    this.imageAsset,
  });

  final String authorName;
  final String date;
  final String text;
  final int likes;
  final bool liked;
  final String? avatarAsset;
  final String? imageAsset;
  final VoidCallback onLike;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
      color: AppColors.white,
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Avatar, name, and date.
            Row(
              children: [
                // Enhancement 2: profile image in a CircleAvatar.
                // Falls back to the person icon if there is no image.
                CircleAvatar(
                  radius: 20.r,
                  backgroundColor: AppColors.lightGrey,
                  backgroundImage:
                      avatarAsset != null ? AssetImage(avatarAsset!) : null,
                  child: avatarAsset == null
                      ? const Icon(Icons.person, color: AppColors.grey)
                      : null,
                ),
                SizedBox(width: 10.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: authorName,
                      fontWeight: FontWeight.bold,
                    ),
                    CustomText(
                      text: date,
                      fontSize: 13,
                      color: AppColors.grey,
                    ),
                  ],
                ),
                const Spacer(),
                const Icon(Icons.more_horiz, color: AppColors.grey),
              ],
            ),
            SizedBox(height: 10.h),
            // Post text.
            CustomText(text: text),
            SizedBox(height: 10.h),
            // Enhancement 1: the image area is a widget. It is drawn only
            // when the post has an image (imageAsset is not null).
            if (imageAsset != null) PostImage(imageAsset: imageAsset!),
            SizedBox(height: 10.h),
            // Likes, comments, and shares count.
            Row(
              children: [
                const Icon(
                  Icons.thumb_up,
                  color: AppColors.facebookBlue,
                  size: 18,
                ),
                SizedBox(width: 4.w),
                CustomText(text: '$likes'),
                const Spacer(),
                const CustomText(
                  text: '42 Comments   5 Shares',
                  fontSize: 13,
                  color: AppColors.grey,
                ),
              ],
            ),
            const Divider(),
            // Enhancement 3: widget-based Like, Comment, and Share buttons.
            Row(
              children: [
                ActionButton(
                  icon: liked ? Icons.thumb_up : Icons.thumb_up_outlined,
                  label: 'Like',
                  active: liked,
                  onTap: onLike,
                ),
                ActionButton(
                  icon: Icons.comment_outlined,
                  label: 'Comment',
                  onTap: () {},
                ),
                ActionButton(
                  icon: Icons.share_outlined,
                  label: 'Share',
                  onTap: () {},
                ),
              ],
            ),
            SizedBox(height: 8.h),
            // Write a comment field.
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: AppColors.lightGrey,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: const CustomText(
                text: 'Write a comment...',
                color: AppColors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Enhancement 1: the area for the post image, built with the Image widget.
/// If the image file is missing, a grey placeholder shows instead of a crash.
class PostImage extends StatelessWidget {
  const PostImage({super.key, required this.imageAsset});

  final String imageAsset;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8.r),
      child: Image.asset(
        imageAsset,
        width: double.infinity,
        height: 200.h,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: double.infinity,
            height: 200.h,
            color: AppColors.lightGrey,
            alignment: Alignment.center,
            child: const CustomText(
              text: 'Post image',
              color: AppColors.grey,
            ),
          );
        },
      ),
    );
  }
}

/// Enhancement 3: a reusable Like / Comment / Share button widget.
/// Turns Facebook blue when active (for example, a liked post).
class ActionButton extends StatelessWidget {
  const ActionButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.active = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final color = active ? AppColors.facebookBlue : AppColors.grey;
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(6.r),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 8.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 20),
              SizedBox(width: 6.w),
              CustomText(
                text: label,
                color: color,
                fontWeight: active ? FontWeight.bold : FontWeight.normal,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
