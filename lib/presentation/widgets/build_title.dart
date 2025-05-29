import 'package:exodus_diver/core/constants/app/app_colors.dart';
import 'package:flutter/material.dart';

import '../../core/constants/app/app_sizes.dart';
import '../../core/theme/text_style.dart';

class TitleTextWidget extends StatelessWidget {
  final String title;
  final bool usePadding;
  final IconData? icon;

  const TitleTextWidget({
    super.key,
    required this.title,
    this.icon,
    this.usePadding = true,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          usePadding ? AppSizes.paddingHorizontalExtraMedium : EdgeInsets.zero,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: AppText.bodySemiBold),
          if (icon != null)
            Container(
              height: 32,
              width: 32,
              decoration: BoxDecoration(
                color: AppColors.secondary,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Icon(icon, size: 20, color: AppColors.background),
            ),
        ],
      ),
    );
  }
}
