

 import 'dart:convert';

import 'package:bottom_bar_matu/utils/app_utils.dart';
import 'package:flutter/cupertino.dart';
import 'package:royalshop/Constants/ApiUrls/api.dart';
import 'package:royalshop/Constants/Boxes/boxes.dart';
import 'package:royalshop/Functions/Helpers/dialog.dart';
import 'package:royalshop/Models/Api/Product/product.dart';
import 'package:royalshop/Models/Api/ShippingArea/shipping_area.dart';
import 'package:royalshop/Services/Language/provider/language_provider.dart';
import 'package:sharara_laravel_sdk/http.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';

final class CartHolder {
   CartHolder._(){_listen();}
   static final CartHolder instance = CartHolder._();
   final TextEditingController address = TextEditingController();
   final NormalCache cache = NormalCache(boxName: BoxesNames.cartSystem);
   final ValueNotifier<List<CartItem>> products = ValueNotifier([]);
   final ValueNotifier<bool> totalNotifier = ValueNotifier(false);
   final ValueNotifier<ShippingAreaModel?> shippingAreaNotifier = ValueNotifier(null);

   addToCart(final CartItem item,{final bool silence = false}){
     if(item.product.isExistOnCart) {
       if(silence)return;
       FunctionHelpers
       .toast(
         Language.productAlreadyInCart,
         status: false
       );
       return;
    }

    products.value = List.from(products.value..add(item));
    if(!silence) {
      FunctionHelpers.toast(
          Language.doneSuccessfully,
          status:true
      );
    }
   }

   removeFromCart(final ProductModel product){
     ShararaDialogController
     .instance
         .doYouReallyWantToTakeThisAction(
         LocalDialogHelper
         .generateHolder(()async{
           await Future.delayed(const Duration(milliseconds:150));
           if(!product.isExistOnCart)return;
           products.value = List.from(products.value..removeWhere((p){
             final bool value = p.product.id == product.id;
             if(value){
               p.dispose();
             }
             return value;
           }));
         })
     );
   }
}


extension Listener on CartHolder {

  _listen(){
    products.addListener(_itemsListener);
  }
  _itemsListener()async{
    final List data = [];
    for(final item in products.value) {
      data.add(item.toMap);
      item.count.addListener((){
        if(item._disposed)return;
        notifyTotalNotifier();
      });
    }
    await FunctionHelpers.tryFuture(cache.insert(data));
  }

  notifyTotalNotifier(){
    totalNotifier.value = !totalNotifier.value;

  }
}


extension Addon on CartHolder {

  init(){
    final dynamic data = cache.get();
    if(data == null || data is! List)return;
    final List<CartItem> items = [];
    for (final js in data){
      final CartItem? item = CartItem.fromJson(js);
      if(item == null )continue;
      items.add(item);
    }
    if(items.isEmpty)return;
    products.value = items;
  }
  bool isProductExist(final ProductModel product)=>products.value.firstWhereOrNull((e)=>e.product.id == product.id) != null;


  Map<String,dynamic> get body => {
    "address":address.text,
    "shipping_id":shippingAreaNotifier.value?.id,
    "products":json.encode(products.value.map(
            (v)=>
        {
          "id":v.product.id,
          "count":v.count.text
        }
    ).toList())
  };
  placeOrder()async{
    if(shippingAreaNotifier.value == null) {
      return FunctionHelpers.toast(
      "يجب اختيار المحافظة للتوصيل"
      ,status:false);
    }
    if(address.text.isEmpty)return FunctionHelpers.toast("يجب كتابة العنوان",status:false);
    final LaravelResponse? 
    response = await LaravelHttp
    .instance
    .post(url: OrderUrls.placeOrder,withLoading:true,data:FormData.fromMap(body));

    if(response == null )return;
    if( !response.isSuccess ) {
       return;
    }

    products.value = [];
    cache.clear();
  }
}


 final class CartItem {
    bool _disposed = false;
    final TextEditingController count = TextEditingController();
    final ProductModel product;
    CartItem({required this.product,required final int count}){
      this.count.text = count.toString();
    }
    factory CartItem.by(final ProductModel product,{final int count = 1}){
      return CartItem(product: product, count: count);
    }

    static CartItem? fromJson(final dynamic js){
      if(js is! Map || !js.containsKey("count") || !js.containsKey("product"))return null;
      final int count = int.tryParse(js['count']) ?? 1;
      final ProductModel? product = FunctionHelpers.tryCatch(()=>ProductModel.fromJson(js['product']));
      if(product == null || !product.isValidApiModel )return null;
      return CartItem(product: product, count: count);
    }

    Map<String,dynamic> get toMap => {
      "count":count.value.text,
      "product":product.jsonParsedMap
    };

    addOne(){
      if(_disposed)return;
      final int? value = int.tryParse(count.text);
      if(value == null || value < 0) return count.text = "1";
      count.text = (value + 1).toString();
    }

    minusOne(){
      if(_disposed)return;
      final int? value = int.tryParse(count.text);
      if(value == null || value < 1) return count.text = "1";
      count.text = (value - 1).toString();
      }

    double get totalPrice {
      if(_disposed) return 0;
      final int count = int.tryParse(this.count.text) ?? 1 ;
      return (product.price ?? 0 ) * count;
    }
    dispose(){
      if(_disposed)return;
      _disposed = true;
      count.dispose();
    }
 }