import 'package:e_commerce/core/widgets/custom_app_bar.dart';
import 'package:e_commerce/features/home/presentations/views/view/home_body.dart';
import 'package:e_commerce/features/home/presentations/views/widgets/custom_drawer_body.dart';
import 'package:flutter/material.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child:CustomDrawerBody(),
      ),
      appBar: CustomAppBar(title: 'Home',),
      body: HomeBodyScreen(),
    );
  }
}
