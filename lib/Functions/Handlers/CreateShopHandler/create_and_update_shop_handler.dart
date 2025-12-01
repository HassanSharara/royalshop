

 import 'package:flutter/cupertino.dart';
import 'package:royalshop/Constants/ApiUrls/api.dart';
import 'package:royalshop/Models/Api/Shop/shop.dart';
import 'package:royalshop/Models/Helpers/ImageUploadModel/image_upload_model.dart';
import 'package:sharara_laravel_sdk/http.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';
import 'package:sharara_laravel_sdk/ui.dart';

final class CreateAndUpdateShopHandler {
   ShopModel? shopModel;
   CreateAndUpdateShopHandler({this.shopModel}){
     init();
   }
   final TextEditingController name = TextEditingController();
   final TextEditingController description = TextEditingController();
   final TextEditingController deliveryPrice = TextEditingController();
   final PhoneAuthModel phoneAuthModel = PhoneAuthModel("رقم هاتف المتجر",controller:PhoneTextEditController());
   PhoneTextEditController get phone => phoneAuthModel.controller as PhoneTextEditController;
   final List<String> _validatedNumbers = [];
   final ValueNotifier<ImageUploadModel?> uploadModelNotifier = ValueNotifier(null);
   ImageUploadModel? get uploadModel => uploadModelNotifier.value;
   set uploadModel(final ImageUploadModel? model){
     if(disposed)return;
     uploadModelNotifier.value = model;
   }

   bool disposed = false;


   init(){
     if(shopModel==null)return;
     name.text = shopModel!.name??"";
     description.text = shopModel!.description??"";
     deliveryPrice.text = (shopModel!.price??0).toStringAsFixed(0);
     final String phoneNumber = (shopModel!.phone??"");
     if(phoneNumber.isNotEmpty){
       _validatedNumbers.add(phoneNumber);
       phone.text = phoneNumber.replaceFirst("+964", "");
     }

     uploadModel = ImageUploadModel(imageUrl:shopModel!.modelImageUrl);
   }




   Map<String,dynamic> get body => {
     if(shopModel?.id!=null)
     "shop_id":shopModel!.id,
     "name":name.text,
     "description":description.text,
     "general_delivery_price":deliveryPrice.text,
     "phone":phone.nText,
   };
   updateCustomerShop(BuildContext context)async{
     await _updateApiResponse();

   }

   Future<LaravelResponse?> _updateApiResponse()async {
     if(!valid)return null;
     final LaravelResponse? response = await LaravelHttp.instance.post(url:
       ShopApiUrls.updateShopInfo,
       data:await uploadModel?.toMultiPartFormData,
       queryParameters:body,
       withLoading:true
   );
     return response;
   }

   bool get isPhoneNumberValid => _validatedNumbers.contains(phone.nText);
   verifyCurrentPhoneNumber(){
     final String p = phone.nText;
     _validatedNumbers.add(phoneAuthModel.verifiedNumber = p);
   }
   bool get valid {
     if(!isPhoneNumberValid){
       FunctionHelpers.toast("يجب توثيق رقم الهاتف");
       return false;
     }
     if(uploadModel==null || !uploadModel!.isValid){
       FunctionHelpers.toast("يرجى اختيار صورة للمتجر");
       return false;
     }
     return FunctionHelpers.checkInputs([name,deliveryPrice,phone]);
   }
   dispose(){
     disposed = true;
   }
 }