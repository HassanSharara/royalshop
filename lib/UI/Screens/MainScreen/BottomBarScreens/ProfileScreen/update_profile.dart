

import 'package:flutter/material.dart';
import 'package:royalshop/Functions/Handlers/ProfileHandler/profile_handler.dart';
import 'package:royalshop/Services/Language/provider/language_provider.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';
import 'package:sharara_laravel_sdk/ui.dart';

class UpdateProfile extends StatefulWidget {
  const UpdateProfile({super.key});

  @override
  State<UpdateProfile> createState() => _UpdateProfileState();
}

class _UpdateProfileState extends State<UpdateProfile> {
  final ProfileHandler handler = ProfileHandler()..init();


  @override
  void dispose() {
    super.dispose();
    Future.delayed(const Duration(seconds:3))
    .then((_)=>handler.dispose());
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title:const Text("تعديل الملف الشخصي"),
      ),
      body:ListView(
        padding:const EdgeInsets.all(8),
        children: [
          RoyalTextFormField(controller: handler.name,title:"الاسم الكامل",),
          const SizedBox(height:10,),
      RoyalTextFormField(controller: handler.email,title:"البريد الالكتروني",),
          const SizedBox(height:10,),
          PhoneTextEditor(model: handler.phoneAuthModel,
              isNumberVerified:()=> handler.phoneAuthModel.verified),
          const SizedBox(height:40,),
          const Text(" ( اختياري )",textAlign:TextAlign.center,),
          const SizedBox(height: 10,),
          RoyalTextFormField(controller: handler.password,title:"كلمة السر",isPassword:true,),
          const SizedBox(height: 10,),
          RoyalTextFormField(controller: handler.confirmationPassword,title:"تاكيد كلمة السر",isPassword:true,),
          const SizedBox(height:40,),
          RoyalRoundedButton(
            title:Language.update,
            onPressed:()async{
              final v = await FunctionHelpers.tryFuture(handler.update());
              if(v != true)return;
              await Future.delayed(const Duration(milliseconds:180));
              if(!context.mounted)return;
              Navigator.of(context).maybePop();
            },
          ),
          const SizedBox(height:40,),
        ],
      ),
    );
  }
}
