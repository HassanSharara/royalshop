

 import 'package:royalshop/Constants/ApiUrls/api.dart';
import 'package:royalshop/Models/Api/Cart/order.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';

final class OrdersProvider extends LaravelPaginationProvider<OrderModel>{
  OrdersProvider({required super.url}):
   super(
        builder:OrderModel.fromJson,
        filters:[
          LaravelFilter(name: "الطلبات المكتملة", query:
            LaravelQueryBuilder
              .create
              .where("status",value:"1")
          ),


          LaravelFilter(name: "الطلبات الملغية", query:
          LaravelQueryBuilder
              .create
              .where("status",value:"0")
          ),


          LaravelFilter(name: "الطلبات المعلقة", query:
          LaravelQueryBuilder
              .create
              .where("status",value:"2")
          ),



          LaravelFilter(name: "الطلبات تحت التجهيز", query:
          LaravelQueryBuilder
              .create
              .where("status",value:"3")
          ),


          LaravelFilter(name: "الطلبات عند شركة التوصيل", query:
          LaravelQueryBuilder
              .create
              .where("status",value:"4")
          ),

          LaravelFilter(name: "الاحدث اولاًً", query:
          LaravelQueryBuilder
              .create
              .orderBy("created_at",value:"desc")
          ),
          LaravelFilter(name: "الاقدم اولاً", query:
          LaravelQueryBuilder
              .create
              .orderBy("created_at",value:"asc")
          ),



        ]
      )
  ;
}


final class VendorOrdersProvider extends OrdersProvider {
  VendorOrdersProvider():super(
    url:OrderUrls.vendorOrders
  );

}

final class AllOrdersProvider extends OrdersProvider {
  AllOrdersProvider():super(
    url:OrderUrls.customerOrders
  );

}