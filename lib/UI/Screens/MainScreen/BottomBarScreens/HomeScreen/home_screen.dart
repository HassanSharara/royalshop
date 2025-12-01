import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:royalshop/Constants/Assets/Images/images.dart';
import 'package:royalshop/Functions/Providers/PaginationProviders/Banners/all_banners_provider.dart';
import 'package:royalshop/Functions/Providers/PaginationProviders/Category/categories_provider.dart';
import 'package:royalshop/Functions/Providers/PaginationProviders/Products/products_provider.dart';
import 'package:royalshop/Models/Api/Banner/banner_model.dart';
import 'package:royalshop/Models/Api/Category/category.dart';
import 'package:royalshop/Models/Api/Product/product.dart';
import 'package:royalshop/Services/Language/provider/language_provider.dart';
import 'package:royalshop/UI/Helpers/RoyalDrawer/royal_drawer.dart';
import 'package:royalshop/UI/Helpers/Widgets/MainAppBar/main_app_bar.dart';
import 'package:royalshop/UI/Screens/ModelsUi/Categories/CategoryTree/category_tree.dart';
import 'package:royalshop/UI/Screens/ModelsUi/Products/SingleProductViewOfGrid/single_product_widget_of_grid.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';
import 'package:sharara_laravel_sdk/ui.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}


class _HomeScreenState extends State<HomeScreen> {

  late final CategoriesProvider categoriesTup ;
  late final AllBannersProvider bannerTup ;
  late final ProductsProvider productTup;
  AllBannersProvider get bannersProvider => bannerTup;
  CategoriesProvider get categoriesProvider => categoriesTup;
  ProductsProvider get productsProvider => productTup;
  final List<_HomeProductSelector> productsTypesList = _HomeProductSelector._generate;
  late final ValueNotifier<_HomeProductSelector> _prNotifier ;

  bool disposed = false;

  @override
  void initState() {
    _prNotifier =  ValueNotifier(productsTypesList.first);
    bannerTup = AllBannersProvider();
    categoriesTup = CategoriesProvider()
      ..defaultFilterNotifierBy(
          queryBuilder:
          LaravelQueryBuilder
                       .create
                       .whereNull("father_id")
      );
    productTup = ProductsProvider();
    super.initState();
    bannersProvider.init();
    categoriesTup.init();
    productTup.init();
  }



