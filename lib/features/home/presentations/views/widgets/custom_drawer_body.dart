import 'package:e_commerce/core/navigator/page_routes_name.dart';
import 'package:e_commerce/features/home/presentations/views/widgets/custom_list_tile.dart';
import 'package:e_commerce/features/home/presentations/views/widgets/custom_user_account_header.dart';
import 'package:flutter/material.dart';

class CustomDrawerBody extends StatelessWidget {
  const CustomDrawerBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomUserAccountDrawerHeader(),
        CustomListTile(title: 'Home', icon: Icons.home,screen: PageRouteName.homePage,),
        CustomListTile(title: 'My Products', icon: Icons.shopping_cart,screen: PageRouteName.checkOut),
        CustomListTile(title: 'About', icon: Icons.help_center),
        CustomListTile(title: 'Logout', icon: Icons.logout,screen:PageRouteName.loginPage ,),
        Spacer(),
        Text('Developed by Shrouk Tweeg'),
        SizedBox(height: 30,),

      ],
    );
  }
}
