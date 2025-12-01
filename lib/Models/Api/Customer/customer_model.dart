

 import 'package:royalshop/Models/Api/Shop/shop.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';

class CustomerModel extends AuthUser {
  CustomerModel.fromJson(super.parsed) : super.fromJson();
  ShopModel? shop;

  @override
  void buildModelProperties() {//
    super.buildModelProperties();
    buildShopModel();
  }
  
  
  buildShopModel(){
    final dynamic shopJson =  get("shop");
    if(shopJson is! Map)return;
    shop = FunctionHelpers.tryCatch(()=>ShopModel.fromJson(shopJson));
  }
}


final class CustomerSafeModel extends GeneralLaravelModel {
   String? name,phone;

  CustomerSafeModel.fromJson(super.parsed) : super.fromJson();

  @override
  void buildModelProperties() {
    name = get("name");
    phone = get("phone");
  }

}