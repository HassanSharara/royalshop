
import 'package:flutter/cupertino.dart';
import 'package:royalshop/Constants/ApiUrls/api.dart';
import 'package:royalshop/Functions/Providers/PaginationProviders/ShippingArea/shipping_provider.dart';
import 'package:royalshop/Models/Api/ShippingArea/shipping_area.dart';
import 'package:sharara_laravel_sdk/http.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';

final class ShippingAreaHandler {
  final ShippingAreaModel? model;
  final ShippingAreaProvider provider;
  ShippingAreaHandler({
    required this.provider,
    this.model});

  bool disposed = false;
  final TextEditingController name = TextEditingController();
  final TextEditingController price = TextEditingController();



  bool get valid {
   final bool isDouble = FunctionHelpers.isDouble(price.text);
    if (!isDouble) { FunctionHelpers.toast("يرجى كتابة السعر بشكل صحيح",status:false);}
    return FunctionHelpers.checkInputs([name,price]) && isDouble;
  }
  Map<String,dynamic> get body => {
    "name":name.text,
    "price":price.text
  };

  Future<bool> createShippingArea()async{
    return await updateShippingArea();
  }

  Future<bool> updateShippingArea([final String? id])async{

    if (!valid) return false;
    final Map<String,dynamic> body = this.body;
    if (id !=null ) {
      body['model_id'] = id;
    }
    final LaravelResponse? response = await
        LaravelHttp.instance.post(url:
          ShippingAreaUrls.updateModel,
            queryParameters:body
        );
    if(response==null || !response.isSuccess) return false;
    final dynamic data = response.data;
    final ShippingAreaModel? model =
    FunctionHelpers.tryCatch<ShippingAreaModel>
      (()=>ShippingAreaModel.fromJson(data),);
    if (model!=null){
      provider.updateModelsToLocalAndNotifier([model]);
    }
    clear();
    return true;
  }

  Future<bool> delete()async{
    if(model==null)return false;
    final LaravelResponse? response = await
    LaravelHttp.instance.post(url:
       ShippingAreaUrls.delete,
        queryParameters:{
        "model_id":model!.id.toString()
        }
    );
    if(response==null || !response.isSuccess )return false;
    provider.remove(model);
    clear();
    return true;
  }

  void clear(){
    name.clear();
    price.clear();
  }

  void init(){
    if(model==null)return;
    name.text = model!.name??"";
    price.text = (model!.price??0).toStringAsFixed(0);
  }
  void dispose(){
    disposed = true;
    name .dispose();
    price .dispose();
  }
}