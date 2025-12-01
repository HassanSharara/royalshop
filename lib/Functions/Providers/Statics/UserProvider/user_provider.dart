import 'package:image_picker/image_picker.dart';
import 'package:royalshop/Constants/ApiUrls/api.dart';
import 'package:royalshop/Models/Api/Customer/customer_model.dart';
import 'package:sharara_laravel_sdk/http.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';

final class UserProvider {
  static AuthProvider<CustomerModel> instance = AuthProvider.instance as AuthProvider<CustomerModel>;




  static Future updateProfileImage()async{
    final XFile? xFile = await FunctionHelpers.tryFuture(
        ImagePicker().pickImage(source: ImageSource.gallery,
            maxWidth:300,
            maxHeight:300
        )
    );
    if(xFile == null) return;
    final data = FormData.fromMap({
      "royal_image":await MultipartFile.fromFile(xFile.path)
    });
    await LaravelHttp.instance
        .post<LaravelResponse>(url: CustomerApiUrls.updateProfileImage,
        data:data,
        withLoading:true
    );
  }
}

