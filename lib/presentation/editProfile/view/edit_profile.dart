import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:new_app/core/constansts/image_manager.dart';

import '../../../core/constansts/color_manger.dart';
import '../../../core/route/route_manager.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_text_field.dart';

class EditProfile extends StatefulWidget {
  const EditProfile({super.key});

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Edit Profile",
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
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.w),
        child: Column(
          crossAxisAlignment:CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 104.w),
                  child: GestureDetector(
                    onTap: () {},
                    child: Container(
                      height: 150.h,
                      width: 150.w,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        image: DecorationImage(
                          image: AssetImage(ImageManager.profile2),
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 117,
                  left: 208,
                  child: Container(
                    height: 32.w,
                    width: 32.w,
                    decoration: BoxDecoration(
                      color: Color(0xffFFFFFF),
                      shape: BoxShape.circle,
                    ),
                    child: Image(
                      image: AssetImage(ImageManager.camara),
                      height: 20.h,
                      width: 20.w,
                    ),
                  ),
                ),
              ],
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
            CustomButton(
              text: "Continue ",
              onTap: () {
                Navigator.pushReplacementNamed(
                  context,
                  RouteNames.myProfile,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
