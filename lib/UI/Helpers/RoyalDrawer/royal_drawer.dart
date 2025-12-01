
import 'package:flutter/material.dart';
import 'package:royalshop/Constants/Assets/Images/images.dart';
import 'package:royalshop/Functions/Providers/Statics/UserProvider/user_provider.dart';
import 'package:royalshop/Models/Api/Customer/customer_model.dart';
import 'package:royalshop/Services/Language/provider/language_provider.dart';
import 'package:royalshop/UI/Helpers/Screens/change_language.dart';
import 'package:royalshop/UI/PrivacyAndPolicy/privacy_and_policy.dart';
import 'package:royalshop/UI/Screens/CartPage/cart_page.dart';
import 'package:royalshop/UI/Screens/ShopPanel/Dashboard/shop_dashboard.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';


class RoyalDrawer extends StatefulWidget {
  const RoyalDrawer({super.key});

  @override
  State<RoyalDrawer> createState() => _RoyalDrawerState();
}

class _RoyalDrawerState extends State<RoyalDrawer> {
  @override
  Widget build(BuildContext context) {

    return Drawer(
      child:Column(
        children: [
         Container(
           height:240,
           decoration:const BoxDecoration(
             image:DecorationImage(
               image:AssetImage(ImagesConstants.drawer),
               fit:BoxFit.fill
             )
           ),
         ),
         Expanded(
           child:ListView(
             children: [


               item(label: Language.privacy, icon: Icons.privacy_tip_outlined,
                 onTap:(){
                  FunctionHelpers
                  .jumpTo(context, const PrivacyPolicyPage());
                 }
               ),
               item(label: Language.cart, icon: Icons.shopping_cart,
                 onTap:(){
                  FunctionHelpers
                  .jumpTo(context, const CartPage());
                 }
               ),
               item(label: "راسلنا واتساب", icon: Icons.message,
                 onTap:(){
                   FunctionHelpers
                       .openWhatsAppFor(phone:"+9647731702893", message: 'مرحبا اريد اتواصل وياكم بخصوص مجمع اورجنال '

                   );
                 }
               ),
               item(label: "اتصل بنا", icon: Icons.phone,
                 onTap:(){
                  FunctionHelpers
                  .phoneCall("07731702893"
                  );
                 }
               ),


               // item(
               //     onTap:(){
               //       FunctionHelpers
               //       .jumpTo(context, const ChangeLanguage());
               //     },
               //     label:Language.theLanguage,
               //     icon: Icons.language),
               // if(isAuthenticated)
               //
               // ...[

               if(isAuthenticated &&
                UserProvider.instance
               .user?.id == 12
               )
                 item(
                     onTap:(){
                       FunctionHelpers.jumpTo(
                        context,
                        const ShopDashboard()
                       );
                     },
                     label:
                 user?.shop!=null?
                     Language.yourShop
                     :
                 Language.createShop, icon: Icons.add_business_sharp),
               // ],

               if(isAuthenticated)
               item(label: Language.logout, icon: Icons.logout,onTap:(){
                 UserProvider.instance.logout();
                 FunctionHelpers.toast(Language.doneSuccessfully,status:true);
               }),
             ],
           ),
         )
        ],
      ),
    );
  }

  bool get isAuthenticated => user!=null;
  CustomerModel? get user => UserProvider.instance.user;

  Widget item({required final String label,required final IconData icon,
   final GestureTapCallback? onTap
  }){
    return InkWell(
      onTap:()async{
        Navigator.pop(context);
        await Future.delayed(const Duration(milliseconds:100));
        if(onTap!=null)onTap();
        },
      splashColor:RoyalColors.mainAppColor.withOpacity(0.1),
      child: Padding(
        padding:const EdgeInsets.symmetric(vertical:12,horizontal:3),
        child:Row(
          mainAxisAlignment:MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Row(
                children: [
                  Icon(icon
                    // ,size:18,
                  ),
                  const SizedBox(width:5,),
                  Text(label,style:const TextStyle(
                    // fontSize:14
                  ),)
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios_sharp
                // ,size:18
                ,color:RoyalColors.greyFaintColor)
          ],
        ),
      ),
    );
  }
}
