

import 'package:flutter/material.dart';
import 'package:royalshop/Constants/ApiUrls/api.dart';
import 'package:royalshop/Functions/Helpers/dialog.dart';
import 'package:royalshop/Functions/Providers/PaginationProviders/Products/products_provider.dart';
import 'package:royalshop/Models/Api/Customer/customer_model.dart';
import 'package:royalshop/Models/Api/Product/product.dart';
import 'package:royalshop/Services/Language/provider/language_provider.dart';
import 'package:royalshop/UI/Screens/ModelsUi/Products/SingleProductViewOfGrid/single_product_widget_of_grid.dart';
import 'package:royalshop/UI/Screens/ShopPanel/Products/Update/product_update_page.dart';
import 'package:sharara_laravel_sdk/http.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';
import 'package:sharara_laravel_sdk/ui.dart';

class VendorProducts extends StatefulWidget {
  const VendorProducts({super.key});

  @override
  State<VendorProducts> createState() => _VendorProductsState();
}

class _VendorProductsState extends State<VendorProducts> {

  final VendorProductsProvider provider = VendorProductsProvider();
  @override
  void initState() {
    super.initState();
    provider.init();
  }


  @override
  void dispose() {
    super.dispose();
    Future.delayed(const Duration(seconds:2))
    .then((_)=>provider.dispose());
  }

  @override
  Widget build(BuildContext context) {
    return RequiredAuthScreen(
      userBuilder:(final BuildContext context,final CustomerModel customer){
        return Scaffold(
          appBar:AppBar(
            title:Text(
              Language.products
            ),
          ),
          floatingActionButton:SizedBox(
            width:90,
            child: RoyalRoundedButton(
                onPressed:()=>
                 FunctionHelpers.jumpTo(
                   context,
                    ProductUpdatePage(
                      provider:provider,
                    )
                 )
                ,
                title:Language.create
            ),
          ),
          body:LaravelIterableBuilder(
            provider:provider,
            isGrid:true,
            sliverGridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent:220,
              childAspectRatio:0.5
            ),
            builder:(BuildContext context,final ProductModel product,_){
              return SingleProductWidgetOfGrid(product: product,
                isVendor:true,
                onProductMayUpdated:(){
                provider.refresh();
                },
                stackBuilder:(context)=>[

                  Column(
                    mainAxisAlignment:MainAxisAlignment.end,
                    children: [
                     Row(
                       mainAxisAlignment:MainAxisAlignment.spaceBetween,
                       children: [
                         RoyalRoundedButton(
                           width:70,
                           height:28,
                           padding:const EdgeInsets.symmetric(
                               horizontal:2
                           ),

                           title:Language.edit,
                           onPressed:(){
                             FunctionHelpers
                             .jumpTo(context,
                               ProductUpdatePage(
                                 provider:provider,
                                 model:product
                               )
                             );
                           },
                         ),
                         RoyalRoundedButton(
                           width:70,
                           height:28,
                           padding:const EdgeInsets.symmetric(
                               horizontal:2
                           ),
                           color:RoyalColors.red,
                           title:Language.delete,
                           onPressed:(){
                             ShararaDialogController
                                 .instance
                                 .doYouReallyWantToTakeThisAction(
                                 LocalDialogHelper
                                     .generateHolder(()async{
                                   final LaravelResponse? response =
                                   await
                                   LaravelHttp
                                       .instance
                                       .post(url: ProductsApiUrls.removeProduct,
                                       data:FormData.fromMap({
                                         "model_id":product.id
                                       }),
                                       withLoading:true
                                   );
                                   if(response == null || !response.isSuccess ) return;
                                   provider.remove(product);
                                 })
                             );
                           },
                         ),
                       ]
                        .map((child)=>
                         Padding(padding: const EdgeInsets.symmetric(horizontal:3),
                           child: child,
                         )
                       ).toList()
                       ,
                     )
                    ],
                  )
                ],
              );
            },
          ),
        );
      },
    );
  }
}
