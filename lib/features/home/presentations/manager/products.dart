import 'dart:convert';
import 'package:e_commerce/features/details/data/model/plant_model.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Products with ChangeNotifier{
  double total=0;

  List<PlantModel>products=[];
  int count=0;
  void addProduct(PlantModel product)async{
    products.add(product);
    SharedPreferences sharedPreferences=await SharedPreferences.getInstance();
    List<String> jsonProducts =
    products.map((product) => jsonEncode(product.toJson())).toList();

    sharedPreferences.setStringList('myCart', jsonProducts);
    total+=product.price.round();
    count++;
    notifyListeners();
  }
  void deleteProduct(PlantModel product) async {
    products.remove(product);
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    List<String> jsonProducts =
    products.map((product) => jsonEncode(product.toJson())).toList();

    await sharedPreferences.setStringList('myCart', jsonProducts);

    total = products.fold(0, (sum, item) => sum + item.price.round());
    count = products.length;

    notifyListeners();
  }
  Future<void> loadProducts() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    List<String>? jsonProducts = sharedPreferences.getStringList('myCart');

    if (jsonProducts != null) {
      products = jsonProducts
          .map((jsonProduct) => PlantModel.fromJson(jsonDecode(jsonProduct)))
          .toList();

      total = products.fold(0, (sum, item) => sum + item.price.round());
      count = products.length;

      notifyListeners();
    }
  }


}