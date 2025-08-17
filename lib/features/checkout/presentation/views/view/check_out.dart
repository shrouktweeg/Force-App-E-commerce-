
import 'package:e_commerce/core/widgets/custom_app_bar.dart';
import 'package:e_commerce/features/checkout/presentation/views/view/check_out_body.dart';
import 'package:e_commerce/features/home/presentations/manager/products.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CheckOutScreen extends StatelessWidget {
  const CheckOutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Checkout'),
      body: Consumer<Products>(
        builder: (context,product,child){
          return  CheckOutScreenBody(plantModel: product.products,);
        },
      ),
    );
  }
}
