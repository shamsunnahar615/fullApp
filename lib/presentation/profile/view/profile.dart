import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:new_app/core/constansts/color_manger.dart';
import 'package:new_app/core/constansts/image_manager.dart';

import '../../../core/route/route_manager.dart';
import '../../../core/widgets/navBar.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  int index = 0;

  List<String> name = [
    "My ProFile",
    "Account Setting",
    "Terms & Condition",
    "Privacy policy",
    "Help/Support",
    "Log Out",
  ];
  List<String> icon = [
    ImageManager.profile,
    ImageManager.setting,
    ImageManager.terms,
    ImageManager.privady,
    ImageManager.help,
    ImageManager.logOut,
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Stack(
          children: [
            Image(image: AssetImage(ImageManager.profile1)),
            Positioned(
              top: 129.h,
              left: 135.w,
              child: CircleAvatar(
                radius: 50.r,
                backgroundImage: AssetImage(ImageManager.profile2),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 200.w),
              child: Column(
                children: [
                  ListView.builder(
                    itemCount: name.length,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.symmetric(vertical: 4.w),
                        child: GestureDetector(
                          onTap: () {
                            index == 0
                                ? Navigator.pushNamed(
                                    context,
                                    RouteNames.myProfile,
                                  )
                                : index == 1
                                ? Navigator.pushNamed(
                                    context,
                                    RouteNames.setting,
                                  )
                                : index == 2
                                ? Navigator.pushNamed(
                                    context,
                                    RouteNames.condition,
                                  )
                                : index == 3
                                ? Navigator.pushNamed(
                                    context,
                                    RouteNames.privacyPolicy,
                                  )
                                : Navigator.pushNamed(
                                    context,
                                    RouteNames.profile,
                                  );
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: 10.w),
                            height: 52.h,
                            width: double.maxFinite,
                            decoration: BoxDecoration(
                              color: Color(0xffFFFFFF),
                              borderRadius: BorderRadius.circular(6.r),
                              boxShadow: [
                                BoxShadow(
                                  color: Color(0x1A000000),
                                  offset: Offset(1, 1),
                                  blurRadius: 24,
                                  spreadRadius: 0,
                                ),
                              ],
                            ),
                            child: ListTile(
                              leading: Image(
                                image: AssetImage(icon[index]),
                                height: 20.h,
                                width: 20.w,
                              ),
                              title: Text(
                                name[index],
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w400,
                                  color: ColorManager.primaryText,
                                ),
                              ),
                              trailing: Icon(
                                Icons.arrow_forward_ios_rounded,
                                color: ColorManager.brandColor,
                                size: 20,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Navbar(currentIndex: 2),
    );
  }
}
