import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../core/constansts/color_manger.dart';
import '../../../core/constansts/image_manager.dart';
import '../../../core/route/route_manager.dart';
import '../../../core/widgets/custom_button.dart';
import '../viewmodel/onboarding_view_model.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  @override
  Widget build(BuildContext context) {
    final vm = context.watch<OnboardingViewModel>();
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 6.w),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(vertical: 30.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.arrow_back, color: Color(0xff000000)),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(
                        context,
                        RouteNames.loginScreen,
                      );
                    },
                    child: Text(
                      "Skip",
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff84C000),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: PageView(
                controller: vm.controller,
                children: [
                  Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 39.w),
                        child: Image(image: AssetImage(ImageManager.onBoard)),
                      ),
                      SizedBox(height: 35.h),
                      Text(
                        "Manage Everything in One Place",
                        style: TextStyle(
                          fontStyle: FontStyle.normal,
                          fontWeight: FontWeight.w500,
                          fontSize: 20.sp,
                          color: ColorManager.primaryText,
                        ),
                      ),
                      SizedBox(height: 5.h),
                      Text(
                        textAlign: TextAlign.center,
                        "Create, categorize, and keep track of all your personal and work tasks effortlessly — right from your dashboard.",
                        style: TextStyle(
                          fontStyle: FontStyle.normal,
                          fontWeight: FontWeight.w400,
                          fontSize: 12.sp,
                          color: ColorManager.primaryText,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 39.w),
                        child: Image(image: AssetImage(ImageManager.onBoard2)),
                      ),
                      SizedBox(height: 35.h),
                      Text(
                        "Focus on What Matters Most",
                        style: TextStyle(
                          fontStyle: FontStyle.normal,
                          fontWeight: FontWeight.w500,
                          fontSize: 20.sp,
                          color: ColorManager.primaryText,
                        ),
                      ),
                      SizedBox(height: 5.h),
                      Text(
                        textAlign: TextAlign.center,
                        "Set priorities, add deadlines, and sort tasks by importance so you can tackle what truly moves you forward.",
                        style: TextStyle(
                          fontStyle: FontStyle.normal,
                          fontWeight: FontWeight.w400,
                          fontSize: 12.sp,
                          color: ColorManager.primaryText,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 39.w),
                        child: Image(image: AssetImage(ImageManager.onBoard3)),
                      ),
                      SizedBox(height: 35.h),
                      Text(
                        "Visualize Progress, Stay on Track",
                        style: TextStyle(
                          fontStyle: FontStyle.normal,
                          fontWeight: FontWeight.w500,
                          fontSize: 20.sp,
                          color: ColorManager.primaryText,
                        ),
                      ),
                      SizedBox(height: 5.h),
                      Text(
                        textAlign: TextAlign.center,
                        "Monitor completed tasks, ongoing projects, and upcoming deadlines — all in a clear, visual format.",
                        style: TextStyle(
                          fontStyle: FontStyle.normal,
                          fontWeight: FontWeight.w400,
                          fontSize: 12.sp,
                          color: ColorManager.primaryText,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 43.w),
              child: Container(
                height: 250.h,
                width: double.maxFinite,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  // crossAxisAlignment:CrossAxisAlignment.stretch,
                  children: [
                    SmoothPageIndicator(
                      controller: vm.controller,
                      count: 3,
                      effect: ExpandingDotsEffect(
                        activeDotColor: Colors.grey,
                        dotColor: Colors.indigo,
                        dotHeight: 12,
                        dotWidth: 12,
                      ),
                    ),
                    CustomButton(
                      text: "Next",
                      icon: Icons.arrow_forward_ios_rounded,
                      onTap: () {
                        Navigator.pushReplacementNamed(
                          context,
                          RouteNames.loginScreen,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
