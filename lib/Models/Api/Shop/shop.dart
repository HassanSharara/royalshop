
import 'package:royalshop/Models/Api/Customer/customer_model.dart';
import 'package:royalshop/Models/Mixin/Price/price_mixin.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';

base class ShopModel extends GeneralLaravelModel with PriceMixin{
  ShopModel.fromJson(super.parsed,{this.customer}) : super.fromJson();
  String? name,description,phone;
  CustomerModel? customer;
  int? status;
  bool isVerified = false ,isAdmin = false;

  @override
  void buildModelProperties() {
    name = get('name');
    phone = get('phone');
    description = get('description');
    price = doubleParse("general_delivery_price");
    isVerified = intParse("is_verified") == 1;
    isAdmin = intParse("is_admin") == 1;
    if(jsonParsedMap?.containsKey("customer") == true){
      customer = CustomerModel.fromJson(jsonParsedMap!['customer']);
    }
  }

  @override
  void buildImagesProperties() {
    imageUrl = get("image_url");
    final dynamic images = get('images');
    if(images==null || images is! List)return;

    this.images.clear();
    for(final dynamic imageJson in images){
      final LaravelImage? img = FunctionHelpers.tryCatch<LaravelImage>(
              ()=>LaravelImage.fromJson(imageJson),
     );
      if(img==null)continue;
      this.images.add(img);
    }
  }
}