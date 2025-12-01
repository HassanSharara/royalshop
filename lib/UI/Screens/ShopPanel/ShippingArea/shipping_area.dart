

import 'package:flutter/material.dart';
import 'package:royalshop/Functions/Providers/PaginationProviders/ShippingArea/shipping_provider.dart';
import 'package:royalshop/Models/Api/ShippingArea/shipping_area.dart';
import 'package:royalshop/Services/Language/provider/language_provider.dart';
import 'package:royalshop/UI/Screens/ShopPanel/ShippingArea/create_model.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';
import 'package:sharara_laravel_sdk/ui.dart';


class EditShippingArea extends StatefulWidget {
  const EditShippingArea({super.key});

  @override
  State<EditShippingArea> createState() => _EditShippingAreaState();
}

class _EditShippingAreaState extends State<EditShippingArea> {
  final ShippingAreaProvider provider = ShippingAreaProvider();

  @override
  void initState() {
    provider.init();
    super.initState();
  }


  @override
  void dispose() {
    super.dispose();
    Future.delayed(const Duration(seconds: 4))
        .then((_)=>provider.dispose());
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar:AppBar(
        title:Text(Language.shippingAreas),
      ),
      floatingActionButton:FloatingActionButton(
        onPressed:()=>FunctionHelpers
        .jumpTo(context, UpdateShippingModelUi(
          provider:provider,
        )),
        child:const Icon(Icons.add),
      ),
      body:LaravelIterableBuilder(
        provider:provider,
        builder:(BuildContext context,final ShippingAreaModel model,_) {
          return GestureDetector(
            key:UniqueKey(),
            onTap:()=>
            FunctionHelpers.jumpTo(
              context,
              UpdateShippingModelUi(
                model: model,
                provider:provider,
              )
            ),
            child: RoyalShadowContainer(

              margin:const EdgeInsets.symmetric(vertical:5),
              radius:10,
              shadowColor: RoyalColors.mainAppColor.withOpacity(0.15),
              child:Row(

                children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment:MainAxisAlignment.start,
                      crossAxisAlignment:CrossAxisAlignment.start,
                      children: [
                        Text(model.name??"",
                         style:const TextStyle(
                           fontSize:16,
                           fontWeight:FontWeight.bold
                         ),
                        ),
                        const SizedBox(height:10,),
                        Text(model.getPriceWithFullCurrencyName??""),
                      ],
                    ),
                  ),
                   Center(
                    child: Icon(Icons.arrow_forward_ios,
                       color:RoyalColors.greyFaintColor.withOpacity(0.3),
                    ),
                  )
                ],
              ),
            ),
          );
        },
      )
    );
  }
}
