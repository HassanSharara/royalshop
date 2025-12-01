import 'package:flutter/material.dart';
import 'package:royalshop/Constants/Assets/Images/images.dart';
import 'package:royalshop/Functions/Handlers/CreateShopHandler/create_and_update_shop_handler.dart';
import 'package:royalshop/Models/Api/Shop/shop.dart';
import 'package:royalshop/UI/Helpers/ImageUploaderUi/image_uploader_ui.dart';
import 'package:sharara_laravel_sdk/ui.dart';

class CreateAndUpdateShop extends StatefulWidget {
  const CreateAndUpdateShop({super.key,
    this.shopModel
  });
  final ShopModel? shopModel;
  @override
  State<CreateAndUpdateShop> createState() => _CreateAndUpdateShopState();
}

class _CreateAndUpdateShopState extends State<CreateAndUpdateShop> {

  late final CreateAndUpdateShopHandler handler;

  @override
  void initState() {
    handler = CreateAndUpdateShopHandler(shopModel: widget.shopModel);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar:AppBar(
        title:const Text("متجرك"),
      ),
      body:ListView(
        children: [
          ImageUploaderHolderUi(
            uploadModelNotifier: handler.uploadModelNotifier,
           height:300,
          ),
          const SizedBox(height:10,),

          RoyalTextFormField(title: "اسم المتجر", controller: handler.name),
          space,
          RoyalTextFormField(title: "وصف المتجر", controller: handler.description),
          space,

          PhoneTextEditor(
              model: handler.phoneAuthModel,
              isNumberVerified:()=>handler.isPhoneNumberValid,
              onVerified:(){
                 handler.verifyCurrentPhoneNumber();
              },
          ),

          // space,
          // RoyalTextFormField(title: "سعر التوصيل العام", controller: handler.deliveryPrice,
          //  inputType:TextInputType.phone,
          // ),

          const SizedBox(height:20,),

          RoyalRoundedButton(
            title: "تقدم",
            onPressed:()async{
              await handler.updateCustomerShop(context);
            },
          ),

          const SizedBox(height:30,),
        ],
      ),
    );
  }

  final SizedBox space = const SizedBox(height:15,);
}
