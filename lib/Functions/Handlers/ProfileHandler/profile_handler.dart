
 import 'package:flutter/cupertino.dart';
import 'package:royalshop/Constants/ApiUrls/api.dart';
import 'package:royalshop/Functions/Providers/Statics/UserProvider/user_provider.dart';
import 'package:sharara_laravel_sdk/http.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';
import 'package:sharara_laravel_sdk/ui.dart';

final class ProfileHandler {
   final TextEditingController name = TextEditingController();
   final TextEditingController email = TextEditingController();
   final TextEditingController password = TextEditingController();
   final TextEditingController confirmationPassword = TextEditingController();
   final PhoneAuthModel phoneAuthModel = PhoneAuthModel("phone",
     controller:PhoneTextEditController()
   );
   bool _disposed = false;
   bool get valid {
     if(password.text.isNotEmpty){
       if(password.text.length < 8 ){
         FunctionHelpers
         .toast("يجب ان تكون كلمة السر من 8 حروف فما فوق",status:false);
         return false;
       }
       if(password.text != confirmationPassword.text){
         FunctionHelpers.toast(
           "تاكيد كلمة السر غير متطابقة مع كلمة السر",status:false
         );
         return false;
       }
     }
     return FunctionHelpers.checkInputs([name]);
   }

   Map<String,dynamic> get body => {
     "name":name.text,
     "email":email.text,
     if(password.text.isNotEmpty)
     "password":password.text,
     ...phoneAuthModel.toMap
   };

   init(){
     final user = UserProvider.instance.user;
     if(user == null)return;
     name.text = user.name ?? "";
     email.text = user.email ?? "";
     phoneAuthModel.controller.text = (user.phone ?? "").replaceFirst("+964", "");
     phoneAuthModel.verifiedNumber = user.phone.toString();
   }

   Future<bool> update()async{
     if(!valid)return false;
     if(!phoneAuthModel.verified) {
       return FunctionHelpers.toast("يجب توثيق رقم الهاتف");
     }

     final response  = await LaravelHttp.instance
     .post<LaravelResponse>(
         url: CustomerApiUrls.updateProfile,
         data:FormData.fromMap(body),
         withLoading:true
     );
     return response != null && response.isSuccess;
   }


   dispose(){
     if(_disposed)return;
     _disposed = true;
     name.dispose();
     password.dispose();
     confirmationPassword.dispose();
     email.dispose();
     phoneAuthModel.dispose();
   }
 }