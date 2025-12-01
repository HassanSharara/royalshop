import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:royalshop/Config/app_config.dart';
import 'package:royalshop/Functions/Handlers/CartHolder/cart_holder.dart';
import 'package:royalshop/Functions/Handlers/ProductOrderHandler/product_order_handler.dart';
import 'package:royalshop/Models/Api/Product/product.dart';
import 'package:royalshop/Services/Language/provider/language_provider.dart';
import 'package:royalshop/UI/Helpers/ImageStudioUploader/MultiImagesViewer/multi_images_viewer.dart';
import 'package:royalshop/UI/Helpers/Widgets/Pdf/pdf_button.dart';
import 'package:royalshop/UI/Screens/CartPage/cart_page.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';
import 'package:sharara_laravel_sdk/ui.dart';

class ProductDetailPage extends StatefulWidget {
  const ProductDetailPage({super.key,
     required this.product,
  });
  final ProductModel product;
  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  late final ProductOrderHandler handler ;

  @override
  void initState() {
    handler = ProductOrderHandler(product: widget.product);
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    Future.delayed(const Duration(seconds: 4))
    .then((_)=>handler.dispose());
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar:AppBar(
        title:Text(Language.products),
      ),
      body:Stack(
        children: [
          ListView(
            children: [

              CarouselSlider(
                  items: [
                    for (int i = 0; i < widget.product.images.length; i ++ )
                      if(i == 0 )
                        GestureDetector(
                          onTap:()=>FunctionHelpers.jumpTo(context,MultiImagesViewer(model:widget.product,)),
                          child: Hero(tag: widget.product.heroTag,
                              child:  LaravelCachedImage(
                                url:widget.product.images[i].modelImageUrl,
                                height:350,
                                fit:BoxFit.cover,
                              )),
                        )
                        else
                      GestureDetector(
                        onTap:()=>FunctionHelpers.jumpTo(context,MultiImagesViewer(model:widget.product,)),
                        child: LaravelCachedImage(
                          url:widget.product.images[i].modelImageUrl,
                          height:350,
                          fit:BoxFit.cover,
                        ),
                      )
                  ],
                  options: CarouselOptions(
                    autoPlay:true,
                    aspectRatio:0.9,
                    enableInfiniteScroll:widget.product.images.length > 1,
                    autoPlayInterval:const Duration(seconds:5),
                    viewportFraction:0.99,
                    enlargeCenterPage:true,
                    autoPlayAnimationDuration:const Duration(seconds:2)
                  ))
              ,

              const SizedBox(height:10,),



             ...[


               Text(
                 product.name??"",
                 style:const TextStyle(
                     fontSize:20,
                     fontWeight:FontWeight.bold
                 ),
               ),

               if(product.fakePriceIsValid)
                 ...[
                   const SizedBox(height:5,),
                   Row(
                     children: [
                       const Text("السعر السابق :  ",
                        style:TextStyle(
                          fontSize:12,
                        ),
                       ),
                       Text(
                         product.getFakePrice??"",
                         style:const TextStyle(
                           decoration:TextDecoration.lineThrough,
                             fontSize:13,
                         ),
                         overflow:TextOverflow.ellipsis,
                       )
                     ],
                   ),

                   const SizedBox(height:5,),
                   Row(
                     children: [
                       const Text("السعر العرض :  "),
                       Text(
                         product.getPriceWithCurrency??"",
                         style: TextStyle(
                             color:RoyalColors.mainAppColor,
                             fontSize:16,
                             fontWeight:FontWeight.bold
                         ),
                         overflow:TextOverflow.ellipsis,
                       )
                     ],
                   ),
                 ]
               else
               ...[
                 const SizedBox(height:5,),
                 Row(
                   children: [
                     Text("${Language.price} :  "),
                     Text(
                       product.getPriceWithCurrency??"",
                       style: TextStyle(
                           color:RoyalColors.mainAppColor,
                           fontSize:16,
                           fontWeight:FontWeight.bold
                       ),
                       overflow:TextOverflow.ellipsis,
                     )
                   ],
                 ),
               ],

               const SizedBox(height:5,),


               Text(
                 product.description??"",
                 style:const TextStyle(
                 ),
               ),


               if(product.shop != null )
                 ...[
                   const SizedBox(height:10,),
                   RoyalShadowContainer(
                     shadowColor:RoyalColors.transparent,
                     backgroundColor:RoyalColors.getBodyColor(context)
                         .withValues(alpha:0.03),
                     child: Row(
                       children: [
                         LaravelCachedImage(
                           shape:BoxShape.circle,
                           model:product.shop,
                           height:60,
                           width:60,
                         ),
                         const SizedBox(width:15,),
                        Column(
                          mainAxisAlignment:MainAxisAlignment.spaceBetween,
                          children: [
                            const SizedBox(),
                            Text(product.shop?.name??"",
                              style:TextStyle(
                                fontSize:16,
                                  color:RoyalColors.mainAppColor
                              ),
                              overflow:TextOverflow.ellipsis,
                            ),

                            Text(product.shop?.description??"",
                              style:const TextStyle(
                                  color:RoyalColors.greyFaintColor
                              ),
                              overflow:TextOverflow.ellipsis,
                            )
                          ],
                        )
                       ],
                     ),
                   )
                 ],
               
               
               if(product.pdfModel!=null)
                 ...[
                   const SizedBox(height:15,),
                   PdfHolderButton(model: product.pdfModel)
                 ],
             ].map(
                 (c)=>Padding(
                   padding:const EdgeInsets.symmetric(
                     horizontal:6,
                     vertical:3
                   ),
                   child:c,
                 )
             ),

              const SizedBox(height:200,)
            ],
          ),

          Column(
            mainAxisAlignment:MainAxisAlignment.end,
            children: [

              RoyalShadowContainer(
                height:140,
                shadowColor:RoyalColors.mainAppColor
                .withValues(alpha:0.5),
                width:size.width,
                child:Column(
                  mainAxisAlignment:MainAxisAlignment.center,
                  children: [

                    Expanded(
                      child:Column(
                        children: [

                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal:8.0),
                            child: Row(
                              mainAxisAlignment:MainAxisAlignment.start,
                              children: [
                                Text(Language.totalPrice,
                                 style: TextStyle(
                                   color:RoyalColors.mainAppColor,
                                   fontWeight:FontWeight.bold,
                                   fontSize:12
                                 ),
                                ),
                              ],
                            ),
                          ),
                          Row(
                            mainAxisAlignment:MainAxisAlignment.start,
                            crossAxisAlignment:CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                  child:

                                  ValueListenableBuilder(valueListenable: handler.price,
                                      builder:(BuildContext context,final double price ,_){
                                        return Text(
                                          ApplicationConfigs.priceToString(price),
                                          style:const TextStyle(
                                              fontSize:16,
                                              fontWeight:FontWeight.bold,
                                              overflow:TextOverflow.ellipsis
                                          ),
                                        );

                                      })
                              ),
                              Padding(
                                padding: const EdgeInsets.only(
                                  right: 8.0,),
                                child: Row(
                                  children: [
                                    GestureDetector(
                                      onTap:handler.minusOne,
                                      child: const RoyalShadowContainer(
                                        shape:BoxShape.circle,
                                        margin: EdgeInsets.symmetric(
                                            vertical:3
                                        ),
                                        padding:3,
                                        child:  Icon(Icons.remove,),
                                      ),
                                    ),
                                    SizedBox(
                                      width:70,
                                      child: TextField(
                                        keyboardType:TextInputType.phone,
                                        controller: handler.counterController,
                                        textAlign:TextAlign.center,
                                        expands:false,
                                        style:const TextStyle(
                                          fontWeight:FontWeight.bold
                                        ),

                                      ),
                                    ),
                                    GestureDetector(
                                      onTap:handler.addOne,
                                      child: RoyalShadowContainer(
                                        shape:BoxShape.circle,
                                        margin:const EdgeInsets.symmetric(
                                            vertical:3
                                        ),
                                        padding:3,
                                        backgroundColor:RoyalColors.mainAppColor,
                                        child:const  Icon(Icons.add,
                                          color:RoyalColors.white,
                                        ),
                                      ),
                                    ),

                                  ],
                                ),
                              ),

                            ],
                          ),
                        ],
                      ),
                    ),
                    Row(

                      children: [
                        Expanded(
                          child:GestureDetector(
                            onTap:(){

                              final int count =
                                  int.tryParse(handler.counterController.value.text) ?? 1;
                              CartHolder
                                  .instance
                                  .addToCart(CartItem(product: product, count: count,),
                                  silence:true
                              );
                              FunctionHelpers
                              .jumpTo(context,const CartPage());
                            },
                            child:  RoyalShadowContainer(
                              radius:10,
                              child:Text(Language.orderNow,
                                textAlign:TextAlign.center,
                              ),
                            ),
                          ),
                        ),

                        Expanded(
                          child: RoyalRoundedButton(
                            title:Language.addToCart,
                            onPressed:(){

                              final int count =
                                  int.tryParse(handler.counterController.value.text) ?? 1;
                              CartHolder
                              .instance
                              .addToCart(CartItem(product: product, count: count));

                            },
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ],
                    )

                  ],
                ),
              )
            ],

          )
        ],
      ),
    );
  }

  ProductModel get product => widget.product;
}
