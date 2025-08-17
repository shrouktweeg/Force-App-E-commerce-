import 'package:e_commerce/core/color/app_color.dart';
import 'package:e_commerce/core/navigator/page_routes_name.dart';
import 'package:e_commerce/core/string/links.dart';
import 'package:e_commerce/features/details/data/model/plant_model.dart';
import 'package:e_commerce/features/home/presentations/manager/products.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeBodyScreen extends StatefulWidget {
  const HomeBodyScreen({super.key});

  @override
  State<HomeBodyScreen> createState() => _HomeBodyScreenState();
}

class _HomeBodyScreenState extends State<HomeBodyScreen> {
final List<PlantModel>plants=[
  PlantModel(imageUrl: AssetsLinks.testImage, price: 12.99, name: 'Product 1',id: 1),
  PlantModel(imageUrl: AssetsLinks.testImage2, price: 22.99,name: 'Product 2',id: 2),
  PlantModel(imageUrl: AssetsLinks.testImage3, price: 32.99,name: 'Product 3',id: 3),
  PlantModel(imageUrl: AssetsLinks.testImage4, price: 42.99,name: 'Product 4',id: 4),
  PlantModel(imageUrl: AssetsLinks.testImage5 , price: 30.0,name: 'Product 5',id: 5),
  PlantModel(imageUrl: AssetsLinks.testImage6 , price: 15.30,name: 'Product 6',id: 6),
  PlantModel(imageUrl: AssetsLinks.testImage, price: 12.99,name: 'Product 7',id: 7),
  PlantModel(imageUrl: AssetsLinks.testImage2, price: 22.99,name: 'Product 8',id: 8),
  PlantModel(imageUrl: AssetsLinks.testImage3, price: 32.99,name: 'Product 9',id: 9),
  PlantModel(imageUrl: AssetsLinks.testImage4, price: 42.99,name: 'Product 10',id: 10),
  PlantModel(imageUrl: AssetsLinks.testImage5 , price: 30.0,name: 'Product 11',id: 11),
  PlantModel(imageUrl: AssetsLinks.testImage6 , price: 15.30,name: 'Product 12',id: 12),
];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: GridView.builder(
        itemCount: plants.length,
          gridDelegate:SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
         crossAxisSpacing: 15,
        childAspectRatio: 3.8/4,
        mainAxisSpacing: 15,
      ), itemBuilder: (context,int index){
            return GestureDetector(
              onTap: (){
                Navigator.pushNamed(context, PageRouteName.details,arguments: plants[index],);
              },
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: GridTile(
                  footer:GridTileBar(
                    leading:Text('\$ ${plants[index].price}',style: TextStyle(fontSize: 17,),) ,
                    title: Text(''),
                    trailing: Consumer<Products>(
                      builder: (context,product,child){
                        return IconButton(
                          onPressed: (){
                          product.addProduct(plants[index]);
                        }, icon: Icon(Icons.add),color: AppColor.iconColor,iconSize: 25,);
                      },
                    ),

                  ),
                  child: Image.asset(plants[index].imageUrl,width: 30,height: 30,fit: BoxFit.cover,),
                ),
              ),
            );

      }),
    );
  }
}