import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class NavItemWidget extends StatelessWidget {
  final String icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final Color mainColor;

  const NavItemWidget({
    super.key,
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
    required this.mainColor,
  });

  @override
  Widget build(BuildContext context) {
    // Dynamically calculate font size based on screen width
    double dynamicFontSize = MediaQuery.of(context).size.width * 0.03;

    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedScale(
              duration: const Duration(milliseconds: 200),
              scale: isSelected ? 1.2 : 1.0, // Scale up when selected
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: SvgPicture.asset(
                  icon,
                  key: ValueKey<bool>(isSelected),
                  height: 24.sp,
                  width: 24.sp,
                  colorFilter: ColorFilter.mode(
                    isSelected ? mainColor : Colors.grey,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
            SizedBox(height: 5.h),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              style: TextStyle(
                color: isSelected ? mainColor : Colors.grey,
                fontSize: dynamicFontSize, // Use dynamic font size
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
              child: Text(label),
            ),
          ],
        ),
      ),
    );
  }
}
