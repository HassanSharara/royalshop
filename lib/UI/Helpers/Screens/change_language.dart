
import 'package:flutter/material.dart';
import 'package:royalshop/Services/Language/abstraction/language_interface.dart';
import 'package:royalshop/Services/Language/provider/language_provider.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';
import 'package:sharara_laravel_sdk/ui.dart';

class ChangeLanguage extends StatelessWidget {
  const ChangeLanguage({super.key});
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
        valueListenable:LanguageProvider.instance.languageNotifier,
        builder:(BuildContext context,final LanguageInterFace  language,_){
          return Scaffold(
            key:UniqueKey(),
            appBar:AppBar(
              title: Text(Language.theLanguage),
            ),
            body:ListView(
              padding:const EdgeInsets.all(10),
              children: [
                GridView.count(

                  crossAxisCount: 2,
                  shrinkWrap:true,
                  primary:true,
                  childAspectRatio:1.8,
                  children:
                  LanguageProvider.supportedLanguage
                      .map((lan)=>
                      GestureDetector(
                        onTap:()=>LanguageProvider.instance
                            .changeNotifier(lan),
                        child: RoyalShadowContainer(
                          margin:const EdgeInsets.all(10),
                          shadowColor:lan.locale.languageCode == language
                              .locale.languageCode ? RoyalColors.mainAppColor
                              :null,
                          child:Center(child: Text(lan.languageName)),
                        ),
                      )
                  ).toList(),
                ),
              ],
            ),
          );
        },
    );
  }
}
