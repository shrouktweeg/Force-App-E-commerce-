import 'package:bot_toast/bot_toast.dart';
import 'package:e_commerce/core/color/app_color.dart';
import 'package:e_commerce/core/navigator/routes_generator.dart';
import 'package:e_commerce/features/home/presentations/manager/products.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'core/navigator/page_routes_name.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final productsProvider = Products();
  await productsProvider.loadProducts();

  runApp(MyApp(productsProvider: productsProvider));
}

class MyApp extends StatelessWidget {
  final Products productsProvider;

  const MyApp({super.key, required this.productsProvider});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<Products>.value(
      value: productsProvider,
      child: ScreenUtilInit(
        designSize: const Size(360, 690),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, state) {
          return MaterialApp(
            builder: BotToastInit(),
            navigatorObservers: [BotToastNavigatorObserver()],
            color: AppColor.appBackGroundColor,
            debugShowCheckedModeBanner: false,
            title: 'Flower App',
            onGenerateRoute: RoutesGenerator.onGenerateRout,
            initialRoute: PageRouteName.initialPage,
          );
        },
      ),
    );
  }
}

