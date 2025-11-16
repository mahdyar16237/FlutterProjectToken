

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx/item/cart_controller.dart';

class CartView extends GetView<CartController> {
  final itemList = Item.generateItems();
   CartView({super.key});





  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Cart')),
      body: Column(
        children: [
          itemList.map((item) => ItemView(item: item)).toList(),
        ],
      ),

    );
  }
}