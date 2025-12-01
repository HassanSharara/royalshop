import 'package:flutter/material.dart';
import 'package:royalshop/Models/Helpers/ImageUploadModel/image_upload_model.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';
import 'package:sharara_laravel_sdk/ui.dart';

class ImageUploaderHolderUi extends StatelessWidget {
  const ImageUploaderHolderUi({super.key,
    required this.uploadModelNotifier,
    this.height,
    this.width,
    this.iconAddSize,
    this.hint,
  });
  final double? height,width,iconAddSize;
  final ValueNotifier<ImageUploadModel?> uploadModelNotifier;
  final String? hint;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:()async{
        final model = await ImageUploadModel.pickImage();
        if(model==null)return;
        uploadModelNotifier.value = model;
      },
      child: Container(
        color:RoyalColors.mainAppColor.withValues(alpha: 0.07),
        child: ValueListenableBuilder(
          valueListenable:uploadModelNotifier,
          builder:(BuildContext context,final ImageUploadModel? model,_){
            if(model==null) {
              return SizedBox(
              width:width,
              height: height ,
              child:
                  Column(
                    mainAxisAlignment:MainAxisAlignment.center,
                    crossAxisAlignment:CrossAxisAlignment.center,
                    children: [
                      if(hint!=null)
                      ...[
                        Text(hint!),
                        const SizedBox(height:5,),
                      ],
                      Icon(
                        Icons.add ,
                        size:iconAddSize,
                      ),
                    ],
                  )
              ,
            );
            }
            if(model.file!=null) {
              return Container(
              width:width,
              height:height,
              decoration:BoxDecoration(
                image:DecorationImage(
                  image:FileImage(
                    model.file!
                  ),
                  fit:BoxFit.cover
                )
              ),
            );
            }
        
            return LaravelCachedImage(
              height:height,
              width:width,
              url:model.imageUrl,
              radius: 0,
              fit:BoxFit.cover,
            );
          },
        
        ),
      ),
    );
  }
}
