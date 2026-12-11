import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'custom_text.dart';

class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
    this.icon,
    this.showMore = false,
  });

  final String name;
  final String post;
  final String description;
  final String? imageUrl; // asset path or https link, may be empty
  final Widget? icon; // optional icon instead of an image
  final bool showMore; // shows the "..." icon on the right

  @override
  Widget build(BuildContext context) {
    final double size = ScreenUtil().setSp(50);

    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          icon ??
              ClipOval(
                child: smartImage(
                  imageUrl,
                  width: size,
                  height: size,
                  fallback: Icon(Icons.person, size: size),
                ),
              ),
          SizedBox(width: ScreenUtil().setWidth(10)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(20),
                  color: Colors.black,
                  fontWeight: FontWeight.w800,
                ),
                CustomText(
                  text: post,
                  fontSize: ScreenUtil().setSp(13),
                  color: Colors.black,
                ),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.black,
                ),
              ],
            ),
          ),
          if (showMore) const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}
