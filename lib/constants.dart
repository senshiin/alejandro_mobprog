import 'package:flutter/material.dart';

const String appName = 'N-wordbook'; // TODO: change this to your own app name

// ---------- PROFILE DATA (Enhancements 1 and 2) ----------
const String profileName = 'Alex Sen'; // TODO: your real name
const String profileFollowers = '1.2K'; // TODO: your own number
const String profileFollowing = '350'; // TODO: your own number
const String profilePhoto = 'assets/images/ethan.jpg'; // asset or https link
const String coverPhoto =
    'https://picsum.photos/id/1018/800/400'; // asset or https link

class AppColors {
  AppColors._();

  static const Color facebookBlue = Color(0xFF1877F2);
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color grey = Colors.grey;
  static const Color lightGrey = Color(0xFFF0F2F5);
  static const Color background = Color(0xFFF0F2F5);
}

/// Shows an image from an asset path OR a network link.
/// If the value is empty/null, or the image fails to load,
/// the fallback widget is shown instead.
Widget smartImage(
  String? path, {
  double? width,
  double? height,
  BoxFit fit = BoxFit.cover,
  Widget? fallback,
}) {
  final Widget placeholder =
      fallback ??
      Container(
        width: width,
        height: height,
        color: AppColors.lightGrey,
        alignment: Alignment.center,
        child: const Icon(
          Icons.image_not_supported_outlined,
          color: AppColors.grey,
        ),
      );

  final value = path?.trim() ?? '';
  if (value.isEmpty) return placeholder;

  if (value.startsWith('http://') || value.startsWith('https://')) {
    return Image.network(
      value,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (context, error, stackTrace) => placeholder,
    );
  }

  return Image.asset(
    value,
    width: width,
    height: height,
    fit: fit,
    errorBuilder: (context, error, stackTrace) => placeholder,
  );
}
