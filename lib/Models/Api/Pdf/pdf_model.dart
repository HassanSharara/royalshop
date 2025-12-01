
 import 'package:royalshop/Constants/ApiUrls/api.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';

final class PdfModel extends GeneralLaravelModel {
   String? path,fatherModel,fatherType;
  PdfModel.fromJson(super.parsed) : super.fromJson();

  @override
  void buildModelProperties() {
    path = get("path");
    fatherModel = get("father_model");
    fatherType = get("type");
  }


  String? get url {
    if(path == null)return null;
    return "${ApiUrls.uploadedPdfEndpoint}/$path";
  }
}