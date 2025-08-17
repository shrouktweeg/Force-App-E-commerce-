import 'package:e_commerce/core/color/app_color.dart';
import 'package:e_commerce/core/navigator/page_routes_name.dart';
import 'package:e_commerce/core/widgets/custom_app_bar.dart';
import 'package:e_commerce/features/details/data/model/plant_model.dart';
import 'package:flutter/material.dart';


class DetailsAboutPlant extends StatefulWidget {
 final PlantModel plantModel;
  const DetailsAboutPlant({super.key, required this.plantModel});

  @override
  State<DetailsAboutPlant> createState() => _DetailsAboutPlantState();
}

class _DetailsAboutPlantState extends State<DetailsAboutPlant> {
  bool isMore=false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar:  CustomAppBar(title: 'Details',),
      body: ListView(
        children: [
          Image.asset(widget.plantModel.imageUrl,),
          Text('\$ ${widget.plantModel.price}',style: TextStyle(fontSize: 18,fontWeight: FontWeight.w600),textAlign: TextAlign.center,),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color:AppColor.container2Color,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text('New',style: TextStyle(fontSize: 20),),
                )
              ],
            ),
            Row(
              children: [
                Icon(Icons.star,color:AppColor.starIconColor ,size: 23,),
                Icon(Icons.star,color:AppColor.starIconColor ,size: 23,),
                Icon(Icons.star,color:AppColor.starIconColor ,size: 23,),
                Icon(Icons.star,color:AppColor.starIconColor ,size: 23,),
                Icon(Icons.star,color:AppColor.starIconColor ,size: 23,),
              ],
            ),
            Row(
              children: [
                IconButton(
                  padding: EdgeInsets.zero,
                  onPressed: (){
                  Navigator.pushNamed(context, PageRouteName.map);
                }, icon: Icon(Icons.location_on,),color:AppColor.iconColor ,iconSize: 23,)
                ,
                SizedBox(width: 2,),
                Text(widget.plantModel.location,style: TextStyle(fontSize: 16),)

              ],
            ),
          ],
        ),
          SizedBox(height: 8,),
          Padding(
            padding: const EdgeInsets.only(left: 8.0,right: 8),
            child: Text('Details : ',style: TextStyle(fontSize: 22,fontWeight: FontWeight.w500),),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 10.0,right: 10,),
            child: Text(
                'Plants are the eukaryotes that comprise the kingdom Plantae; '
                    'they are predominantly photosynthetic. This means that they obtain their energy from sunlight, '
                    'using chloroplasts derived from endosymbiosis with cyanobacteria to produce sugars from carbon dioxide and water, '
                    'using the green pigment chlorophyll. Exceptions are parasitic plants that have lost the genes for chlorophyll and photosynthesis, '
                    'and obtain their energy from other plants or fungi. '
                    'Most plants are multicellular, except for some green algae.',
            style: TextStyle(fontSize: 15),maxLines: isMore?null:3,overflow: TextOverflow.fade,),
          ),
          TextButton(onPressed: (){
            setState(() {
              isMore=!isMore;
            });

          }, child: Text(isMore?'Show Less':'Show More',style: TextStyle(fontSize: 16,color: AppColor.appBarColor),))
        ],
      ),
    );
  }
}
