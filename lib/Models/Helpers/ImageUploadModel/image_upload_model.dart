
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:sharara_laravel_sdk/http.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';
final class ImageUploadModel   {
  String? imageUrl;
  File? file;
  ImageUploadModel({this.file,this.imageUrl});
  static Future<ImageUploadModel?> pickImage()async{
    final ImagePicker imagePicker = ImagePicker();
    final XFile? file = await FunctionHelpers.tryFuture(imagePicker.pickImage(source: ImageSource.gallery));
    if(file==null)return null;
    return ImageUploadModel(file:File(file.path));
  }

  Future<FormData?> get toMultiPartFormData async {
    if(file==null)return null;
  final String extension = file!.path.split("/").last.split(".").last;
  final String name = "${FunctionHelpers.generateUniqueString}"
      ".$extension";
  final FormData data = FormData.fromMap({
    "royal_image":await MultipartFile.fromFile(file!.path,filename:name)
  });
  return data;
  }

  bool get isValid => imageUrl != null || file!=null;
}