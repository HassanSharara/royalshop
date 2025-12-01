

 import 'package:royalshop/Models/Mixin/Price/price_mixin.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';

final class ShippingAreaModel extends GeneralLaravelModel
  with PriceMixin{
  ShippingAreaModel.fromJson(super.parsed) : super.fromJson();
  String? name;
  int? shopId;

  @override
  void buildModelProperties() {
    name = get("name");
    shopId = intParse("shop_id");
    price = doubleParse("price");
  }

}