

  import 'package:royalshop/Constants/ApiUrls/api.dart';
import 'package:royalshop/Models/Api/Product/product.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';

class ProductsProvider extends LaravelPaginationProvider<ProductModel>{
  ProductsProvider(
       { final String? url,
        super.defaultQuery
       }
      ):super(
     url:  url ?? ProductsApiUrls.all,
     builder:ProductModel.fromJson,
     filters:[

       LaravelFilter(name: "الاحدث اولاً", query: LaravelQueryBuilder.create.orderBy("created_at"),),
       LaravelFilter(name: "الاقدم اولاً", query: LaravelQueryBuilder.create.orderBy("created_at",value:"asc"),),

       LaravelFilter(name: "الاغلى اولاً", query: LaravelQueryBuilder.create.orderBy("price"),),
       LaravelFilter(name: "الارخص اولاً", query: LaravelQueryBuilder.create.orderBy("price",value:"asc"),),

        LaravelFilter(name: "الاكثر لايكات اولاً", query: LaravelQueryBuilder.create.orderBy("likes_count"),),
        LaravelFilter(name: "الاقل لايكات اولاً", query: LaravelQueryBuilder.create.orderBy("likes_count",value:'asc'),),

        LaravelFilter(name: "الاكثر طلباً اولاً", query: LaravelQueryBuilder.create.orderBy("orders_count"),),
        LaravelFilter(name: "الاقل طلباً اولاً", query: LaravelQueryBuilder.create.orderBy("orders_count",value:'asc'),),


        LaravelFilter(name: "الاكثر توفراً في المخزن", query: LaravelQueryBuilder.create.orderBy("quantity_in_stock"),),
        LaravelFilter(name: "الاقل توفراً في المخزن", query: LaravelQueryBuilder.create.orderBy("quantity_in_stock",value:'asc'),),


       LaravelFilter(name: "حسب الاسم تصاعدياً", query: LaravelQueryBuilder.create.orderBy("name",value: "asc"),),
       LaravelFilter(name: "حسب الاسم تنازلياً", query: LaravelQueryBuilder.create.orderBy("name"),),

       LaravelFilter(name: "المتاجر الموثقة", query: LaravelQueryBuilder.create.whereHas(value:"shop",
        insideConditions:[
          LaravelQueryBuilder.create.where('is_verified',value:'1')
        ]
       ).orWhere("is_admin",value:"1")
        .orWhereNull("shop_id")
       ),


       LaravelFilter(name: "المتاجر الغير موثقة", query: LaravelQueryBuilder.create.whereHas(value:"shop",
        insideConditions:[
          LaravelQueryBuilder.create.where('is_verified',value:'0')
        ]
       )),


     ]
  );
}


final class ProductsByCategoryProvider extends ProductsProvider {
  ProductsByCategoryProvider({required final String id,super.defaultQuery}):
    super(
        url:"${ProductsApiUrls.byCat}/$id"
      )
  ;
}


final class NewestProductsProvider extends ProductsProvider {

  @override
  LaravelQueryBuilder? get defaultQuery =>
  LaravelQueryBuilder.create.orderBy("created_at",value:"desc");
}
final class OffersProductsProvider extends ProductsProvider {

  @override
  LaravelQueryBuilder? get defaultQuery =>
  LaravelQueryBuilder.create
  .whereNotNull("fake_price")
      .where("fake_price",middleAction:">",value:"price")
  ;
}
final class RandomProductsProvider extends ProductsProvider {
  RandomProductsProvider():super(
    url:ProductsApiUrls.random
  );
}

final class LowestProductsProvider extends ProductsProvider {

  @override
  LaravelQueryBuilder? get defaultQuery =>
  LaravelQueryBuilder.create.orderBy("price",value:"asc");
}
final class HighestProductsProvider extends ProductsProvider {

  @override
  LaravelQueryBuilder? get defaultQuery =>
  LaravelQueryBuilder.create.orderBy("price",value:"desc");
}

final class OldestProductsProvider extends ProductsProvider {

  @override
  LaravelQueryBuilder? get defaultQuery =>
  LaravelQueryBuilder.create.orderBy("created_at",value:"asc");
}

class VendorProductsProvider extends ProductsProvider {
   VendorProductsProvider():super(url: ProductsApiUrls.vendorProducts);
}