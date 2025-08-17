import 'package:e_commerce/core/color/app_color.dart';
import 'package:e_commerce/features/home/presentations/manager/products.dart';
import 'package:e_commerce/features/home/presentations/views/widgets/custom_shopping_cart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  const CustomAppBar({super.key,required this.title});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      iconTheme: IconThemeData(color: Colors.white),
      actions: [
        CustomShoppingCart(),
        Consumer<Products>(
          builder: (context,product,child){
            return Text('\$ ${product.total}', style: TextStyle(fontSize: 18, color: Colors.white));
          },
        ),
        SizedBox(width: 10,)
      ],
      backgroundColor: AppColor.appBarColor,
      title: Text(title, style: TextStyle(color: Colors.white)),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
