import 'dart:async';
import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:royalshop/Config/app_config.dart';
import 'package:royalshop/Constants/ApiUrls/api.dart';
import 'package:royalshop/Constants/Assets/Images/images.dart';
import 'package:royalshop/Constants/Boxes/boxes.dart';
import 'package:royalshop/Functions/Providers/Statics/UserProvider/user_provider.dart';
import 'package:royalshop/Models/Api/Customer/customer_model.dart';
import 'package:royalshop/Services/Language/provider/language_provider.dart';
import 'package:royalshop/firebase_options.dart';
import 'package:sharara_laravel_sdk/http.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';
import 'package:sharara_laravel_sdk/ui.dart';

final class AppInitializer {
   AppInitializer._();
   static  Future<void> initMainUiApp()async{
     WidgetsFlutterBinding.ensureInitialized();
     await _initFirebase();
     await _initLaravelSdk();
     LanguageProvider.instance.init();
   }


   // static final completer = _LocalCompleter(
   //     builder:()async{
   //       return await
   //       FunctionHelpers.tryFuture(FirebaseMessaging.instance.getToken());
   //     }
   // );
   static  _initLaravelApiHeadersRequest()async{
     ShararaHttp.defaultHeaders = {
       "Content-Type":"Application/Json",
       "Accept":"Application/Json",
       "Authorization":"Bearer ${ApplicationConfigs.apiKey}",

     };

     ShararaHttp.onGetHeadersInvoked = (final Map<String,dynamic> defaultHeaders){


       final String? token = (UserProvider.instance.user)?.apiToken;
       if(token==null)return null;
       // final String? fcm = completer.value;
       // if(fcm != null) {
       //   defaultHeaders.addEntries(
       //    [ MapEntry("X-FAPI-TOKEN", fcm)]
       //   );
       //   print("body is $defaultHeaders");
       // }
       return defaultHeaders..['Authorization'] = "Bearer $token";
     };

     // await completer.builder();
     final String? fcm = await FunctionHelpers.tryFuture(FirebaseMessaging.instance.getToken());
     LaravelHttp.instance.post
       <LaravelResponse>
       (
         url:CustomerApiUrls.refresh,
       data:FormData.fromMap({
         if(fcm!=null)
           "fcm":fcm
       })
       );
   }

   static Future<void> _initLaravelSdk()async{
     await Hive.initFlutter();
     await LaravelSDKInitializer.initialize(
       withBoxesNames:BoxesNames.systems,
       configurations:()=>
       LaravelConfigurations(
               activateFBPhoneAuth:false,
               whatsAppAuthor:const WhatsAppAuthor(
                   accessToken: WhatsAppConfig.accessToken,
                   fromPhoneNumberId: WhatsAppConfig.fromPhoneId,
                   templateName: WhatsAppConfig.templateName
               ),
               appName: ApplicationConfigs.appName,
               mainApiUrl:ApplicationConfigs.mainAppUrl,
               logoPath: ImagesConstants.logo,)
     );

     ShararaThemeController
         .instance

       ..setupNewThemes(themes:ApplicationConfigs.themes)
       ..setNewFont("shamel");
     
     AuthProvider.signNewAuthProvider(
       AuthProvider<CustomerModel>((js)=>CustomerModel.fromJson(js))
     ).init();
     await _initLaravelApiHeadersRequest();
   }
   static Future<void> _initFirebase()async{
     await Firebase.initializeApp(
       options:DefaultFirebaseOptions.currentPlatform
     );
     await FirebaseAppCheck.instance.activate();

   }

 }


 //
 // final class _LocalCompleter<T> {
 //   T? _value;
 //   final Future<T?> Function() builder;
 //   _LocalCompleter({required this.builder});
 //
 //
 //   T? get value {
 //     _run();
 //     return _value;
 //   }
 //
 //   _run(){
 //     builder().then((f){
 //       if(f==null)return;
 //       _value = f;
 //     });
 //   }
 // }