import 'package:e_commerce/core/navigator/page_routes_name.dart';
import 'package:e_commerce/features/details/data/model/plant_model.dart';
import 'package:e_commerce/features/home/presentations/manager/products.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class CustomProductTile extends StatefulWidget {
  final PlantModel plantModel;
  const CustomProductTile({super.key, required this.plantModel});

  @override
  State<CustomProductTile> createState() => _CustomProductTileState();
}

class _CustomProductTileState extends State<CustomProductTile> {
  @override
  Widget build(BuildContext context) {
    return Consumer<Products>(
      builder: (context,product,child){
        return InkWell(
          onTap: (){
            Navigator.pushNamed(context, PageRouteName.details,arguments: widget.plantModel);
          },
          child: Card(
            child: ListTile(
              title: Text(widget.plantModel.name),
              subtitle: Text('${widget.plantModel.location} - \$${widget.plantModel.price}'),
              leading: CircleAvatar(
                backgroundImage: AssetImage(widget.plantModel.imageUrl),
                radius: 55,
              ),
              trailing: IconButton(onPressed: (){
                  product.deleteProduct(widget.plantModel);

              }, icon: Icon(Icons.remove)),
            ),
          ),
        );
      },
    );
  }
}