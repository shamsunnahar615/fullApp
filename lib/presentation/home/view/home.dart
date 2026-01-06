import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:new_app/core/constansts/image_manager.dart';
import '../../../core/constansts/color_manger.dart';
import '../../../core/widgets/navBar.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int index = 0;
  List<String> title = [
    'Design Landing Page Header',
    'Develop Onboarding Screens',
    "Organize Task Card Components",
    "Prepare Terms & Privacy Pages",
    'Build Calendar View Layout',
  ];
  List<String> subtitle = [
    'Create a clean, responsive header section with logo, navigation links, and a clear call-to-action button.',
    "Design a 3-step onboarding flow to"
        " introduce users to core app features using illustrations and concise text.",
    "Build reusable task card UI elements for listing, prioritizing, and editing individual tasks.",
    "Create UI layouts for Terms & Conditions and Privacy Policy using scrollable content and soft brand styling.",
    "Design a visual calendar interface to display upcoming tasks and deadlines with status indicators.",
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 50.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ListTile(
                leading: Image.asset(ImageManager.home),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                  side: BorderSide(color: Color(0xFFEAECF0), width: 1),
                ),
                title: Text(
                  "Hello Mojahid",
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: Color(0xff000000),
                  ),
                ),
                subtitle: Text(
                  "Welcome to Task Manager ",
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff000000),
                  ),
                ),
              ),
              Text(
                "My Tasks",
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff000000),
                ),
              ),
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: title.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {},
                    child: Container(
                      height: 141.h,
                      width: double.maxFinite,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6.r),
                        image: DecorationImage(
                          image: AssetImage(ImageManager.home2),
                          fit: BoxFit.fill,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image(
                              image: AssetImage(ImageManager.home3),
                              height: 26.h,
                              width: 26.w,
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              title[index],
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                color: ColorManager.primaryText,
                              ),
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              subtitle[index],
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                color: ColorManager.secondaryText,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Navbar(currentIndex: 0),
    );
  }
}
