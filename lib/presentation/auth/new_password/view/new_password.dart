import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../../core/constansts/color_manger.dart';
import '../../../../core/route/route_manager.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../viewModel/new_password_view_model.dart';

class NewPassword extends StatefulWidget {
  const NewPassword({super.key});

  @override
  State<NewPassword> createState() => _NewPasswordState();
}

class _NewPasswordState extends State<NewPassword> {
  @override
  Widget build(BuildContext context) {
    final vm = context.watch<NewPasswordViewModel>();
    return Scaffold(
      body:Padding(
        padding:EdgeInsets.symmetric(horizontal:16.w,vertical:220.w),
        child: Column(
          crossAxisAlignment:CrossAxisAlignment.start,
          children:[
            Text(
              "Set Your New Password",
              style: TextStyle(
                fontSize: 30.sp,
                fontWeight: FontWeight.w500,
                color: ColorManager.primaryText,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              "Create a secure password to protect your account and get started seamlessly!",
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                color: ColorManager.secondaryText,
              ),
            ),
            SizedBox(height: 23.h),
            Text(
              "New Password",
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
              "New Confirm password",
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
            CustomButton(
              text: "Continue ",
              onTap: () {
                Navigator.pushReplacementNamed(
                  context,
                  RouteNames.home,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
