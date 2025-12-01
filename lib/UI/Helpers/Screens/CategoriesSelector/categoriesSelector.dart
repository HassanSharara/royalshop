import 'package:flutter/material.dart';
import 'package:royalshop/Functions/Providers/PaginationProviders/Category/categories_provider.dart';
import 'package:royalshop/Models/Api/Category/category.dart';
import 'package:royalshop/Services/Language/provider/language_provider.dart';
import 'package:royalshop/UI/Screens/ModelsUi/Categories/Single/single_square_category.dart';
import 'package:sharara_laravel_sdk/ui.dart';


class CategoriesSelector extends StatefulWidget {
  const CategoriesSelector({super.key,
    this.provider,
    required this.onSelect
  });
  final CategoriesProvider? provider;
  final Function(CategoryModel) onSelect;
  @override
  State<CategoriesSelector> createState() => _CategoriesSelectorState();
}

class _CategoriesSelectorState extends State<CategoriesSelector> {
  late final CategoriesProvider provider;
  final ValueNotifier<CategoryHolder?> notifier = ValueNotifier(null);
  @override
  void initState() {
    provider = widget.provider ?? CategoriesProvider();
    provider.init();
    super.initState();
  }


  @override
  void dispose() {
    if(widget.provider== null){
      Future.delayed(const Duration(seconds: 3))
          .then((_)=>provider.dispose());
    }
    super.dispose();
    Future.delayed(const Duration(seconds:2))
    .then((_){
      notifier.dispose();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:Text(Language.categories),),
      body:
      ValueListenableBuilder(
        valueListenable:notifier,
        builder:(context,final CategoryHolder? holder,_){
          if(holder != null ) {
            return ListView(
              children: [

                RoyalRoundedButton(
                  onPressed:(){
                    if(holder.father != null ){
                      _onModelTap(CategoryHolder(category: holder.father!));
                      return;
                    }
                    notifier.value = null;
                  },
                  title:Language.back,
                ),

                const SizedBox(height: 20,),
                GridView(
                    shrinkWrap:true,
                    primary:false,
                    gridDelegate:
                    const SliverGridDelegateWithMaxCrossAxisExtent(
                        maxCrossAxisExtent:200,
                        childAspectRatio: 0.8
                    ),
                   children:
                  holder.category.children.map(
                      (model) {
                        return GestureDetector(
                            onTap:(){
                               _onModelTap(
                                 CategoryHolder(
                                     category: model,
                                    father:holder.category
                                 )
                               );
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: SingleSquareCategoryUi(categoryModel: model),
                            ));
                      }
                  ).toList(),
                ),
              ],
            );
          }
          return LaravelIterableBuilder(
            provider: provider,
            isGrid:true,
            builder:(context,CategoryModel categoryModel,_){
              return GestureDetector(
                  onTap:(){
                    _onModelTap(CategoryHolder(category: categoryModel));
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SingleSquareCategoryUi(categoryModel: categoryModel),
                  ));
            },
          );
        },
      ),
    );
  }

  _onModelTap(final CategoryHolder holder)async{
    if(holder.category.children.isEmpty){
      Navigator.pop(context);
      await Future.delayed(const Duration(milliseconds:150));
      widget.onSelect(holder.category);
    }
     notifier.value = holder;
  }
}

final class CategoryHolder {
  final CategoryModel category;
  final CategoryModel? father;
  const CategoryHolder(
         {required this.category,this.father}
      );
}