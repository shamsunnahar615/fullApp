import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../core/constansts/color_manger.dart';
import '../../../core/route/route_manager.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../auth/signup/viewmodel/signup_viewmodel.dart';

class ChangePassword extends StatefulWidget {
  const ChangePassword({super.key});

  @override
  State<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {
  @override
  Widget build(BuildContext context) {
    final vm = context.watch<SignupViewmodel>();
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Change Password",
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w500,
            color: ColorManager.primaryText,
          ),
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_new_rounded),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical:30.w),
        child: Column(
          crossAxisAlignment:CrossAxisAlignment.start,
          children: [
            Text(
              "Type Password",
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
              "New password",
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
              text: "Update",
              onTap: () {
                Navigator.pushReplacementNamed(context, RouteNames.verifyEmail);
              },
            ),
          ],
        ),
      ),
    );
  }
}
