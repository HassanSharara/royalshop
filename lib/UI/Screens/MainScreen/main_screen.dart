
import 'package:flutter/material.dart';
import 'package:royalshop/Config/app_config.dart';
import 'package:royalshop/Services/Language/provider/language_provider.dart';
import 'package:sharara_bottom_bar/sharara_bottom_bar.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  late final PageController pageController ;
  int get index  => bottomBarController.index;
  final Duration animationDuration = const Duration(milliseconds:400);
  late final ShararaBottomBarController bottomBarController ;
  @override
  void initState() {
    bottomBarController =  ShararaBottomBarController(
        duration:animationDuration,
        circleNotchBackgroundColor:RoyalColors.mainAppColor,
        items:[
          ShararaBottomItem(child: const Icon(Icons.home),label:Language.home),
          ShararaBottomItem(child: const  Icon(Icons.category),label:Language.categories),
          ShararaBottomItem(child: const Icon(Icons.shopping_cart),label:Language.cart),
          ShararaBottomItem(child: const Icon(Icons.person),label:Language.profile),
        ],
      onPageChangedByTap:(final int index){
          _selectPage(index);
      }
    );
    pageController  = PageController(initialPage:index);
    super.initState();

  }

  @override
  Widget build(BuildContext context) {
    bottomBarController.backgroundColor = RoyalColors.getCanvasColor(context);
    return  Scaffold(
      bottomNavigationBar:
       ShararaBottomBar(
         controller:bottomBarController,
       )
      // Directionality(
      //   textDirection:TextDirection.ltr,
      //   child:BottomBarBubble(
      //     color: RoyalColors.mainAppColor,
      //     bubbleSize:15,
      //     selectedIndex:index,
      //     onSelect:_selectPage,
      //     backgroundColor:RoyalColors.getCanvasColor(context),
      //     height:70,
      //     items:items,
      //   ),
      //
      // )
        ,
      body:PageView(
        onPageChanged:(int i)async{
             if(lock)return;
             bottomBarController.changePageTo(i);
          },
        controller:pageController,
        children: ApplicationConfigs.homeScreenWidgets.toList()
      ),
    );
  }

  bool lock = false;
  
  _selectPage(final int index)async{
    lock = true;
    await pageController.animateToPage(
        index, duration:animationDuration,
        curve: Curves.easeInQuart);
    lock = false;
  }

}
