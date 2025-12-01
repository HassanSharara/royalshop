
import 'package:flutter/material.dart';
import 'package:royalshop/Functions/Providers/PaginationProviders/ShippingArea/shipping_provider.dart';
import 'package:royalshop/Models/Api/ShippingArea/shipping_area.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';
import 'package:sharara_laravel_sdk/ui.dart';

class PublicShippingArea extends StatefulWidget {
  const PublicShippingArea({super.key,
   this.onSelect
  });
  final Function(BuildContext,ShippingAreaModel)? onSelect;
  @override
  State<PublicShippingArea> createState() => _PublicShippingAreaState();
}

class _PublicShippingAreaState extends State<PublicShippingArea> {
  final PublicShippingAreaProvider provider = PublicShippingAreaProvider()
  ..init();


  @override
  void dispose() {
    super.dispose();
    Future.delayed(const Duration(seconds:3))
    .then((_)=>provider.dispose());
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title:const Text("مناطق التوصيل"),
      ),

      body:LaravelIterableBuilder(provider: provider,

         builder:(context,final ShippingAreaModel model,_){
          return GestureDetector(
            onTap:(){
              if(widget.onSelect!=null){
                widget.onSelect!(context,model);
              }
            },
            child: RoyalShadowContainer(
              margin:const EdgeInsets.symmetric(vertical:8,horizontal:4),
              child: Row(
                children: [
                  Expanded(child: Text(model.name??"",textAlign:TextAlign.start,)),
                  Text(
                    model.getPriceWithCurrency ?? "0",
                    style:TextStyle(
                      color:RoyalColors.mainAppColor,
                      fontWeight: FontWeight.bold
                    ),
                  )
                ],
              ),
            ),
          );
         },
      ),
    );
  }
}
