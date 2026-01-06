import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constansts/color_manger.dart';
import '../../../../core/route/route_manager.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';

class VerifyEmail extends StatefulWidget {
  const VerifyEmail({super.key});

  @override
  State<VerifyEmail> createState() => _VerifyEmailState();
}

class _VerifyEmailState extends State<VerifyEmail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Padding(
        padding:EdgeInsets.symmetric(horizontal:16.w,vertical:250.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Verify Your Email",
              style: TextStyle(
                fontSize: 30.sp,
                fontWeight: FontWeight.w500,
                color: ColorManager.primaryText,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              "We'll send a verification code to this email to confirm your account.",
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                color: ColorManager.secondaryText,
              ),
            ),
            SizedBox(height: 23.h),
            Text(
              "Email Address",
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: ColorManager.primaryText,
              ),
            ),
            SizedBox(height: 6.h),
            CustomFromField(),
            SizedBox(height:60.h),
            CustomButton(
              text: "Send ",
              onTap: () {
                Navigator.pushReplacementNamed(
                  context,
                  RouteNames.verifyOtp,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
