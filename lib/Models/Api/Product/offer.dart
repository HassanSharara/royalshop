
import 'package:royalshop/Models/Mixin/Price/price_mixin.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';

final class ProductOfferModel extends GeneralLaravelModel with PriceMixin {
  ProductOfferModel.fromJson(super.parsed) : super.fromJson();
  String? title,description;
  int? fromQty,toQty;
  @override
  void buildModelProperties() {
    title = get("title");
    description = get("description");
    fromQty = intParse("from_qty");
    toQty = intParse("to_qty");
    price = doubleParse("price");
  }
}