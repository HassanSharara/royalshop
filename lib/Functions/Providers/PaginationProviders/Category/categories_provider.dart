
import 'package:royalshop/Constants/ApiUrls/api.dart';
import 'package:royalshop/Models/Api/Category/category.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';

base class CategoriesProvider extends LaravelPaginationProvider<CategoryModel>{
  CategoriesProvider({super.defaultQuery}):super(
     url:CategoriesApiUrls.all,
     builder:CategoryModel.fromJson,
     filters: [

       LaravelFilter(name: "الاحدث اولاً", query:LaravelQueryBuilder.create.orderBy("created_at")),
       LaravelFilter(name: "الاقدم اولاً", query:LaravelQueryBuilder.create.orderBy("created_at",value:"asc")),

       LaravelFilter(name: "حسب الاسم تصاعدياً", query:LaravelQueryBuilder.create.orderBy("name",value:"asc")),
       LaravelFilter(name: "حسب الاسم تنازلياً", query:LaravelQueryBuilder.create.orderBy("name",value:"desc")),

     ]
  );


}