import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:new_app/core/constansts/color_manger.dart';

class CustomButton extends StatelessWidget {
  void Function()? onTap;
  String? text;
  TextStyle? style;
  double? height;
  double? width;
  IconData? icon;

  CustomButton({
    super.key,
    this.onTap,
    this.text,
    this.style,
    this.height,
    this.width,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 44.h,
        width: double.maxFinite,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6.r),
          color: ColorManager.brandColor,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              text ?? "",
              style: TextStyle(
                fontStyle: FontStyle.normal,
                fontWeight: FontWeight.w600,
                fontSize: 14.sp,
                color: Color(0xffFFFFFF),
              ),
            ),
            Icon(icon, color: Color(0xffFFFFFF), size: 16),
          ],
        ),
      ),
    );
  }
}
