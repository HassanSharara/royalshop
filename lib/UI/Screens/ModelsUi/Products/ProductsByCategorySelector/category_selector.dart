
import 'package:flutter/material.dart';
import 'package:royalshop/Functions/Providers/PaginationProviders/Products/products_provider.dart';
import 'package:royalshop/Models/Api/Category/category.dart';
import 'package:royalshop/Models/Api/Product/product.dart';
import 'package:royalshop/UI/Screens/ModelsUi/Products/SingleProductViewOfGrid/single_product_widget_of_grid.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';
import 'package:sharara_laravel_sdk/ui.dart';

class ProductsByCatSelector extends StatefulWidget {
  const ProductsByCatSelector({super.key,
   required this.categories,
    this.selectedCategoryModel
  });
  final List<CategoryModel> categories;
  final CategoryModel? selectedCategoryModel;
  @override
  State<ProductsByCatSelector> createState() => _ProductsByCatSelectorState();
}
class _ProductsByCatSelectorState extends State<ProductsByCatSelector> {
  final ProductsProvider productsProvider = ProductsProvider();
  final ValueNotifier<CategoryModel?> selectedCategory = ValueNotifier(null);
  @override
  void initState() {
    productsProvider.init();

    super.initState();
    selectedCategory.value = widget.selectedCategoryModel;
    selectedCategory.addListener(_selectCatListener);
  }

  _selectCatListener(){
    final category = selectedCategory.value ;
    if(category==null && widget.selectedCategoryModel == null){
      productsProvider.cancelAllFilters();
      return;
    }
    final LaravelQueryBuilder queryBuilder = LaravelQueryBuilder.create;
    if(widget.selectedCategoryModel!=null)queryBuilder.where("category_id",value:widget.selectedCategoryModel!.id.toString());
    if(category!=null)queryBuilder.where("category_id",value:category.id.toString());
    productsProvider.filterNotifierBy(queryBuilder:
    queryBuilder
    );
  }

  @override
  void dispose() {
    productsProvider.dispose();
    selectedCategory.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        title:const Text("المنتجات"),
      ),
      body:LaravelIterableBuilder(
        topWidgets:(context)=>[
          SliverToBoxAdapter(
              child:ValueListenableBuilder(
                valueListenable: selectedCategory,
                builder:(BuildContext context,final CategoryModel? cat,_){
                  return SizedBox(
                    height:260,
                    width:size.width,
                    child:GridView.builder(
                        gridDelegate:const SliverGridDelegateWithMaxCrossAxisExtent(
                            maxCrossAxisExtent:165,
                            childAspectRatio: 0.9
                        ),
                        itemCount:widget.categories.length,
                        itemBuilder:(BuildContext context,final int index){
                          final CategoryModel category = widget.categories[index];
                          final bool selected = cat?.id!=null && cat?.id == category.id;
                          return  GestureDetector(
                            onTap:(){
                              if(selected){
                                selectedCategory.value = null;
                                return;
                              }
                              selectedCategory.value = category;
                            },
                            child: Container(
                              width:100,
                              height:100,
                              decoration:BoxDecoration(
                                  color:selected?RoyalColors.mainAppColor:null,
                                  borderRadius:BorderRadius.circular(40)
                              ),
                              margin:const EdgeInsets.symmetric(vertical:4.0,horizontal:8),
                              padding:const EdgeInsets.all(2.0),
                              child:Column(
                                mainAxisAlignment:MainAxisAlignment.center,
                                crossAxisAlignment:CrossAxisAlignment.center,
                                children: [
                                  LaravelCachedImage(
                                    model:category,
                                    shape:BoxShape.circle,
                                    height:80,
                                    width:80,
                                  ),
                                  const SizedBox(height:5,),
                                  Text(
                                    category.name??"",
                                    style:TextStyle(
                                        color:selected?RoyalColors.white:null
                                    ),)
                                ],
                              ),
                            ),
                          );
                        }),
                  );
                },
              )
          )
        ],
        provider:productsProvider,
        isGrid:true,
        builder:(BuildContext context,final ProductModel product,_){
          return SingleProductWidgetOfGrid(
              product: product
          );
        },
      ),
    );
  }
}
