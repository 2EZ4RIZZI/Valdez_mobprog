import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';
import 'image_source.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    required this.avatarImage,
  });

  final String name;
  final String post;
  final String description;
  final String avatarImage;

  @override
  Widget build(BuildContext context) {
    final avatarProvider = imageProviderForSource(avatarImage);
    return Container(
      color: AppColors.surface,
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          ClipOval(
            child: Container(
              width: 50.r,
              height: 50.r,
              color: AppColors.fieldSurface,
              child: avatarProvider == null
                  ? const Icon(Icons.person, color: AppColors.textSecondary)
                  : Image(
                      image: avatarProvider,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(
                          Icons.person,
                          color: AppColors.textSecondary,
                        );
                      },
                    ),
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
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w800,
                ),
                CustomText(
                  text: 'Posted: $post',
                  fontSize: ScreenUtil().setSp(13),
                  color: AppColors.textPrimary,
                ),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: AppColors.textPrimary,
                ),
              ],
            ),
          ),
          const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}
