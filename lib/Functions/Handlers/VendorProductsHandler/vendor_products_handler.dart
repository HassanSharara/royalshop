import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:royalshop/Constants/ApiUrls/api.dart';
import 'package:royalshop/Functions/Providers/PaginationProviders/Products/products_provider.dart';
import 'package:royalshop/Models/Api/Category/category.dart';
import 'package:royalshop/Models/Api/Product/product.dart';
import 'package:royalshop/Services/Language/provider/language_provider.dart';
import 'package:sharara_laravel_sdk/http.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';
import 'package:sharara_laravel_sdk/ui.dart';

final class VendorProductsHandler {

  // constructor
  final ProductModel? productModel;
  final ProductsProvider? provider;
  VendorProductsHandler({this.productModel,this.provider});

  // properties and objects
  bool _disposed = false;
  final TextEditingController name = TextEditingController();
  final TextEditingController description = TextEditingController();
  final TextEditingController price = TextEditingController();
  final TextEditingController fakePrice = TextEditingController();
  final TextEditingController quantityInStock = TextEditingController();
  final TextEditingController miniQuantityForSell = TextEditingController()..text = "1";
  final ValueNotifier<CategoryModel?> categoryNotifier = ValueNotifier(null);

}

extension Methods on VendorProductsHandler {

  freeShippingToggle(){
    if(_disposed)return;
  }
  choseModel(final CategoryModel model){
    if(_disposed)return;
    categoryNotifier.value = model;
  }


  Map<String,dynamic> get toMap => {
    if(productModel != null)
    "product_id":productModel?.id,
    "name":name.text,
    "description":description.text,
    "price":price.text,
    "fake_price":fakePrice.text,

    if(int.tryParse(quantityInStock.text) != null)
    "quantity_in_stock":quantityInStock.text,
    "mini_quantity_for_sell":miniQuantityForSell.text,


    "category_id":categoryNotifier.value?.id,
  };


  bool _isInt(final dynamic value){
    if(value is List){
      for (final v in value){
        final res = _isInt(v);
        if(!res)return false;
      }
      return true;
    }
    final bool  res = (){if(value is TextEditingController){
      return int.tryParse(value.text) != null;
    }
    return int.tryParse(value.toString()) != null;}();
    return res;
  }
  bool _isDouble(final dynamic value){
    if(value is List){
      for (final v in value){
        final res = _isInt(v);
        if(!res)return false;
      }
      return true;
    }
    final bool  res = (){if(value is TextEditingController){
      return double.tryParse(value.text) != null;
    }
    return double.tryParse(value.toString()) != null;}();
    return res;
  }

  bool get valid  {
    final req = FunctionHelpers.checkInputs([name,description,price,miniQuantityForSell]);
    if(!req)return false;

    // checking if quantity in stock is int
    // if(!_isInt(quantityInStock) ) {
    //    FunctionHelpers.toast(
    //        Language.xMustBeRightNumber(
    //            Language.quantityInStock
    //        ),
    //      status:false
    //    );
    //   return false;
    // }

    // checking if minimum quantity for sell is int
    if(!_isInt(miniQuantityForSell) ) {
      FunctionHelpers.toast(
          Language.xMustBeRightNumber(
              Language.minimumQuantityForSell
          ),
          status:false
      );
      return false;
    }

    // checking if price is double
    if(!_isDouble(price)) {
      FunctionHelpers.toast(
       Language.xMustBeRightNumber(
         Language.price
       )
      ,status:false);
      return false;
    }


    return true;
  }

  Future<bool> updateProduct()async{
    if(!valid) return false;

    final LaravelResponse? response =
        await FunctionHelpers.tryFuture(
          LaravelHttp.instance
              .post(url:
                ProductsApiUrls.updateProductModel,
                queryParameters: toMap,
                withLoading:true
          )
        );
    if(response == null || !response.isSuccess ) return false;
    final productJson = response.data ;
    final ProductModel? product =
     FunctionHelpers.tryCatch(()=>ProductModel.fromJson(productJson));
    if(product == null ) return false;
    await provider?.updateModelsToLocalAndNotifier(product);
    return true;
  }
}


extension InitializerAndDisposer on VendorProductsHandler {

  init(){
    if(productModel!=null){
      name.text = productModel!.name??"";
      description.text = productModel!.description??"";
      price.text = productModel!.price?.toStringAsFixed(0) ?? "";
      if(productModel?.fakePrice != null) {
        fakePrice.text = productModel!.fakePrice?.toStringAsFixed(0) ?? "";
      }
      quantityInStock.text = productModel!.quantityInStock?.toString() ?? "";
      miniQuantityForSell.text = productModel!.miniQuantityForSell?.toString() ?? "";
      if(_disposed)return;
      categoryNotifier.value = productModel?.category;
    }
    else if (kDebugMode) {__toDo();}
    _setListeners();
  }


  __toDo(){
    // name.text = "ريما";
    // price.text = "5000";
    // quantityInStock.text = "1";
    miniQuantityForSell.text = "1" ;
    // description.text = "hassan and rima";
  }
  _setListeners(){
    quantityInStock.addListener((){
      if (quantityInStock.text.isEmpty)return;
      final int? v = int.tryParse(quantityInStock.text);
      if(v == null || v < 0 ){quantityInStock.text = "".toString();}
    });

    miniQuantityForSell.addListener((){
      if (miniQuantityForSell.text.isEmpty)return;

      final int? v = int.tryParse(miniQuantityForSell.text);
      if(v == null || v < 1 ){miniQuantityForSell.text = 1.toString();}
    });
  }



  dispose(){
    if(_disposed)return;
    _disposed = true;
    name.dispose();
    description.dispose();
    price.dispose();
    quantityInStock.dispose();
    miniQuantityForSell.dispose();
    categoryNotifier.dispose();
  }
}


extension PdfE on VendorProductsHandler {

  Future<void> updatePdf()async{
   final FilePickerResult? file = await FilePicker.platform.pickFiles(allowedExtensions: ["pdf"],type:FileType.custom);
   if(file == null ||file.files.isEmpty)return;
   final pickedFile = file.files.first;
   final data = FormData.fromMap(
     {
       "product_id":productModel!.id,
       "pdf_file":await MultipartFile.fromFile(pickedFile.path??"")
     }
   );
   final LaravelResponse? response =
   await LaravelHttp.instance
       .post(url: ProductsApiUrls.updatePdf,
       data:data,
       withLoading:true
   );
   if(response == null || !response.isSuccess)return;
   final ProductModel? npm = FunctionHelpers.tryCatch(()=>ProductModel.fromJson(response.data));
   if(npm == null)return;
   productModel!.jsonParsedMap = response.data;
   productModel!.rebuildModel();
  }
  Future<void> removePdf()async{
    ShararaDialogController
    .instance
        .doYouReallyWantToTakeThisAction(
      DialogAskHolder(onAgree: ()async{
        final LaravelResponse? response =
            await LaravelHttp.instance
            .post(url: ProductsApiUrls.removePdf,
              data:FormData.fromMap({"product_id":productModel!.id}),
              withLoading:true
            );
        if(response == null || !response.isSuccess)return;
        final ProductModel? npm = FunctionHelpers.tryCatch(()=>ProductModel.fromJson(response.data));
        if(npm == null)return;
        productModel!.jsonParsedMap = response.data;
        productModel!.pdfModel = null;
        productModel!.rebuildModel();
      })
    );
  }
}