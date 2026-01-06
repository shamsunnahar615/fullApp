import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../../core/constansts/color_manger.dart';
import '../../../../core/constansts/image_manager.dart';
import '../../../../core/route/route_manager.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_checkbox.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../viewmodel/signup_viewmodel.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  @override
  Widget build(BuildContext context) {
    final vm = context.watch<SignupViewmodel>();

    return Scaffold(
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 60.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Create Your Account",
                style: TextStyle(
                  fontSize: 30.sp,
                  fontWeight: FontWeight.w500,
                  color: ColorManager.primaryText,
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                "Join Task Manager today — organize better, work smarter, and stay in control of your day.",
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  color: ColorManager.secondaryText,
                ),
              ),
              SizedBox(height: 23.h),
              Text(
                "First Name",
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
                "Last Name",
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
                "Address",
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
              CustomFromField(
                isSecured: vm.isSecured,
                suffixIcon: IconButton(
                  onPressed: () {
                    vm.togglePassword();
                  },
                  icon: Icon(
                    vm.isSecured ? Icons.visibility_off : Icons.visibility,
                  ),
                ),
              ),
              SizedBox(height: 23.h),
              Text(
                "Confirm password",
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: ColorManager.primaryText,
                ),
              ),
              SizedBox(height: 6.h),
              CustomFromField(
                isSecured: vm.isSecured,
                suffixIcon: IconButton(
                  onPressed: () {
                    vm.togglePassword();
                  },
                  icon: Icon(
                    vm.isSecured ? Icons.visibility_off : Icons.visibility,
                  ),
                ),
              ),
              Row(
                children: [
                  CustomCheckbox(
                    value: vm.isChecked,
                    onChanged: (value) {
                      vm.toggleCheck(value!);
                    },
                  ),
                  Text(
                    "I agree to the and Privacy Policy.",
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff344054),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 23.h),
              Row(
                children: [
                  Image(image: AssetImage(ImageManager.line), width: 148.w),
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
                  Image(image: AssetImage(ImageManager.line), width: 148.w),
                ],
              ),
              SizedBox(height: 23.h),
              Row(
                children: [
                  Text(
                    "Already have an account?",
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
                        RouteNames.loginScreen,
                      );
                    },
                    child: Text(
                      "log in",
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
                text: "Continue ",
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
      ),
    );
  }
}
