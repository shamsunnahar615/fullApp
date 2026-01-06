import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:new_app/core/constansts/color_manger.dart';
import 'package:new_app/core/constansts/image_manager.dart';
import 'package:new_app/core/widgets/custom_button.dart';
import 'package:new_app/core/widgets/custom_checkbox.dart';
import 'package:provider/provider.dart';
import '../../../../core/route/route_manager.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../viewmodel/login_viewmodel.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    final vm = context.watch<LoginViewmodel>();
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 200),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              "Welcome Back!",
              style: TextStyle(
                fontSize: 30.sp,
                fontWeight: FontWeight.w500,
                color: ColorManager.primaryText,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              "Stay productive and take control of your tasks.",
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
            SizedBox(height: 23.h),
            Text(
              "PassWord",
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: ColorManager.primaryText,
              ),
            ),
            SizedBox(height: 6.h),
            CustomFromField(),
            Row(
              children: [
                CustomCheckbox(
                  value: vm.isChecked,
                  onChanged: (value) {
                    vm.toggle(value!);
                  },
                ),
                Text(
                  "Remember me",
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff344054),
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Image(image: AssetImage(ImageManager.line), width: 150.w),
                SizedBox(width: 5.w),
                Text(
                  "OR",
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: Color(0xff0A0E23),
                  ),
                ),
                SizedBox(width: 5.w),
                Image(image: AssetImage(ImageManager.line), width: 150.w),
              ],
            ),
            SizedBox(height: 23.h),
            Row(
              children: [
                Text(
                  "Don’t have an account?",
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff344054),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pushReplacementNamed(
                        context,
                        RouteNames.signupScreen);
                  },
                  child: Text(
                    " Sign Up",
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: ColorManager.brandColor,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 23.h),
            CustomButton(
              text: "Next",
              onTap: () {
                Navigator.pushReplacementNamed(
                  context,
                  RouteNames.verifyEmail,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