  @override
  void dispose() {
    disposed = true;
    Future.delayed(const Duration(seconds: 4))
    .then((_){
      categoriesTup.dispose();
      bannerTup.dispose();
      productTup.dispose();
      _prNotifier.dispose();
      for(final p in productsTypesList){
        p.provider.dispose();
      }
    });
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final Size size = MediaQuery.of(context).size;
    return Scaffold(
      drawer:const RoyalDrawer(),
      appBar:MainAppBar(context,title: Text(Language.home),),
      body:RefreshIndicator(
        onRefresh:()async{
          await bannersProvider.refresh();
          await productsProvider.refresh();
          await categoriesProvider.refresh();
        },
        child: CustomScrollView(
          slivers: [

            /// Home Screen Banner Section
            SliverToBoxAdapter(
              child:SizedBox(
                height:250,
                child:LaravelIterableBuilder(
                  showLoading:false,

                  provider:bannersProvider,
                  autoInit:false,
                  onListReadyBuilder:(BuildContext context,final List<BannerModel> models){
                    return CarouselSlider(
                        items:models.map(
                                (banner)=>
                                Stack(
                                  key:UniqueKey(),
                                  children: [
                                    LaravelCachedImage(
                                      model:banner,
                                      radius:15,
                                    ),

                                    Positioned(
                                      bottom: 20,
                                      right:0,
                                      child: Container(
                                        constraints:BoxConstraints(
                                          maxWidth:size.width * 0.75,
                                        ),
                                        padding:const EdgeInsets.symmetric(vertical:6.0,
                                            horizontal:10
                                        ),
                                        decoration:BoxDecoration(
                                            color:RoyalColors.black.withValues(alpha: 0.5),
                                            borderRadius:const BorderRadius.horizontal(
                                                left:Radius.circular(15)
                                            )
                                        ),
                                        child:Text(
                                          banner.title??""
                                          ,style:const TextStyle(
                                            color: RoyalColors.white,
                                            fontWeight:FontWeight.bold
                                        ),),
                                      ),
                                    ),

                                    // if(banner.isHaveActionButton)
                                    //   Positioned(
                                    //     bottom:20,
                                    //     left: 0,
                                    //     child:RoyalRoundedButton(
                                    //       padding:const EdgeInsets.symmetric(
                                    //           vertical:6,
                                    //           horizontal:10
                                    //       ),
                                    //       title:banner.actionLabel,
                                    //       onPressed:(){
                                    //
                                    //       },
                                    //     ),
                                    //   )
                                  ],
                                )
                        ).toList(),
                        options: CarouselOptions(
                            enableInfiniteScroll:true,
                            autoPlay:true,
                            autoPlayAnimationDuration:const Duration(seconds: 1),
                            autoPlayInterval:const Duration(seconds: 5),
                            enlargeFactor:0.25,
                            enlargeCenterPage:true,
                            viewportFraction:0.9
                        ));
                  },
                ),
              ),
            ),

            ValueListenableBuilder(
                valueListenable: categoriesProvider.notifier,
                builder: (BuildContext context,final List<CategoryModel>? categories,_){

                  if ( categories == null ) return const SliverToBoxAdapter(child:SizedBox(height:15,width:10,child: LinearProgressIndicator(),),);

                  return SliverGrid(
                    delegate: SliverChildBuilderDelegate(
                            (context,final int index){
                          final CategoryModel category = categories[index];
                          return GestureDetector(
                            onTap:(){
                              FunctionHelpers.jumpTo(context,
                                  CategoryTreeUI(categoryModel: category)
                              );
                            },
                            child: Container(
                              width:100,
                              height:100,
                              decoration:BoxDecoration(
                                  borderRadius:BorderRadius.circular(40)
                              ),
                              padding:const EdgeInsets.all(1.0),
                              child:Column(
                                mainAxisAlignment:MainAxisAlignment.center,
                                crossAxisAlignment:CrossAxisAlignment.center,
                                children: [
                                  Container(
                                    decoration:BoxDecoration(
                                        shape:BoxShape.circle,
                                        boxShadow: [
                                          BoxShadow(
                                              color:RoyalColors.mainAppColor
                                                  .withValues(alpha:0.2),
                                              spreadRadius:2,
                                              blurRadius:14
                                          )
                                        ]
                                    ),
                                    child: LaravelCachedImage(
                                      model:category,
                                      shape:BoxShape.circle,
                                      height:80,
                                      width:80,
                                    ),
                                  ),
                                  const SizedBox(height:5,),
                                  Text(category.name??"",
                                   textAlign:TextAlign.center,
                                  )
                                ],
                              ),
                            ),
                          );
                        },
                        childCount:categories.length
                    ), gridDelegate:
                  const  SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 110,
                      childAspectRatio:0.7),

                  );

                }),

            const SliverToBoxAdapter(child:SizedBox(height:10,),),

            SliverToBoxAdapter(
             child:
             ValueListenableBuilder(valueListenable: _prNotifier,
                 builder: (context,final v,_){
                 return SizedBox(
                   height: 60,
                   child:ListView(
                     scrollDirection:Axis.horizontal,
                     children: [
                       for(final item in productsTypesList)
                         GestureDetector(
                           onTap:(){
                             if(item.id == v.id)return;
                             _prNotifier.value = item;
                           },
                           child: RoyalShadowContainer(
                             backgroundColor:item.id == v.id?
                             RoyalColors.mainAppColor : null
                             ,

                             margin:const EdgeInsets.symmetric(vertical:4,horizontal:12),
                             child:Center(
                               child: Text(item.name,
                                style:TextStyle(
                                  color:item.id == v.id ?RoyalColors.white:null
                                ),
                               ),
                             ),
                           ),
                         )
                     ],
                   ),
                 );

                 }),
           ),
            const SliverToBoxAdapter(child:SizedBox(height:10,),),


            ValueListenableBuilder(
                valueListenable: _prNotifier,
                builder: (BuildContext context,pr,_){
                  pr.provider.refresh();
                   return ValueListenableBuilder(
                       valueListenable: pr.provider.notifier,
                       builder: (context,final List<ProductModel>? products,_){
                          if(products == null ) {
                            return const SliverToBoxAdapter(
                              child:Center(
                                child: SizedBox(
                                  height:10,
                                  width:15,
                                  child:LinearProgressIndicator(),
                                ),
                              ),
                            );
                          }

                          if(products.isEmpty){
                            return SliverToBoxAdapter(
                              child:Center(
                                child:Image.asset(ImagesConstants.build,height:70,width:70,),
                              ),
                            );
                          }

                          return SliverGrid.builder(
                              gridDelegate:
                              const SliverGridDelegateWithMaxCrossAxisExtent(
                                  maxCrossAxisExtent: 220,
                                childAspectRatio:0.6
                              ),
                              itemCount:products.length,
                              itemBuilder:
                              (context,final int index){
                                final ProductModel product = products[index];
                                return SingleProductWidgetOfGrid(product: product);
                              }
                          );
                       });
                })

          ],
        ),
      ),
    );
  }
}



final class _HomeProductSelector {
   late final String id;
  final String name;
  final ProductsProvider provider;
   _HomeProductSelector(
       this.name,
      this.provider
      ):
   id = FunctionHelpers.generateUniqueString;

  static List<_HomeProductSelector> get _generate => [
    _HomeProductSelector("جميع المنتجات",NewestProductsProvider()),
    _HomeProductSelector("العروض",OffersProductsProvider()),
    _HomeProductSelector("وصل حديثاً",NewestProductsProvider()),
    _HomeProductSelector("الاقل سعراً",LowestProductsProvider()),
    _HomeProductSelector("الاقدم",OldestProductsProvider()),
    _HomeProductSelector("الاعلى سعراً",HighestProductsProvider()),
  ];
}