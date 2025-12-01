
import 'package:flutter/material.dart';
import 'package:royalshop/Functions/Providers/PaginationProviders/Orders/orders.dart';
import 'package:royalshop/Functions/Providers/Statics/UserProvider/user_provider.dart';
import 'package:royalshop/Models/Api/Cart/order.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';
import 'package:sharara_laravel_sdk/ui.dart';

import 'order_details.dart';

class VendorOrders extends StatefulWidget {
  const VendorOrders({super.key});

  @override
  State<VendorOrders> createState() => _VendorOrdersState();
}

class _VendorOrdersState extends State<VendorOrders> {
  final VendorOrdersProvider provider = VendorOrdersProvider();


  @override
  void dispose() {
    super.dispose();
    Future.delayed(const Duration(seconds: 3))
    .then((_)=>provider.dispose());
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title:const Text("الطلبات"),
        actions: [
          IconButton(onPressed: ()=>LaravelFiltersUiBuilder
              .showFilter(context, provider), icon: const Icon(Icons.filter_alt_rounded))
        ],
      ),
      
      body:LaravelIterableBuilder(
          autoInit:true,
          provider: provider,
        builder:(BuildContext context,final OrderModel order,_){
             return RoyalShadowContainer(
               height:200,
               padding:0,
               child:Column(
                 children: [
                   GestureDetector(
                     onTap:(){
                       FunctionHelpers.copyString(order.id.toString());
                     },
                     child: Container(
                       height:45,
                       decoration:BoxDecoration(
                         color:RoyalColors.mainAppColor.withValues(alpha:0.7),
                         borderRadius:const BorderRadius.vertical(top:Radius.circular(15)),
                       ),
                       padding:const EdgeInsets.symmetric(
                         vertical:3,horizontal:8
                       ),
                       child:Row(
                         mainAxisAlignment:MainAxisAlignment.spaceBetween,
                         children: [
                           Row(
                             children: [
                               const Text("رقم الطلبية :",
                                style:TextStyle(color:RoyalColors.white,
                                fontSize:12),
                               ),

                               Text(order.id.toString(),style: const TextStyle(
                                 color:RoyalColors.white,
                                 fontWeight:FontWeight.bold
                               ),)
                             ],
                           ),
                           const Icon(Icons.copy,
                           color:RoyalColors.white,)
                         ],
                       ),
                     ),
                   ),
                   const SizedBox(height:10,),
                   if(order.customer != null)
                   Row(
                     children: [
                       const
                       Text("اسم الزبون : ",
                        style:TextStyle(
                          color:RoyalColors.greyFaintColor
                        ),
                       ),

                       Text(order.customer?.name ?? "",
                         overflow:TextOverflow.ellipsis,
                       )
                     ],
                   ),
                   const SizedBox(height:5,),
                   SizedBox(
                     height:70,
                     child: Row(
                       children: [
                         const Text("المنتجات :",

                         style:TextStyle(color:RoyalColors.greyFaintColor),),

                         Expanded(
                           child: ListView(
                             scrollDirection:Axis.horizontal,
                             children: [
                               for (final List<SingleProductOrder> entry in order.details.values)
                                 if(entry.isNotEmpty)
                                   for(final SingleProductOrder pr in entry)
                                     ...[

                                       Padding(
                                         padding: const EdgeInsets.symmetric(
                                             horizontal: 6.0,
                                             vertical:3
                                         ),
                                         child: LaravelCachedImage(
                                           shape:BoxShape.circle,
                                           model:pr.product,
                                           height:60,
                                           width:60,
                                         ),
                                       ),

                                     ],
                             ],
                           ),
                         )
                       ],
                     ),
                   ),
                   const SizedBox(height:5,),
                   Row(
                     mainAxisAlignment:MainAxisAlignment.end,
                     children: [
                       RoyalRoundedButton(
                         title:"تفاصيل",
                         onPressed:()=>
                          FunctionHelpers.jumpTo(context,
                             OrderDetails(
                               order:order,
                               isVendor:true,
                             )
                          )
                         ,
                       )
                     ],
                   )
                 ],
               ),
             );
        } ,
      ),
    );
  }
}
