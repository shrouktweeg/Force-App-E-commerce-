import 'package:e_commerce/core/navigator/page_routes_name.dart';
import 'package:e_commerce/core/widgets/custom_button.dart';
import 'package:e_commerce/core/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/color/app_color.dart';
import '../../../../core/network/firebase.dart';

class LoginBody extends StatefulWidget {
  const LoginBody({super.key});

  @override
  State<LoginBody> createState() => _LoginBodyState();
}

class _LoginBodyState extends State<LoginBody> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passController = TextEditingController();
  bool isLoading=false;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 20),
        child: Column(
          children: [
            Text('Login',style: TextStyle(fontSize: 22,color: AppColor.appBarColor,fontWeight: FontWeight.w500),),
            SizedBox(height: 30,),
            CustomTextField(
              input: 'email',
              isObscure: false,
              keyboardType: TextInputType.emailAddress,
              controller: emailController,
            ),
            const SizedBox(height: 15),
            CustomTextField(
              input: 'password',
              isObscure: true,
              keyboardType: TextInputType.visiblePassword,
              controller: passController,
            ),
            const SizedBox(height: 40),
            CustomButton(
              text: 'Login',
              onPressed: () async{
                SharedPreferences sharedPreferences=await SharedPreferences.getInstance();

                FocusScope.of(context).unfocus();
                final isValid = formKey.currentState?.validate() ?? false;
                if (isValid) {
                  setState(() {
                    isLoading = true;
                  });
                  FireBaseUtils.loginAccount(
                    emailAddress: emailController.text,
                    password: passController.text,
                  ).then((value) {
                    setState(() {
                      isLoading = false;
                    });
                    if (value) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          backgroundColor: Colors.green,
                          content: Text('Account is Logged successfully'),
                        ),
                      );
                      sharedPreferences.setBool('isLogin', true);
                      sharedPreferences.setString('email', emailController.text);
                      sharedPreferences.setString('password', passController.text);
                      Navigator.pushReplacementNamed(
                        context,
                        PageRouteName.homePage,
                      );
                    }
                    else{
                      ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Cannot Login Please check your email and password'),
                          ),);
                      sharedPreferences.setBool('isLogin', false);

                    }
                  });
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Failure Logged with your account'),
                    ),
                  );
                }
              },
            ),
            Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Don't have an account ?", style: TextStyle(fontSize: 16)),
                TextButton(
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, PageRouteName.signupPage);
                  },
                  child: const Text(
                    'Signup',
                    style: TextStyle(fontSize: 16, color: Colors.black),
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}

