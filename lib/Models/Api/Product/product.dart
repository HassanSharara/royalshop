
import 'package:royalshop/Config/app_config.dart';
import 'package:royalshop/Functions/Handlers/CartHolder/cart_holder.dart';
import 'package:royalshop/Models/Api/Category/category.dart';
import 'package:royalshop/Models/Api/Pdf/pdf_model.dart';
import 'package:royalshop/Models/Api/Product/offer.dart';
import 'package:royalshop/Models/Api/Shop/shop.dart';
import 'package:royalshop/Models/Mixin/Price/price_mixin.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';

base class ProductModel
    extends GeneralLaravelModel
    with PriceMixin

{

  ProductModel.fromJson(super.parsed) : super.fromJson();
  String? name,description,shopId;
  int? status,likesCount,quantityInStock,miniQuantityForSell;
  ShopModel? shop;
  double? fakePrice;
  CategoryModel? category;
  List<ProductOfferModel>? offers;
  PdfModel? pdfModel;

  @override
  void buildModelProperties() {
    name = get("name");
    description = get("description");
    price = doubleParse("price");
    fakePrice = doubleParse("fake_price");
    status = intParse("status");
    likesCount = intParse("likes_count");
    shopId = intParse("shop_id").toString();
    quantityInStock = intParse("quantity_in_stock");
    miniQuantityForSell = intParse("mini_quantity_for_sell");
    _buildPdf();
    if(jsonParsedMap?.containsKey("shop")==true){
      shop = FunctionHelpers.tryCatch(()=>ShopModel.fromJson(jsonParsedMap!['shop']));
    }
    if(jsonParsedMap?.containsKey("category")==true){
      category = FunctionHelpers.tryCatch(()=>CategoryModel.fromJson(jsonParsedMap!['category']));
    }
  }


  _buildPdf(){
    pdfModel = null;
    final dynamic pdfJson = get('pdf');
    if(pdfJson == null)return;
    pdfModel = FunctionHelpers.tryCatch(()=>PdfModel.fromJson(pdfJson),
    );
  }



  buildOffers(){
    this.offers = [];
    final dynamic offers = get("offers");
    if(offers is! List)return;
    final List<ProductOfferModel> models = [];
    for(final dynamic offerJson in offers){
      final ProductOfferModel? offer = FunctionHelpers.tryCatch(()=>ProductOfferModel.fromJson(offerJson));
      if(offer==null)continue;
      models.add(offer);
    }
    this.offers = models;
  }





  String get heroTag {
    return "products_$id";
  }

  bool get fakePriceIsValid => fakePrice != null && price !=null  && fakePrice! > price! ;
  String get getFakePrice => ApplicationConfigs.priceToString(fakePrice);

  bool get isExistOnCart => CartHolder.instance.isProductExist(this);
}