import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:next/statmengment/cart_provider.dart';
import 'package:provider/provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cart')),
      body:SizedBox(
        width:MediaQuery.of( context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Column(
          children:  [
           const Text('Cart Screen'),
            Consumer<CartProvider>( builder: (context,  value, child) {
                return Column(
                  children: [
                    Text('${value.Total.toString()}'),
                      Text('${value.Count.toString()}'),
                  ],
                );
              },)
            ,const Text("============================="),
             Consumer<CartProvider>( builder: (context,  value, child) {
                return Column(
                  children: [
                    Text('${value.Total.toString()}'),
                      Text('${value.Count.toString()}'),
                  ],
                );
              },),
              Selector<CartProvider, String>(builder: (context, value, child) {
                log("just changed");
               return Text (value);
              }, selector: (context, value)=> value.Condection)
          ],
        )
      )
    );
  }
}
