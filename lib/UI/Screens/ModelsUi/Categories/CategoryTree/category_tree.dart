
import 'package:flutter/material.dart';
import 'package:royalshop/Functions/Providers/PaginationProviders/Category/categories_provider.dart';
import 'package:royalshop/Functions/Providers/PaginationProviders/Products/products_provider.dart';
import 'package:royalshop/Models/Api/Category/category.dart';
import 'package:royalshop/Models/Api/Product/product.dart';
import 'package:royalshop/UI/Screens/ModelsUi/Products/SingleProductViewOfGrid/single_product_widget_of_grid.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';
import 'package:sharara_laravel_sdk/ui.dart';

class CategoryTreeUI extends StatefulWidget {
  const CategoryTreeUI({super.key,required this.categoryModel});
  final CategoryModel categoryModel;

  @override
  State<CategoryTreeUI> createState() => _CategoryTreeUIState();
}

class _CategoryTreeUIState extends State<CategoryTreeUI> {
  late final CategoriesProvider categoriesProviderTub;
  late final ProductsByCategoryProvider productsProviderTub;
  @override
  void initState() {
    categoriesProviderTub =  CategoriesProvider(
        defaultQuery:LaravelQueryBuilder
            .create
            .where(
            "father_id",
            value:widget.categoryModel.id.toString()
        )
    );
    productsProviderTub = ProductsByCategoryProvider(
      id: widget.categoryModel.id.toString()
    );
    super.initState();
    categoriesProviderTub.init();
    productsProviderTub.init();
  }

  @override
  void dispose() {
    super.dispose();
    Future.delayed(const Duration(seconds:3))
    .then((_){
      productsProviderTub.dispose();
      categoriesProviderTub.dispose();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar:AppBar(
          title: Text(widget.categoryModel.name??""),
        ),

      body:LaravelIterableBuilder(
        key:UniqueKey(),
        provider: productsProviderTub,
        showTopAndBottomWidgetsIfEmpty:true,
        emptyTitle: "لا توجد منتجات",
        isGrid:true,
        autoInit:false,
        gridChildAspectRatio:0.5,
        sliverGridDelegate:const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent:250,
            childAspectRatio:0.6
        ),
        topWidgets:(BuildContext context)=>[

          ValueListenableBuilder(
              valueListenable:categoriesProviderTub.notifier,
              builder: (BuildContext context,final List<CategoryModel>? categories,_){

                if(categories == null ) return const SliverToBoxAdapter(child: SizedBox(height:10,width:15,child:LinearProgressIndicator(),),);

                return SliverGrid(
                    delegate:SliverChildBuilderDelegate(
                        (context,index){
                          final CategoryModel category = categories[index];
                          return GestureDetector(
                            onTap:()=>
                            FunctionHelpers
                            .jumpTo(context, 
                             CategoryTreeUI(categoryModel: category)
                            ),
                            child: SizedBox(
                              width:80,
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  key:UniqueKey(),
                                  children: [
                                    Expanded(
                                      child: LaravelCachedImage(
                                        key:UniqueKey(),
                                        model: category,
                                        shape:BoxShape.circle,
                                        fit:BoxFit.fill,
                                      ),
                                    ),
                                    const SizedBox(height:3,),
                                    SizedBox(
                                      height:25,
                                      child:FittedBox(
                                        fit:BoxFit.scaleDown,
                                        child:Text(category.name??"",
                                          overflow:TextOverflow.ellipsis,
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      childCount:categories.length
                    ),
                    gridDelegate:const
                    SliverGridDelegateWithMaxCrossAxisExtent(
                        maxCrossAxisExtent:80,
                       childAspectRatio:0.6
                    )
                );

              })
        ],
        builder:(BuildContext context,final ProductModel product,_){
          return SingleProductWidgetOfGrid(
              key:UniqueKey(),
              product: product
          );
        },
      ),
    );
  }
}
