import 'package:e_commerce/core/color/app_color.dart';
import 'package:e_commerce/core/navigator/page_routes_name.dart';
import 'package:e_commerce/features/checkout/presentation/views/widgets/custom_product_tile.dart';
import 'package:e_commerce/features/details/data/model/plant_model.dart';
import 'package:e_commerce/features/home/presentations/manager/products.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CheckOutScreenBody extends StatelessWidget {
  final List<PlantModel>plantModel;
  const CheckOutScreenBody({super.key, required this.plantModel});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children:[
        SizedBox(
          height: 300,
          child: ListView.builder(
            itemCount: plantModel.length,
              itemBuilder: (context,index){
                return CustomProductTile(plantModel: plantModel[index],);
              }),
        ),
    Padding(
      padding: const EdgeInsets.only(left: 16.0,right: 16),
      child: ElevatedButton(
        onPressed: (){
          Navigator.pushNamed(context, PageRouteName.payment);

        },style: ElevatedButton.styleFrom(
        backgroundColor: AppColor.primaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        )
      ),
        child: Consumer<Products>(
            builder: (BuildContext context, Products product, Widget? child) {
              return Text('Paid \$ ${product.total}',style: TextStyle(color: Colors.white),);
            },
       ),),
    )
      ],
    );
  }
}


