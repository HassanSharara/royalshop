
import 'package:flutter/material.dart';
import 'package:royalshop/Models/Api/Product/product.dart';
import 'package:royalshop/Services/Language/provider/language_provider.dart';
import 'package:royalshop/UI/Helpers/ImageStudioUploader/image_studio_uploader.dart';
import 'package:royalshop/UI/Screens/ModelsUi/Products/ProductDetailPage/product_detail_page.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';
import 'package:sharara_laravel_sdk/ui.dart';

class SingleProductWidgetOfGrid extends StatelessWidget {
  const SingleProductWidgetOfGrid({super.key,
   required this.product,
    this.onTap,
    this.onProductMayUpdated,
    this.isVendor = false,
    this.stackBuilder
  });
  final ProductModel product;
  final GestureTapCallback? onTap;
  final List<Widget> Function(BuildContext)? stackBuilder;
  final Function()? onProductMayUpdated;
  final bool isVendor;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      key:UniqueKey(),
      onTap:onTap,
      child: RoyalShadowContainer(
        padding:0,
        margin:const EdgeInsets.all(4.0),
        child:Column(
          children: [
            Expanded(
              child:Stack(
                children: [
                  GestureDetector(
                   onTap:(){
                     if(!isVendor) {
                       FunctionHelpers.jumpTo(context,
                         ProductDetailPage(product: product,)
                       );
                       return;
                      }
                      FunctionHelpers.jumpTo(context,
                       ImageStudioUploader(model: product)
                   );},
                    child: Hero(
                      tag:product.heroTag,
                      child: LaravelCachedImage(
                        model:product,
                        errorWidget:
                        !isVendor ? null :
                        RoyalRoundedButton(
                          title: "${Language.add} ${Language.image}",
                          onPressed:(){
                            FunctionHelpers.jumpTo(context,
                              ImageStudioUploader(model: product,onDisposed:onProductMayUpdated)
                            );
                          },
                          color: RoyalColors.mainAppColor
                          .withValues(alpha:0.2),
                        ),
                        radius:15,
                      ),
                    ),
                  ),

                  if(stackBuilder!=null)
                    ...stackBuilder!(context)
                ],
              ),
            ),
            SizedBox(
              height:60,
              child:Column(
                children: [
                  Expanded(child: Column(
                    children: [
                      Text(product.name??"",style:const TextStyle(
                        overflow:TextOverflow.ellipsis,
                      ),),
                      if(product.fakePriceIsValid)
                      Expanded(child:
                       FittedBox(
                         child: Text(
                           product.getFakePrice,
                           style: const TextStyle(
                             decoration:TextDecoration.lineThrough
                           ),
                         ),
                       )
                      )
                    ],
                  )),
                  Expanded(child: Text(product.getPriceWithFullCurrencyName??"",style: TextStyle(
                    overflow:TextOverflow.ellipsis,
                    color:RoyalColors.secondaryColor
                  ),)),
                ],
              )
            )
          ],
        ),
      ),
    );
  }
}
