
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:royalshop/Constants/Assets/Images/images.dart';
import 'package:royalshop/Constants/Assets/Svg/sv.dart';
import 'package:royalshop/Models/Api/Customer/customer_model.dart';
import 'package:royalshop/Models/Api/Shop/shop.dart';
import 'package:royalshop/Models/Helpers/ImageUploadModel/image_upload_model.dart';
import 'package:royalshop/Services/Language/provider/language_provider.dart';
import 'package:royalshop/UI/Screens/ModelsUi/Orders/vendor_orders.dart';
import 'package:royalshop/UI/Screens/ShopPanel/CreateAndUpdateShop/create_and_update_shop.dart';
import 'package:royalshop/UI/Screens/ShopPanel/Products/all.dart';
import 'package:royalshop/UI/Screens/ShopPanel/ShippingArea/shipping_area.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';
import 'package:sharara_laravel_sdk/ui.dart';

class ShopDashboard extends StatelessWidget {
  const ShopDashboard({super.key});
  @override
  Widget build(BuildContext context) {
    return RequiredAuthScreen(
      userBuilder:(BuildContext context,final CustomerModel model){
        final ShopModel? shopModel = model.shop;


        if(shopModel==null)return CreateAndUpdateShop(shopModel:shopModel);
        return  ShopPanel(shopModel:shopModel,) ;
      },
    );
  }
}

class ShopPanel extends StatefulWidget {
  const ShopPanel({super.key,
   required this.shopModel
  });
  final ShopModel shopModel;

  @override
  State<ShopPanel> createState() => _ShopPanelState();
}

class _ShopPanelState extends State<ShopPanel> {
  late final ValueNotifier<ImageUploadModel?> uploader;
  @override
  void initState() {
    uploader = ValueNotifier(ImageUploadModel(imageUrl:widget.shopModel.imageUrl));
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [

        SliverAppBar(
          leading:
            GestureDetector(
              onTap:()=>Navigator.maybePop(context),
              child: RoyalShadowContainer(
                margin:const EdgeInsets.all(4),
                backgroundColor:RoyalColors.mainAppColor,
                shape: BoxShape.circle,
                child:const Icon(Icons.arrow_back,color:RoyalColors.white,),
              ),
            ),
          expandedHeight:300,
          pinned:true,
          flexibleSpace:LaravelCachedImage(
            model:widget.shopModel,
            radius:0,
            fit:BoxFit.cover,
            errorWidget:const SizedBox(),
          ),
        ),
       const  SliverToBoxAdapter(
          child:SizedBox(height:10,),
        ),
        SliverGrid.extent(
          maxCrossAxisExtent: 220 ,
          childAspectRatio:0.9,
          crossAxisSpacing: 4,
          children: [

            item(
              onTap:()=>
                FunctionHelpers.jumpTo(
                  context,
                  const VendorProducts()
                )
                ,
                label:Language.products,
                assetIcon:Image.asset(
              ImagesConstants.product
            )),


            item(
                onTap:()=>FunctionHelpers.jumpTo(context,CreateAndUpdateShop(
                  shopModel:widget.shopModel,
                )),
                label: Language.shopSettings,
             assetIcon:FittedBox(
               fit:BoxFit.contain,
               child: Image.asset(
                 ImagesConstants.shop
               ),
             )
            ),



            item(
                onTap:()=>FunctionHelpers.jumpTo(context,
                const VendorOrders()),
                label: Language.orders, assetIcon:Image.asset(
              ImagesConstants.orders
            )),


            item(
                onTap:()=>FunctionHelpers.jumpTo(context,
                    const EditShippingArea()
                ),
                label: Language.shippingAreas,
                assetIcon:Image.asset(
              ImagesConstants.mapLocation
            )),

const  SizedBox(
              height: 40,
            )
          ],
        )
      ],
    );


  }

  Widget item({required final String label,
    required final Widget assetIcon,
    final GestureTapCallback? onTap
  }){

    return GestureDetector(
      onTap: onTap,
      child:RoyalShadowContainer(
        boxShadow: [
          BoxShadow(
            color: RoyalColors.mainAppColor.withValues(alpha: 0.09 ),
            spreadRadius:4,
            blurRadius:8
          )
        ],
        margin:const EdgeInsets.symmetric(
          vertical:4,
          horizontal:3
        ),
        child:Column(
          children: [
            Expanded(child: Padding(
              padding: const EdgeInsets.all(17.0),
              child: assetIcon,
            )),
            SizedBox(height:25,
              child:Text(label),
            )
          ],
        ),
      ),
    );
  }
}
