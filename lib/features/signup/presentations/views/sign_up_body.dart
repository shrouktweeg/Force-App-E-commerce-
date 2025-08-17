import 'package:e_commerce/core/color/app_color.dart';
import 'package:e_commerce/core/navigator/page_routes_name.dart';
import 'package:e_commerce/core/network/firebase.dart';
import 'package:e_commerce/core/widgets/custom_button.dart';
import 'package:e_commerce/core/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignUpBody extends StatefulWidget {
  const SignUpBody({super.key});

  @override
  State<SignUpBody> createState() => _SignUpBodyState();
}

class _SignUpBodyState extends State<SignUpBody> {
  final formKey = GlobalKey<FormState>();
  TextEditingController userNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                'Create Your Account',
                style: TextStyle(
                  fontSize: 22,
                  color: AppColor.appBarColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 30),
              CustomTextField(
                input: 'user Name',
                isObscure: false,
                keyboardType: TextInputType.emailAddress,
                controller: userNameController,
              ),

              SizedBox(height: 10),
              CustomTextField(
                input: 'email',
                isObscure: false,
                keyboardType: TextInputType.emailAddress,
                controller: emailController,
              ),
              SizedBox(height: 10),
              CustomTextField(
                input: 'password',
                isObscure: true,
                keyboardType: TextInputType.visiblePassword,
                controller: passController,
              ),
              SizedBox(height: 20),
              CustomButton(
                isLoading:isLoading,
                text: 'Sign Up',
                onPressed: ()async {
                  SharedPreferences sharedPreferences=await SharedPreferences.getInstance();
                  FocusScope.of(context).unfocus();
                  final isValid = formKey.currentState?.validate() ?? false;
                  if (isValid) {
                    setState(() {
                      isLoading = true;
                    });
                    FireBaseUtils.createAccount(
                      emailAddress: emailController.text,
                      password: passController.text,
                    ).then((value) {
                      setState(() {
                        isLoading = false;
                      });
                      if (value) {
                        sharedPreferences.setString('userName', userNameController.text);
                        sharedPreferences.setString('email', emailController.text);

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            backgroundColor: Colors.green,
                            content: Text('Account Created successfully'),
                          ),
                        );
                        Navigator.pushReplacementNamed(
                          context,
                          PageRouteName.loginPage,
                        );
                      }
                    });
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Failure created your account'),
                      ),
                    );
                  }
                },
              ),
              SizedBox(height: 260,),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Already have an account ?",
                    style: TextStyle(fontSize: 16),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(
                        context,
                        PageRouteName.loginPage,
                      );
                    },
                    child: Text(
                      'Login',
                      style: TextStyle(fontSize: 16, color: Colors.black),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
