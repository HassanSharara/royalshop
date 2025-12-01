

import 'package:flutter/material.dart';
import 'package:royalshop/Functions/Providers/PaginationProviders/Notifications/notifications.dart';
import 'package:royalshop/UI/Screens/Notifications/notification_page.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';
import 'package:sharara_laravel_sdk/ui.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final NotificationsProvider provider = NotificationsProvider()
  ..init();

  @override
  void dispose() {
    super.dispose();
    Future.delayed(const Duration(seconds: 4)).
    then((_)=>provider.dispose());
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title:const Text("الاشعارات"),
      ),
      body: LaravelIterableBuilder(provider: provider,
        builder:(context,notification,_){

         return GestureDetector(
           onTap:()=>FunctionHelpers
           .jumpTo(context,  SingleNotification(
             notification:notification,
           )),
           child: RoyalShadowContainer(
             margin:const EdgeInsets.symmetric(
               horizontal:4,
               vertical:6
             ),
             child:Row(
               children: [
                 RoyalShadowContainer(
                   shape:BoxShape.circle,
                   backgroundColor:RoyalColors.greyFaintColor.withValues(alpha:0.1),
                   shadowColor:RoyalColors.transparent,
                   child:const Icon(Icons.notifications,color:RoyalColors.orange,
                    size:27,
                   ),
                 ),
                 const SizedBox(width:8,),
                 Expanded(child: Column(
                   mainAxisAlignment:MainAxisAlignment.center,
                   crossAxisAlignment:CrossAxisAlignment.start,
                   children: [
                     Text(notification.title??"",

                       overflow:TextOverflow.ellipsis,
                       style:const TextStyle(
                       ),
                     ),
                     const SizedBox(height:4,),
                     Text(notification.body ?? "",
                       style: const TextStyle(
                         color:RoyalColors.greyFaintColor,
                         fontSize: 12
                       ),
                       overflow:TextOverflow.ellipsis,
                     )
                   ],
                 ))
               ],
             ),
           ),
         );
        },
      ),
    );
  }
}
