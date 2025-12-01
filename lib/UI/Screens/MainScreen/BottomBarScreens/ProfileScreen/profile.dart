
import 'package:flutter/material.dart';
import 'package:royalshop/Functions/Providers/Statics/UserProvider/user_provider.dart';
import 'package:royalshop/Models/Api/Customer/customer_model.dart';
import 'package:royalshop/Services/Language/provider/language_provider.dart';
import 'package:royalshop/UI/Screens/CartPage/cart_page.dart';
import 'package:royalshop/UI/Screens/MainScreen/BottomBarScreens/ProfileScreen/update_profile.dart';
import 'package:royalshop/UI/Screens/ModelsUi/Orders/all_orders.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';
import 'package:sharara_laravel_sdk/ui.dart';


class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {


    return RequiredAuthScreen(
      userBuilder:(final BuildContext context,final CustomerModel user){
        return Scaffold(
          body:ListView(
            children: [
              SnakeLikeBackgroundProfileHeaders(

                onEditProfileTap:()async{

                  await UserProvider.updateProfileImage();
                },
                profileImageWidget:
                LaravelCachedImage(
                  width:80,
                  height:80,
                  shape:BoxShape.circle,
                  model:user,
                  errorWidget:SizedBox(
                    height:80,width:80,
                    child: Icon(Icons.person,
                      size: 70,
                      color:RoyalColors.mainAppColor,),
                  ),
                ),
              ),

              const SizedBox(height:100,),

             ListView(
               shrinkWrap:true,
               primary:false,
               padding:const EdgeInsets.all(10),
               children: [

                 item(
                   Language.name,
                   value:user.name
                 ),


                 item(
                   Language.phone,
                   child:
                     Text(user.phone??"",
                      textDirection:TextDirection.ltr,
                     ),
                   tapIcon:Icons.copy,
                   onTap:()=>FunctionHelpers.copyString(user.phone??"")
                 ),



                 item(
                     Language.email,
                     value:user.email??"xx@gmail.com"
                 ),

                 item(
                     Language.cart,
                     value:"..",
                     onTap:(){
                       FunctionHelpers.jumpTo(context,
                        const CartPage()
                       );
                     }
                 ),
                 item(
                     "جميع طلباتك",
                     value:"..",
                     onTap:(){
                       FunctionHelpers.jumpTo(context,
                        const AllOrders()
                       );
                     }
                 ),

                      item(
                     Language.settings,
                          value:"..",
                          onTap:(){
                       FunctionHelpers.jumpTo(context,
                        const ShararaThemePicker()
                       );
                     }
                 ),
                      item(
                      "تعديل ملفك الشخصي",
                          value:"..",
                          onTap:(){
                       FunctionHelpers.jumpTo(context,
                        const UpdateProfile()
                       );
                     }
                 ),



                      item(
                     Language.logout,
                          value:"..",
                          tapIcon:Icons.logout,
                          onTap:(){
                         ShararaDialogController
                         .instance
                             .doYouReallyWantToTakeThisAction(
                           DialogAskHolder(onAgree: ()async{UserProvider.instance.logout();})
                         );
                     }
                 ),

                 item(
                     "حذف الحساب",
                     value:"..",
                     tapIcon:Icons.delete,
                     onTap:(){
                       ShararaDialogController
                           .instance
                           .doYouReallyWantToTakeThisAction(
                           DialogAskHolder(onAgree: ()async{UserProvider.instance.logout();})
                       );
                     }
                 ),

                 const SizedBox(height:20,)
               ],
             )

            ],
          ),
        );
      },
    );
  }

  Widget item (final String key,{
    final String? value,
    final Widget? child,
    final IconData? tapIcon,
    final GestureTapCallback? onTap
  }){
    return  GestureDetector(
      onTap:onTap,
      child: RoyalShadowContainer(
        margin:const EdgeInsets.symmetric(
          vertical:8
        ),
        child:
        Row(
          mainAxisAlignment:MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment:CrossAxisAlignment.start,
              children: [
               Text(key,
                   style:const TextStyle(fontSize:18,fontWeight:FontWeight.bold),
                 ),
                   if(child!=null)
                     child
                   else
                     Text(value??"")]
            ),

            if(onTap!=null)
              Icon(tapIcon??Icons.arrow_forward_ios,size:16,)
          ],
        ),
      ),
    );
  }
}


