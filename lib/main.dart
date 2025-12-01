
import 'package:flutter/material.dart';
import 'package:royalshop/Functions/Initializers/initialize.dart';
import 'package:royalshop/Services/Language/provider/language_provider.dart';
import 'package:royalshop/UI/Screens/MainScreen/main_screen.dart';
import 'package:sharara_laravel_sdk/ui.dart';
Future<void> main()async{
  await AppInitializer.initMainUiApp();
  runApp(LaravelAppBuilder(
    builder:(_)=>const AppEntry(),
  ));
}

class AppEntry extends StatefulWidget {
  const AppEntry({super.key});

  @override
  State<AppEntry> createState() => _AppEntryState();
}

class _AppEntryState extends State<AppEntry> {
  @override
  Widget build(BuildContext context) =>
     ValueListenableBuilder(
         valueListenable:LanguageProvider.instance.languageNotifier,
         builder:(_,__,___)=>
          MainScreen(
            key:UniqueKey(),
          )
     );

}
