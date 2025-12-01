

 import 'package:flutter/cupertino.dart';
import 'package:royalshop/Models/Api/Product/product.dart';

final class ProductOrderHandler {

  bool _disposed = false;
  final ProductModel product;
  ProductOrderHandler({required this.product}):
   price =  ValueNotifier(
       product.price ?? 0
      )
  {
    _makeItValidRange();
  }

   final TextEditingController counterController = TextEditingController()
     ..text = "1";

   final ValueNotifier<double> price ;

   addOne(){
     final int v = int.tryParse(counterController.text) ?? 1 ;
     counterController.text = "${v+1}";
   }
   minusOne(){
     final int v = int.tryParse(counterController.text) ?? 1 ;
     counterController.text = "${v-1}";
   }
   dispose(){
     _disposed = true;
     counterController.dispose();
   }
 }

 extension Listener on ProductOrderHandler {

   _makeItValidRange(){
      counterController.addListener((){
        if(_disposed)return;
        if(counterController.text.isEmpty) {
          price.value = 0;
          return;
      }
      int? v = int.tryParse(counterController.text)  ;
        if(v == null || v < 0  ) {
          counterController.text = "1";
          return;
        }

        price.value = (product.price ?? 0) * v;
      });
   }
 }
