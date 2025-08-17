import 'package:e_commerce/core/color/app_color.dart';
import 'package:e_commerce/core/navigator/page_routes_name.dart';
import 'package:e_commerce/features/home/presentations/manager/products.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart' show Consumer;

class CustomShoppingCart extends StatelessWidget {
  const CustomShoppingCart({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<Products>(
      builder: (context,product,child){
        return Stack(
          children: [
            Positioned(
              bottom: 30,
              child: Container(
                  width: 18,
                  height: 18,
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color:AppColor.containerColor
                  ),
                  child: Text('${product.count}',textAlign: TextAlign.center,style: TextStyle(fontSize: 13),)),
            ),
            IconButton(onPressed: (){
              Navigator.pushNamed(context, PageRouteName.checkOut);
            }, icon:Icon( Icons.shopping_cart),color: Colors.white,iconSize: 25,),
          ],
        );
      },
    );
  }
}
