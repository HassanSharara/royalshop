import 'package:flutter/material.dart';
import 'package:royalshop/Config/app_config.dart';
import 'package:royalshop/Constants/ApiUrls/api.dart';
import 'package:royalshop/Models/Api/Cart/order.dart';
import 'package:royalshop/UI/Helpers/ImageStudioUploader/MultiImagesViewer/multi_images_viewer.dart';
import 'package:sharara_laravel_sdk/http.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';
import 'package:sharara_laravel_sdk/ui.dart';


class OrderDetails extends StatefulWidget {
  const OrderDetails({super.key,
   required this.order,
    this.isVendor = false
  });
  final OrderModel order;
  final bool isVendor;
  @override
  State<OrderDetails> createState() => _OrderDetailsState();
}

class _OrderDetailsState extends State<OrderDetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title:const Text("تفاصيل الطلبية"),
      ),

      body:ListView(
        children: [

          _title("تفاصيل الزبون"),
          _line(),
          const SizedBox(height:20,),
           _customerInfo("اسم الزبون", widget.order.customer?.name),
           _customerInfo("رقم الهاتف", widget.order.customer?.phone),

          _title("تفاصيل التوصيل"),
          _line(),
          const SizedBox(height:20,),
          _customerInfo("المحافظة", widget.order.shipName ?? ""),
          _customerInfo("العنوان", widget.order.address),
          _customerInfo("سعر التوصيل", widget.order.getShipPrice),

          const SizedBox(height:40,),
          _title("تفاصيل المنتجات"),
          _line(),
          const SizedBox(height:20,),

          for (final list in widget.order.details.values)
            for(final SingleProductOrder item in list)
              Padding(
                padding: const EdgeInsets.symmetric(vertical:5.0,horizontal:4),
                child: Row(
                  mainAxisAlignment:MainAxisAlignment.spaceBetween,
                  children: [
                    Row(children: [GestureDetector(
                      onTap:(){
                        FunctionHelpers
                        .jumpTo(context,
                          MultiImagesViewer(
                            model:item.product,
                          )
                        );
                      },
                      child: LaravelCachedImage(
                        model:item.product,
                        height:70,
                        width:70,
                        radius:15,
                      ),
                    ),
                      const SizedBox(width:6,),
                      Column(
                        mainAxisAlignment:MainAxisAlignment.spaceAround,
                        children: [
                          Text(item.product.name??"",),
                          Text(item.priceWithCurrency ),
                          Row(children: [
                            const Text(" الكمية :",style:TextStyle(color:RoyalColors.greyFaintColor),),
                            Text(item.count.toString())
                          ],),
                        ],
                      )],),

                    Column(
                      mainAxisAlignment:MainAxisAlignment.center,
                      crossAxisAlignment:CrossAxisAlignment.center,
                      children: [

                        const Text(" المجموع :",style:TextStyle(color:RoyalColors.greyFaintColor),),
                        Text(item.totalPriceWithCurrency,
                         overflow:TextOverflow.ellipsis,
                        )
                      ],
                    )
                  ],
                ),
              )

          , const SizedBox(height:40,),


          _title("الخلاصة"),
          _line(),
          _customerInfo("سعر المنتجات",
           ApplicationConfigs
              .priceToString(
             widget.order.totalProductsPrice
           )
          ),

          _customerInfo("سعر التوصيل",
              widget.order.getShipPrice
          ),


          _customerInfo("السعر الكلي",
              ApplicationConfigs
              .priceToString(widget.order.totalProductAndShipPrice)
          ),
          const SizedBox(height:20,),

          _title("حالة الطلبية"),
          _line(),
          const SizedBox(height:20,),
          Text(widget.order.statusString,

            style:TextStyle(
              color:RoyalColors.mainAppColor,
              fontWeight:FontWeight.bold,
              fontSize:16
            ),
             textAlign:TextAlign.center,
           ),
           const SizedBox(height:8,),
          if(widget.isVendor)

            PopupMenuButton(
             initialValue:widget.order.status,
             onSelected:(final int v)async{

               final LaravelResponse? response =
               await LaravelHttp
               .instance
               .post(url: OrderUrls.updateOrder,
                data:FormData.fromMap({
                  "model_id":widget.order.id,
                  "model_status":v
                }),withLoading:true
               );
               if(response == null || !response.isSuccess)return;
               widget.order.jsonParsedMap?['status'] = v;
               setState(() {
                 widget.order.status = v;
               });
             },
             itemBuilder:(c)=>[
              for (final (i,v) in widget.order.allSp)
                PopupMenuItem(value:i,child: Text(v,
                 textAlign:TextAlign.center,
                ),)
           ],
             child: RoyalShadowContainer(
               backgroundColor:RoyalColors.mainAppColor,
               child: const Text("تحديث حالة الطلبية",
                style:TextStyle(color:RoyalColors.white,
                ),
                 textAlign:TextAlign.center,
               ),
             ),
           ),
          const SizedBox(height:30,)
        ],
      ),
    );
  }

  Widget _title(final String title)=>
      Text(title,
       textAlign:TextAlign.center,
        style:const TextStyle(
          fontSize:16,
        ),
      );

  Widget _line()=> Container(
    height:1,
    margin:const EdgeInsets.symmetric(horizontal:40,vertical:3),
    decoration: BoxDecoration(
      color:RoyalColors.greyFaintColor
          .withValues(alpha: 0.7),
    ),
  );

  Widget _customerInfo(final String key,final dynamic value) =>
      Padding(
        padding: const EdgeInsets.symmetric(vertical:5.0,horizontal:4),
        child: Row(
          mainAxisAlignment:MainAxisAlignment.center,
          crossAxisAlignment:CrossAxisAlignment.center,
          children: [
             Text(" $key : ",style:const TextStyle(color:RoyalColors.greyFaintColor),),
            Text(value?.toString() ??""),
          ],
        ),
      );
}
