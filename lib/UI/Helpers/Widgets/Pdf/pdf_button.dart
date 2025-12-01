
import 'package:flutter/material.dart';
import 'package:royalshop/Constants/Assets/Images/images.dart';
import 'package:royalshop/Models/Api/Pdf/pdf_model.dart';
import 'package:royalshop/UI/Screens/Helpers/PdfViewer/pdf_viewer.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';
import 'package:sharara_laravel_sdk/ui.dart';

class PdfHolderButton extends StatelessWidget {
  const PdfHolderButton({super.key,required this.model});
  final PdfModel? model;
  @override
  Widget build(BuildContext context) {
    return  GestureDetector(
      onTap:(){FunctionHelpers.jumpTo(context, PdfViewer(model: model,));},
      child: RoyalShadowContainer(
        child:Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
             Row(
               children: [
                 Image.asset(ImagesConstants.pdf,
                   height:45,
                   width:45,
                 ),
                 const SizedBox(width:12,),
                 const Text("ملف بي دي اف")
               ],
             ),
            const Icon(Icons.arrow_forward_ios,size:14,color:RoyalColors.greyFaintColor,)
          ],
        ),
      ),
    );
  }
}