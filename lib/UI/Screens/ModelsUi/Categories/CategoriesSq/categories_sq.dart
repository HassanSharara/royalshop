
import 'package:flutter/material.dart';
import 'package:royalshop/Functions/Providers/PaginationProviders/Category/categories_provider.dart';
import 'package:royalshop/UI/Screens/ModelsUi/Categories/CategoryTree/category_tree.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';
import 'package:sharara_laravel_sdk/ui.dart';

class CategoriesSquares extends StatefulWidget {
  const CategoriesSquares({super.key});

  @override
  State<CategoriesSquares> createState() => _CategoriesSquaresState();
}

class _CategoriesSquaresState extends State<CategoriesSquares> {
  final CategoriesProvider provider = CategoriesProvider();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
      LaravelIterableBuilder(
        provider:provider,
        isGrid:true,
        autoInit:true,
        gridChildAspectRatio:0.6,
        builder:(context,model,index){
          return GestureDetector(

            onTap:()=>FunctionHelpers.jumpTo(context,
              CategoryTreeUI(
                categoryModel:model,
              )
            ),
            child: Container(

              margin:const EdgeInsets.symmetric(
                  vertical:3,
                horizontal: 3
              ),
              child: Stack(
                children: [
                  LaravelCachedImage(
                    model:model,
                  ),
                  Container(
                    decoration:BoxDecoration(
                      borderRadius:BorderRadius.circular(15),
                      color:RoyalColors.black.withValues(alpha:0.3),
                    ),
                  ),

                  Column(
                    mainAxisAlignment:MainAxisAlignment.end,
                    children: [
                      Text("  ${model.name??""}",
                       style:const TextStyle(
                         color:RoyalColors.white,
                         fontWeight:FontWeight.bold,
                         fontSize:16
                       ),
                        overflow:TextOverflow.ellipsis,
                      ),
                      const SizedBox(height:20,),
                    ],
                  )
                ]
              ),
            ),
          );
        },
      ),
    );
  }
}
