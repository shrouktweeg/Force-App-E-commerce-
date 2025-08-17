import 'package:e_commerce/core/color/app_color.dart';
import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String input;
  final bool isObscure;
  final TextInputType? keyboardType;
  final TextEditingController? controller;
  const CustomTextField({super.key, required this.input, required this.isObscure, this.keyboardType, this.controller});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      autovalidateMode: AutovalidateMode.onUserInteraction,
      controller: controller,
      obscureText:isObscure?true:false ,
      validator: (value){
        if(value==null||value.isEmpty){
          return 'Please Enter $input';
        }
        return null;
      },
      keyboardType: keyboardType,
      decoration: InputDecoration(
        hintText: 'Enter $input',
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.red
          )
        ),
         border: OutlineInputBorder(
           borderSide: BorderSide(
             color: AppColor.primaryColor
           )
         ),
        enabledBorder:OutlineInputBorder(
            borderSide: BorderSide(color: AppColor.primaryColor)
        ) ,
        focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColor.primaryColor)

        ),



      ),
    );
  }
}
