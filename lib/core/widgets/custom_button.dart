import 'package:e_commerce/core/color/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final bool isLoading;
  final void Function()? onPressed;
  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0,),
      child: InkWell(
          onTap: isLoading ? null : onPressed,
        child: Container(
        height: 38.h,
          width: 350.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: AppColor.primaryColor),
                child:
                isLoading
                    ? Center(child: CircularProgressIndicator(color: Colors.white))
                    : Center(child: Text(text, style: TextStyle(color: Colors.white,fontSize: 18))),
              )
      ),
    );
    
  }
}
