
import 'package:flutter/material.dart';
import 'package:royalshop/Models/Api/Category/category.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';
import 'package:sharara_laravel_sdk/ui.dart';

class SingleSquareCategoryUi extends StatelessWidget {
  const SingleSquareCategoryUi({super.key,
   required this.categoryModel
  });
  final CategoryModel categoryModel;
  @override
  Widget build(BuildContext context) {
    return LaravelCachedImage(
      model:categoryModel,
      child:Container(
        decoration:BoxDecoration(
          borderRadius:BorderRadius.circular(15),
          color:RoyalColors.black.withOpacity(0.2)
        ),
        child:Column(
          mainAxisAlignment:MainAxisAlignment.end,
          crossAxisAlignment:CrossAxisAlignment.center,
          children: [
            Text(categoryModel.name??"",textAlign: TextAlign.center,
               style:const TextStyle(
                 color:RoyalColors.white
               ),
            ),
          ],
        ),
      ),
    );
  }
}
