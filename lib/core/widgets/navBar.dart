import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:new_app/core/constansts/color_manger.dart';

import '../route/route_manager.dart';

class Navbar extends StatefulWidget {
  int currentIndex = 0;

  Navbar({super.key, required this.currentIndex});

  @override
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> {
  int screenIndex = 0;
  int index = 0;
  @override
  void initState() {
    screenIndex = widget.currentIndex;
    super.initState();
  }

  List<String> buttonList = ["Home", 'Add Task', 'Profile'];
  final List<IconData> iconList = [Icons.home, Icons.add, Icons.person];
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 15),
      height: 64.h,
      width: double.maxFinite,

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(buttonList.length, (index) {
          return GestureDetector(
            onTap: () {
              index == 0
                  ? Navigator.pushReplacementNamed(context, RouteNames.home)
                  : index == 1
                  ? Navigator.pushReplacementNamed(context, RouteNames.addTask)
                  :  Navigator.pushReplacementNamed(context, RouteNames.profile);
            },

            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: index == widget.currentIndex
                    ? ColorManager.brandColor
                    : Colors.transparent,
              ),
              child: Row(
                children: [
                  Icon(
                    iconList[index],
                    size:30,
                    color: index == widget.currentIndex
                        ? Color(0xffFFFFFF)
                        : Color(0xff757575),
                  ),
                  SizedBox(width: 6),
                  if (index == widget.currentIndex)
                    Text(
                      buttonList[index],
                      style: TextStyle(
                        fontWeight:FontWeight.w400,
                        fontSize:14,
                        color: index == widget.currentIndex
                            ? Color(0xffFFFFFF)
                            : Color(0xff000000),
                      ),
                    ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
