import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/gen/assets.gen.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/shared_widgets/buttons/language_toggle_button.dart';
import 'dart:ui' as ui;

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final double height;
  final bool isCenterTitle;
  final bool showLanguageButton;
  final bool showTitle;
  final bool showBackArrow;

  const CustomAppBar({
    super.key,
    required this.title,
    this.actions,
    this.height = 65.0,
    this.isCenterTitle = true,
    this.showLanguageButton = true,
    this.showTitle = true,
    this.showBackArrow = true,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: ui.TextDirection.ltr,
      child: AppBar(
        automaticallyImplyLeading: false,
        surfaceTintColor: AppColors.bgColor,
        backgroundColor: AppColors.bgColor,
        elevation: 0,
        centerTitle: isCenterTitle,
        leading: showBackArrow
            ? IconButton(
                icon: Assets.icons.backArrow.svg(width: 18.w, height: 18.w),
                onPressed: () {
                  Navigator.pop(context);
                },
              )
            : null,
        title: null,
        actions: [
          if (showTitle)
            Padding(
              padding: EdgeInsets.only(right: 16.0.w),
              child: Center(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: Colors.white,
                      ),
                ),
              ),
            ),
          if (actions != null) ...actions!,
          if (showLanguageButton) const LanguageToggleButton(),
        ],
        shape: Border(
          bottom: BorderSide(
            color: AppColors.lineColor,
            width: 1.5.h,
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height);
}
