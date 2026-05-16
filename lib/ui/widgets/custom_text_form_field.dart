import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/utils/app_colors.dart';

class CustomTextFormField extends StatefulWidget {
   Function(String)? onChanged;
   Color? filledColor;
   Color borderColor;
   TextStyle? hintStyle;
   String? hintText;
   Widget? label;
   TextStyle? labelStyle;
   Icon? prefixIcon;
   Widget? suffixIcon;
   TextEditingController? controller;
   String? Function(String?)? validator;
   TextInputType?  keyboardType;
   bool isObscureText;
   bool isPassword;
   TextStyle? textStyle;
   bool readonly;

  CustomTextFormField({
    super.key,
    this.controller,
    this.validator,
    this.hintText,
    this.hintStyle,
    this.textStyle,
    this.label,
    this.labelStyle,
    this.prefixIcon,
    this.suffixIcon,
    this.filledColor =AppColors.whiteColor,
    this.borderColor = AppColors.whiteColor, // قيمة افتراضية
    this.keyboardType = TextInputType.text,
    this.isObscureText = false,
    this.isPassword = false,
    this.readonly = false,
    this.onChanged,
  });

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();

}
class _CustomTextFormFieldState extends State<CustomTextFormField> {

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 12.h, bottom: 20.h),
      child: Container(
        child: TextFormField(
          cursorColor: const Color(0xff64E0C0),
          textDirection: TextDirection.rtl,
          textAlign: TextAlign.right,

          onChanged: widget.onChanged,
          readOnly: widget.readonly,
          controller: widget.controller,
          validator: widget.validator,
          keyboardType: widget.keyboardType,
          obscureText: widget.isObscureText,
          style: widget.textStyle ??
              const TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),

          decoration: InputDecoration(
            filled: true,
            fillColor: const Color(0xff1B1E27),

            hintText: widget.hintText,
            hintStyle: widget.hintStyle ??
                TextStyle(
                  color: Colors.grey.shade500,
                  fontSize: 14,
                ),

            prefixIcon: widget.prefixIcon,


            suffixIcon: widget.isPassword
                ? IconButton(
              onPressed: () {
                setState(() {
                  widget.isObscureText =
                  !widget.isObscureText;
                });
              },
              icon: Icon(
                widget.isObscureText
                    ? Icons.visibility_off
                    : Icons.visibility,
                color: const Color(0xff64E0C0),
              ),
            )
                : widget.suffixIcon,

            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 12.h,
            ),

            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18.r),
              borderSide: BorderSide(
                color: const Color(0xff1B1E27),
                width: 1.w,
              ),
            ),

            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18.r),
              borderSide: BorderSide(
                color: const Color(0xff64E0C0),
                width: 1.5.w,
              ),
            ),

            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18.r),
              borderSide: BorderSide(
                color: AppColors.redColor,
                width: 1.w,
              ),
            ),

            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18.r),
              borderSide: BorderSide(
                color: AppColors.redColor,
                width: 2.0.w,
              ),
            ),
          ),
        ),
      ),
    );

  }
}