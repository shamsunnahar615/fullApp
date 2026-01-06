import 'package:flutter/material.dart';

import '../constansts/color_manger.dart';

class CustomCheckbox extends StatelessWidget {
  bool? value;
  void Function(bool?)? onChanged;
  CustomCheckbox({super.key, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Checkbox(
      activeColor: ColorManager.brandColor,
      checkColor: Colors.white,
      side: BorderSide(color: ColorManager.brandColor, width: 2),
      value: value,
      onChanged: onChanged,
    );
  }
}
