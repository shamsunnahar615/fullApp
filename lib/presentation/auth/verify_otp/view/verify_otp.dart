import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinput/pinput.dart';
import '../../../../core/constansts/color_manger.dart';
import '../../../../core/route/route_manager.dart';
import '../../../../core/widgets/custom_button.dart';

class VerifyOtp extends StatefulWidget {
  const VerifyOtp({super.key});

  @override
  State<VerifyOtp> createState() => _VerifyOtpState();
}

class _VerifyOtpState extends State<VerifyOtp> {
  //=====================Pinput======================
  final defaultpinTheme = PinTheme(
    height: 46.h,
    width: 46.w,
    textStyle: TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w700,
      color: Color(0xff000000),
    ),
    decoration: BoxDecoration(
      color: ColorManager.softBrand,
      borderRadius: BorderRadius.circular(6.r),
      border: Border.all(color: Color(0xFFEAECF0)),
      boxShadow: [
        BoxShadow(
          color: Color(0x1A000000),
          offset: Offset(1, 1),
          blurRadius: 24,
          spreadRadius: 0,
        ),
      ],
    ),
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 260.w),
        child: Column(
          children: [
            Text(
              "6-digit code",
              style: TextStyle(
                fontSize: 30.sp,
                fontWeight: FontWeight.w500,
                color: ColorManager.primaryText,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              "Please enter the code we've sent to michelle.rivera@example.com",
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                color: ColorManager.secondaryText,
              ),
            ),
            SizedBox(height: 23.h),
            Pinput(
              length: 6,
              disabledPinTheme: defaultpinTheme,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              focusedPinTheme: defaultpinTheme.copyWith(
                decoration: BoxDecoration(
                  border: Border.all(color: Color(0xffD7D7D7)),
                ),
              ),
              onCompleted: (pid) => debugPrint(pid),
            ),
            SizedBox(height: 60.h),
            CustomButton(
              text: "Continue ",
              onTap: () {
                Navigator.pushReplacementNamed(context, RouteNames.newPassword);
              },
            ),
          ],
        ),
      ),
    );
  }
}
