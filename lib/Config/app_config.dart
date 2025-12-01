
import 'package:flutter/material.dart';
import 'package:royalshop/Services/Language/provider/language_provider.dart';
import 'package:royalshop/UI/Screens/CartPage/cart_page.dart';
import 'package:royalshop/UI/Screens/MainScreen/BottomBarScreens/HomeScreen/home_screen.dart';
import 'package:royalshop/UI/Screens/MainScreen/BottomBarScreens/ProfileScreen/profile.dart';
import 'package:royalshop/UI/Screens/ModelsUi/Categories/CategoriesSq/categories_sq.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';
import 'package:sharara_laravel_sdk/ui.dart';
import 'package:intl/intl.dart' as intl;
final class ApplicationConfigs {

  // static const String mainAppUrl = "http://192.168.0.187/dev/projects/qur/public";
  // static const String mainAppUrl = "http://192.168.252.191/dev/projects/qur/public";
  static const String mainAppUrl = "https://royalboard.org/host_services/qur/public";
  static const String apiKey = "\$@6846546FGdasdfa864f68gd868d4g684jk5g8kf4684864eg68w4g684kt864j8er4gw68e46v544\$#%788894684fdsg__(03242342134_+4w653425623456)";
  static const String appName = "متجر ";

  static List<Widget> get homeScreenWidgets => [
    const HomeScreen(),
    const CategoriesSquares(),
    const Padding(
      padding:  EdgeInsets.only(bottom: 22.0),
      child:  CartPageBody(),
    ),
    const ProfileScreen(),
  ];



  static String priceToString( double? p){
    p ??=0;
    return "${intl.NumberFormat("#,##0","en_us").format(p)} ${Language.currency}";
  }

  static get _brightness => ShararaThemeController.instance.brightness;


  static List<ShararaTheme> themes  =  [
  ShararaTheme(themeName: "الازرق", themeId: "default",brightness:_brightness),

  ShararaTheme(
  themeName: "الاندييجو",
  mainColor:Colors.indigo,
  brightness:_brightness,
  secondaryColor:RoyalColors.blue),
  ShararaTheme(themeName: "الاحمر",mainColor:Colors.red,brightness:_brightness,
  secondaryColor:const Color.fromRGBO(125, 10, 10,0.9)
  ),
  ShararaTheme(themeName: "الاخضر",mainColor:Colors.green,brightness:_brightness,
  secondaryColor:const Color.fromRGBO(138, 218, 178,1)
  ),
  ShararaTheme(themeName: "الارجواني",mainColor:Colors.purple,brightness:_brightness,
  secondaryColor:RoyalColors.indigoAccent
  ),
  ShararaTheme(themeName: "الزهري والسمائي",mainColor:Colors.pink,brightness:_brightness,
  secondaryColor:RoyalColors.lightBlue
  ),
  ShararaTheme(
  themeName: "الزهري والارجواني",mainColor:Colors.pink,brightness:_brightness,
  secondaryColor:RoyalColors.purple
  ),
  ShararaTheme(themeName: "البرتقالي",mainColor:Colors.orange,brightness:_brightness,
  secondaryColor:const Color.fromRGBO(239, 156, 102,1)
  ),
  ShararaTheme(themeName: "الجوزي",mainColor:Colors.brown,brightness:_brightness,
  secondaryColor:const Color.fromRGBO(236, 177, 118,0.9)
  ),
  ShararaTheme(themeName: "الازرق الفاتح",mainColor:Colors.lightBlueAccent,brightness:_brightness,
  secondaryColor:RoyalColors.indigoAccent
  ),
  ShararaTheme(themeName: "الفستقي",
  mainColor:Colors.teal,brightness:_brightness,
  secondaryColor:const Color.fromRGBO(255, 158, 170,0.9)
  ),

  ShararaTheme(themeName: "الفستقي والسمائي",mainColor:Colors.teal,brightness:_brightness,
  secondaryColor:RoyalColors.lightBlue
  ),
  ShararaTheme(themeName: "البحري الرصاصي",mainColor:Colors.blueGrey,brightness:_brightness,
  secondaryColor:RoyalColors.blue
  ),
  ShararaTheme(themeName: "الاصفر",mainColor:Colors.amber,brightness:_brightness,
  secondaryColor:const Color.fromRGBO(255, 221, 149,0.9)
  ),

  ];

}



class WhatsAppConfig {
   WhatsAppConfig._();


   /// facebook application id for zeesko 748793689979258
   // /curl -i -X GET \ "https://graph.facebook.com/v20.0/199612466562225?access_token=EAAKpBh3muXoBO4QsLvuYe7Fk6ZA580fBrbPsves2JGsMW4GGAU8Lipmho0c0GfrUZCBa1uasZA9Rh1GsZAZB9ZBNjeZBcY8khEKvC9cZCJKFEs5Tinuec7gyTrWV1ACcFEQZAAEN86l4StjSeOlKsJanGd75fTRodboSglmuySDv4A1JKSjtvWuWKoDrdSuxZBAdjw
   // static const String templateName = "royal_authentication";
   // static const String fromPhoneId = "199612466562225";
   // static const String accessToken = "EAAKpBh3muXoBO4QsLvuYe7Fk6ZA580fBrbPsves2JGsMW4GGAU8Lipmho0c0GfrUZCBa1uasZA9Rh1GsZAZB9ZBNjeZBcY8khEKvC9cZCJKFEs5Tinuec7gyTrWV1ACcFEQZAAEN86l4StjSeOlKsJanGd75fTRodboSglmuySDv4A1JKSjtvWuWKoDrdSuxZBAdjw";
   static const String templateName = "swia_auth";
   static const String accessToken = "EAAMpxfZBIDlwBO4BOlSDX28BofQadZAB2WF2sES3JtvozUqAI9p0eIAFZC41IZAJE4MSGZCcQb5w74RrS6rf6LdP41UreJpTiOKTRZBs70SI9E21LNQZB7qRB1vHDtJ72ZB11u72p9wgnXCTY7N7UAjZB3NggXpN8pmDWrQEFAsFD0epHGTpqSo9XBPa3Kt1BaBL4VslnmU2Tu4pC";
   static const String fromPhoneId = "140455345827741";
   // static const String templateName = "royal_authentication";
   // static const String accessToken = "EAAKpBh3muXoBO232cpcm7WzU3vUfC1JfZCaZAqiZBO7acjGxCpwj9BfrtsD8BMS3UIjBS70nJeMS7cjZCh3EZAlhtxPeWbA4DwcZAFwLAFbDJJsNoLGvfsjOYqjMf4aQvTdLfrlZBZCpjLkVLK6TX5aJjykdLYUE1EAYZBUHNZBB6qgpNdWZAPHq0pBAaQLk18jvZCOb";
   // static const String fromPhoneId = "140556769151074";
}