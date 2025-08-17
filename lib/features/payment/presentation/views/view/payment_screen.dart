
import 'package:checkout_screen_ui/checkout_ui.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../details/data/model/plant_model.dart';
import '../../../../home/presentations/manager/products.dart';


class PaymentScreen extends StatelessWidget {
  const PaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<Products>(
        builder: (context, productProvider, _) {
      List<PlantModel> myProducts = productProvider.products;
      List<PriceItem> checkoutItems = convertToPriceItems(myProducts);
      GlobalKey<CardPayButtonState>? _payBtnKey=GlobalKey();

      return CheckoutPage(
        data: CheckoutData(
          priceItems: checkoutItems,
          payToName: ' Flower App ',
          taxRate: 0.15,
          displayNativePay: false,
          displayTestData: true,
          payBtnKey: _payBtnKey,
          onCardPay: (cardInfo, checkoutResult) {
            _payBtnKey.currentState?.updateStatus(CardPayButtonStatus.processing);
            Future.delayed(Duration(seconds: 2), () {
              _payBtnKey.currentState?.updateStatus(CardPayButtonStatus.success);
            });
          },
        ),
      );
    },
    ),

    );
  }
  List<PriceItem> convertToPriceItems(List<PlantModel> plants) {
    return plants.map((plant) => PriceItem(
      name: plant.name,
      itemCostCents: plant.price.round() ,
      quantity: 1,
      image:CircleAvatar(
        backgroundImage: AssetImage(plant.imageUrl),
        radius: 55,
      ),
      canEditQuantity: true,
    )).toList();
  }

}
class DemoOnlyStuff {
  bool shouldSucceed = true;


  Future<void> provideSomeTimeBeforeReset(
      GlobalKey<CardPayButtonState> _payBtnKey) async {
    await Future.delayed(const Duration(seconds: 2), () {
      _payBtnKey.currentState?.updateStatus(CardPayButtonStatus.ready);
      return;
    });
  }

  Future<void> callTransactionApi(
      GlobalKey<CardPayButtonState> _payBtnKey) async {
    await Future.delayed(const Duration(seconds: 2), () {
      if (shouldSucceed) {
        _payBtnKey.currentState?.updateStatus(CardPayButtonStatus.success);
        shouldSucceed = false;
      } else {
        _payBtnKey.currentState?.updateStatus(CardPayButtonStatus.fail);
        shouldSucceed = true;
      }
      provideSomeTimeBeforeReset(_payBtnKey);
      return;
    });
  }
}