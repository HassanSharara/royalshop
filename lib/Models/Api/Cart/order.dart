

import 'package:royalshop/Config/app_config.dart';
import 'package:royalshop/Functions/Providers/Statics/UserProvider/user_provider.dart';
import 'package:royalshop/Models/Api/Customer/customer_model.dart';
import 'package:royalshop/Models/Api/Product/product.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';

final class OrderModel extends GeneralLaravelModel{

  CustomerSafeModel? customer;
  final Map<String,List<SingleProductOrder>> details = {};
  String? address,shipName;
  double? shipPrice;
  int? status;
  OrderModel.fromJson(super.parsed) : super.fromJson();

  @override
  void buildModelProperties() {
    _buildCustomer();
    _buildDetails();
    address = get("address");
    shipName = get("ship_name");
    shipPrice = doubleParse("ship_price");
  }

  _buildCustomer(){
    customer = buildPropertObject(CustomerSafeModel.fromJson,"customer");
  }
  _checkShopId(final String key){
   if(details.containsKey(key))return;
   details[key] = [];
  }
  _buildDetails(){
    final dynamic dt = get("details");
    if(dt is! List) return;
    for (final item in dt){
      final ProductModel? p = FunctionHelpers.tryCatch(()=>
          ProductModel.fromJson(item['product']),
      );
      if(p == null || !p.isValidApiModel || p.shopId== null)continue;
      _checkShopId(p.shopId!);
      final int? count = int.tryParse(item['count'].toString());
      final double? price = double.tryParse(item['price'].toString());
      print("reached $price $count");
      if(price == null || count == null ) continue;
      details[p.shopId]?.add( SingleProductOrder(count: count, product: p, price: price));
    }
  }

  String  _generateStatusString(final int? status)  {
    switch (status) {
      case 1:
         return "تم انجاز الطلبية";
      case 0:
         return "تم الغاء الطلبية";
      case 4:
         return "الطلبية عند شركة التوصيل";

      case 3:
          return "جاري تجهيز الطلبية";
      case 2  :
        break;

      default:
        break;
    }
    return "الطلبية معلقة";
  }

  double get totalProductsPrice =>  details.values
      .fold(0.0,
          (v,list)=>
          list.fold(0.0,(p,e)=>p + (e.price ))
  );

  double get totalProductAndShipPrice => totalProductsPrice + (shipPrice ?? 0);

  String get statusString => _generateStatusString(status);
  String get getShipPrice => ApplicationConfigs.priceToString(shipPrice ?? 0);
  List<(int,String)> get allSp => [
    for(int i = 0; i<5; i++)
      (i,_generateStatusString(i))
  ];
}
 
 
 final class SingleProductOrder {
  final int count;
  final double price;
  final ProductModel product;
   const SingleProductOrder({
    required this.count,
     required this.product,
     required this.price,
 });


   String get priceWithCurrency => ApplicationConfigs.priceToString(price);


   String get totalPriceWithCurrency => ApplicationConfigs.priceToString(price * count );


   bool get isMyProduct => product.shopId != null && int.tryParse(product.shopId??"") ==
   int.tryParse(UserProvider.instance.user?.shop?.id.toString() ??"2");
}