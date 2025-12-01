import 'package:flutter/material.dart';
import 'package:royalshop/Constants/Assets/Images/images.dart';
import 'package:royalshop/Models/Api/Notification/notification.dart';
import 'package:sharara_laravel_sdk/ui.dart';

class SingleNotification extends StatefulWidget {
  const SingleNotification({super.key,required this.notification});
  final NotificationModel notification;
  @override
  _SingleNotificationState createState() => _SingleNotificationState();
}
class _SingleNotificationState extends State<SingleNotification> {
  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar:AppBar(
        title:const Text('الاشعار',style:TextStyle(fontWeight:FontWeight.bold),),
        centerTitle:true,
      ),
      body:ListView(
        padding:EdgeInsets.zero,
        children:[
          if(widget.notification.modelImageUrl!=null)
            Column(
              children:[

                LaravelCachedImage(
                  model:widget.notification,
                  width:size.width,
                  height:size.height/2.5,
                  borderRadius:const BorderRadius.all(Radius.circular(15)),
                )

              ],
            )
          else Column(
            children: [
              const SizedBox(height:20,),
              Image.asset(ImagesConstants.logo,height:120,width:120,),
            ],
          ),
          const SizedBox(height:20,),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(widget.notification.title??"",style:const TextStyle(fontWeight:FontWeight.bold,fontSize:17),textAlign:TextAlign.center,),
          ),
          const SizedBox(height:20,),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(widget.notification.body??"",textAlign:TextAlign.center),
          ),


        ],),
    );
  }
}
