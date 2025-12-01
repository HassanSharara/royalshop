
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:royalshop/Config/app_config.dart';
import 'package:royalshop/Constants/Assets/Images/images.dart';
import 'package:royalshop/Functions/Handlers/CartHolder/cart_holder.dart';
import 'package:royalshop/Functions/Providers/Statics/UserProvider/user_provider.dart';
import 'package:royalshop/Services/Language/provider/language_provider.dart';
import 'package:royalshop/UI/Screens/ModelsUi/Products/ProductDetailPage/product_detail_page.dart';
import 'package:royalshop/UI/Screens/ModelsUi/ShippiingArea/public.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';
import 'package:sharara_laravel_sdk/ui.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title:Text(Language.cart),
      ),
      body:const CartPageBody(),
    );
  }
}

class CartPageBody extends StatefulWidget {
  const CartPageBody({super.key});

  static const double bottomWidgetHeight = 120;

  @override
  State<CartPageBody> createState() => _CartPageBodyState();
}

class _CartPageBodyState extends State<CartPageBody> {

  @override
  void initState() {
    CartHolder.instance.init();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    final Size size = MediaQuery.of(context).size;
    return ValueListenableBuilder(
        valueListenable:CartHolder.instance.products,
        builder: (BuildContext context,final List<CartItem> items,_){
          return Stack(
            children: [
              if(items.isEmpty)
                SizedBox(
                  width:size.width,
                  height:size.height - CartPageBody.bottomWidgetHeight ,
                  child: Column(
                    mainAxisAlignment:MainAxisAlignment.center,
                    crossAxisAlignment:CrossAxisAlignment.center,
                    mainAxisSize:MainAxisSize.max,
                    children: [
                      Image.asset(ImagesConstants.build,
                        height:120,
                      ),
                      Text(Language.noData)
                    ],
                  ),
                )
                else
              ListView(
                children: [
                  for (final item in items)
                  Container(
                    height:150,
                    margin:const EdgeInsets.symmetric(
                      horizontal:5,
                      vertical:6
                    ),
                    child: Row(
                      mainAxisAlignment:MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap:()=>FunctionHelpers
                          .jumpTo(context,
                           ProductDetailPage(product: item.product)
                          ),
                          child: RoyalShadowContainer(
                            padding:2,
                            shadowColor:RoyalColors.mainAppColor
                            .withValues(alpha:0.5,),
                            borderRadius: const BorderRadius.
                            vertical(top:Radius.circular(20)),
                            child:
                              item.product.images.length < 2
                              ?
                              LaravelCachedImage(
                                width:110,
                                borderRadius:const BorderRadius.vertical(
                                    top:Radius.circular(20)
                                ),
                                fit:BoxFit.cover,
                                model:item.product,
                              ):
                                  SizedBox(
                                    width:110,
                                    child: CarouselSlider(
                                        items: [
                                          for (final (index,image) in item.product.images.indexed)
                                            Hero(
                                              tag:index == 0 ?item.product.heroTag : "image_${image.id}",
                                              child: LaravelCachedImage(
                                                width:110,
                                                borderRadius:const BorderRadius.vertical(
                                                    top:Radius.circular(20)
                                                ),
                                                url:image.url,
                                                fit:BoxFit.cover,
                                              ),
                                            ),
                                        ],
                                        options: CarouselOptions(
                                          autoPlayInterval:const Duration(seconds:5),
                                          aspectRatio:0.5,
                                          viewportFraction:1.0
                                        )),
                                  )
                          ),
                        ),

                        Expanded(child: Column(
                          mainAxisAlignment:MainAxisAlignment.end,
                          children: [
                            Container(
                              height:135,
                              decoration:BoxDecoration(
                                color:RoyalColors.greyFaintColor.withValues(alpha:0.1),
                                borderRadius:const BorderRadius.only(
                                  topLeft:Radius.circular(20),
                                  bottomLeft:Radius.circular(20)
                                )
                              ),
                              padding:const EdgeInsets.symmetric(
                                vertical:8,
                                horizontal:6
                              ),
                              child:Column(
                                children: [
                                 SizedBox(
                                   height:20,
                                   child: Text(item.product.name??"",
                                     overflow:TextOverflow.ellipsis,
                                     style:const TextStyle(
                                       fontWeight:FontWeight.bold,
                                       fontSize:12,
                                     ),
                                     textAlign:TextAlign.start,
                                   ),
                                 ),

                                  Expanded(
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Column(
                                            mainAxisAlignment:MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                mainAxisAlignment:MainAxisAlignment.center,
                                                crossAxisAlignment:CrossAxisAlignment.center,
                                                children: [
                                                  Text("${Language.price} :  ",
                                                   style:const TextStyle(
                                                     color:RoyalColors.greyFaintColor,
                                                     fontSize:11
                                                   ),
                                                  ),

                                                  Text(
                                                    ApplicationConfigs.priceToString(
                                                      item.product.price
                                                    ),
                                                    style:const TextStyle(
                                                      fontSize:11
                                                    ),
                                                  )
                                                ],
                                              ),
                                              ValueListenableBuilder(
                                                valueListenable:item.count,
                                                builder:(BuildContext context,final TextEditingValue tv,_){
                                                  final int count = int.tryParse(tv.text) ?? 0 ;
                                                  return Row(
                                                    mainAxisAlignment:MainAxisAlignment.center,
                                                    crossAxisAlignment:CrossAxisAlignment.center,
                                                    children: [
                                                      Text(
                                                        ApplicationConfigs.priceToString(count * (item.product.price??0),),
                                                        style:const TextStyle(
                                                            fontWeight:FontWeight.bold
                                                        ),
                                                      ),
                                                    ],
                                                  );
                                                },
                                              ),
                                              GestureDetector(
                                                onTap:()=>
                                                    CartHolder.instance.removeFromCart(item.product),
                                                child: const RoyalShadowContainer(
                                                  padding:6,
                                                  child: Icon(Icons.delete,
                                                    color:RoyalColors.red,
                                                    size:15,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Column(
                                          mainAxisAlignment:MainAxisAlignment.spaceAround,
                                          children: [

                                            GestureDetector(
                                              onTap:item.addOne,
                                              child: const RoyalShadowContainer(
                                                padding:6,
                                                child: Icon(Icons.add,
                                                  size:15,
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width:15,),

                                            SizedBox(
                                              width:70,
                                              child: TextField(
                                                controller:item.count,
                                                expands:false,
                                                keyboardType:TextInputType.phone,
                                                style:const TextStyle(
                                                    fontWeight:FontWeight.bold
                                                ),
                                                textAlign:TextAlign.center,
                                                decoration: const InputDecoration(
                                                  isDense: true,
                                                  contentPadding: EdgeInsets.symmetric(vertical: 10), // controls vertical alignment
                                                  border:InputBorder.none,
                                                ),
                                              ),
                                            ),

                                            const SizedBox(width:15,),

                                            GestureDetector(
                                              onTap:item.minusOne,
                                              child: const RoyalShadowContainer(
                                                padding:6,
                                                child: Icon(Icons.remove,
                                                  size:15,
                                                ),
                                              ),
                                            ),

                                          ],
                                        ),

                                      ],
                                    ),
                                  ),

                                ],
                              ),
                            ),
                          ],
                        ))
                      ],
                    ),
                  ),

                  const SizedBox(height:20,),


                  ValueListenableBuilder(
                      valueListenable:CartHolder.instance.shippingAreaNotifier ,
                      builder: (context,model,_){

                        return GestureDetector(
                          onTap:(){
                            FunctionHelpers.jumpTo(context,
                             PublicShippingArea(
                               onSelect:(c,m){
                                 if(!c.mounted)return;
                                 CartHolder.instance
                                     ..shippingAreaNotifier.value = m
                                 ..notifyTotalNotifier() ;
                                 Navigator.maybePop(c);
                                 },
                             )
                            );
                          },
                          child:RoyalShadowContainer(
                            margin:const EdgeInsets.symmetric(vertical:5,
                            horizontal:6
                            ),
                            child: model != null ?
                            Row(
                              mainAxisAlignment:MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    const Icon(Icons.check_circle,color:RoyalColors.green,),
                                    Text(model.name??"")
                                  ],
                                ),

                                Text(model.getPriceWithCurrency ?? "",
                                 style:TextStyle(
                                   color:RoyalColors.mainAppColor
                                 ),
                                )
                              ],
                            ):
                            Row(
                              children: [
                                 Icon(Icons.not_listed_location_rounded,
                                  color:RoyalColors.mainAppColor,
                                 ),
                                const SizedBox(width:6,),
                                const Text("يرجى اختيار محافظتك")
                              ],
                            ),
                          ),
                        );

                      }),
                  const SizedBox(height:20,),
                  RoyalTextFormField(controller: CartHolder.instance.address,
                   title:"العنوان",
                  ),
                  const SizedBox(height:200,)
                ],
              ),
              if(items.isNotEmpty)
              Column(
                mainAxisAlignment:MainAxisAlignment.end,
                children: [

                  RoyalShadowContainer(
                    height:CartPageBody.bottomWidgetHeight,
                    child:Column(
                      children: [
                        
                        Expanded(
                          child:items.isEmpty ? const SizedBox() : ValueListenableBuilder(
                            valueListenable: CartHolder.instance. totalNotifier,
                            builder: (context, value, child) {
                              return Row(
                                children: [
                                  Text("${Language.totalPrice} :  ",
                                   style:const TextStyle(
                                     color:RoyalColors.greyFaintColor
                                   ),
                                  ),
                                  Text(
                                      ApplicationConfigs.priceToString(
                                          items.fold(CartHolder.instance.shippingAreaNotifier.value?.price ?? 0,(res,next)=> (res??0) + (next.totalPrice))

                                      ),
                                    style:const TextStyle(
                                      fontWeight:FontWeight.bold
                                    ),
                                  )
                                ],
                              );
                            }
                          ),
                        ),
                        RoyalRoundedButton(
                          title:Language.orderNow,
                          onPressed:items.isEmpty ? null :
                          ()async{
                            if(UserProvider.instance.user == null ) {
                              FunctionHelpers.toast("يجب تسجيل الدخول",status:false);
                              return;
                            }
                            await CartHolder.instance.placeOrder();
                          },
                        ),
                      ],
                    ),
                  )

                ],
              )
            ],
          );
        });
  }
}

