import 'package:e_commerce/core/navigator/page_routes_name.dart';
import 'package:e_commerce/features/checkout/presentation/views/view/check_out.dart';
import 'package:e_commerce/features/details/presentation/view/details_about_plant.dart';
import 'package:e_commerce/features/home/presentations/views/view/home.dart';
import 'package:e_commerce/features/login/presentations/view/login.dart';
import 'package:e_commerce/features/map/presentation/views/view/map_screen.dart';
import 'package:e_commerce/features/payment/presentation/views/view/payment_screen.dart';
import 'package:e_commerce/features/signup/presentations/views/sign_up.dart';
import 'package:e_commerce/features/splash/presentation/views/splash.dart';
import 'package:flutter/material.dart';

import '../../features/details/data/model/plant_model.dart';

class RoutesGenerator{
static Route<dynamic>onGenerateRout(RouteSettings setting){
  switch(setting.name){
    case PageRouteName.initialPage:
      return MaterialPageRoute(
        builder: (context) =>  SplashScreen(), settings: setting,
      );
    case PageRouteName.loginPage:
      return MaterialPageRoute(
        builder: (context) =>  LoginScreen(), settings: setting,
      );
    case PageRouteName.signupPage:
      return MaterialPageRoute(
        builder: (context) => const SignUpScreen(), settings: setting,
      );
    case PageRouteName.homePage:
      return MaterialPageRoute(
        builder: (context) => const HomeScreen(), settings: setting,
      );
    case PageRouteName.details:
      final plant = setting.arguments as PlantModel;
      return MaterialPageRoute(
        builder: (context) =>  DetailsAboutPlant(plantModel: plant,), settings: setting,
      );
    case PageRouteName.checkOut:
      return MaterialPageRoute(
        builder: (context) =>  CheckOutScreen(), settings: setting,
      );
    case PageRouteName.map:
      return MaterialPageRoute(
        builder: (context) =>  MapView(), settings: setting,
      );
    case PageRouteName.payment:
      return MaterialPageRoute(
        builder: (context) =>  PaymentScreen(), settings: setting,
      );
    default:
      return MaterialPageRoute(
        builder: (context) =>  LoginScreen(), settings: setting,
      );
  }
}
}