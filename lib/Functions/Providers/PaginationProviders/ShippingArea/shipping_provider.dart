

 import 'package:royalshop/Constants/ApiUrls/api.dart';
import 'package:royalshop/Models/Api/ShippingArea/shipping_area.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';

base class ShippingAreaProvider extends LaravelPaginationProvider<ShippingAreaModel> {
  ShippingAreaProvider({final String? url}):super(
     url:url ?? ShippingAreaUrls.allForShop,
     builder:ShippingAreaModel.fromJson,
     searchByFilters:[
       LaravelSearchFilter(
           column: "name",
           filter: LaravelFilter(name:"الاسم",
           query:LaravelQueryBuilder.create.search("name", "")
       ))
     ],
     filters: [

       LaravelFilter(name: "الاعلى سعراً", query: LaravelQueryBuilder.create.orderBy("price",value:"Asc")),
       LaravelFilter(name: "الاقل سعراً", query: LaravelQueryBuilder.create.orderBy("price"))
     ]
  );
}

final class PublicShippingAreaProvider extends ShippingAreaProvider {
  PublicShippingAreaProvider():super(url:ShippingAreaUrls.public);
}