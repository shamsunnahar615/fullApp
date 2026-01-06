import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constansts/color_manger.dart';

class CustomFromField extends StatelessWidget {
  final String? hintText;
  final String? labelText;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final bool? isSecured;
  final void Function(String)? onChanged;

  const CustomFromField({
    super.key,
    this.hintText,
    this.labelText,
    this.controller,
    this.keyboardType,
    this.validator,
    this.suffixIcon,
    this.prefixIcon,
    this.isSecured,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44.h,
      width: double.maxFinite,
      decoration: BoxDecoration(
       color: ColorManager.softBrand,
        borderRadius: BorderRadius.circular(6.r),
        boxShadow: [
          BoxShadow(
            offset: Offset(1, 1),
            blurRadius: 24,
            spreadRadius: 0,
            color: Color(0x1A000000),
          ),
        ],
      ),
      child: TextFormField(
        onChanged: onChanged,
        obscureText: isSecured == true ? true : false,
        keyboardType: keyboardType ?? TextInputType.text,
        controller: controller,
        decoration: InputDecoration(
          hintText: hintText ?? "",
          hintStyle: TextStyle(
            fontSize: 16.sp,
            color: ColorManager.secondaryText,
            fontWeight: FontWeight.w400,
          ),
          labelText: labelText,
          suffixIcon: suffixIcon,
          iconColor: ColorManager.secondaryText,
          prefixIcon: prefixIcon,
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color:ColorManager.softBrand),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.red),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.red),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color:ColorManager.softBrand),
          ),
        ),
        validator: validator,
      ),
    );
  }
}
