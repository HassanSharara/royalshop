
 import 'package:flutter/material.dart';
import 'package:royalshop/Functions/Handlers/ShippingAreaHandler/shipping_area_handler.dart';
import 'package:royalshop/Functions/Helpers/dialog.dart';
import 'package:royalshop/Functions/Providers/PaginationProviders/ShippingArea/shipping_provider.dart';
import 'package:royalshop/Models/Api/Customer/customer_model.dart';
import 'package:royalshop/Models/Api/ShippingArea/shipping_area.dart';
import 'package:royalshop/Services/Language/provider/language_provider.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';
import 'package:sharara_laravel_sdk/ui.dart';

 class UpdateShippingModelUi extends StatefulWidget {
   const UpdateShippingModelUi({super.key,
    this.model,
     required this.provider
   });
   final ShippingAreaModel? model;
   final ShippingAreaProvider provider;
   @override
   State<UpdateShippingModelUi> createState() => _UpdateShippingModelUiState();
 }
 
 class _UpdateShippingModelUiState extends State<UpdateShippingModelUi> {
   late final ShippingAreaHandler handler ;
   late final bool isCreating;
   late final String label;

   @override
  void initState() {
     handler = ShippingAreaHandler(
       model: widget.model,
       provider:widget.provider
     );
     isCreating = widget.model == null;
     label = isCreating ?
     Language.create :
     Language.update;
    handler.init();
    super.initState();
  }


   @override
  void dispose() {
    Future.delayed(
      const Duration(seconds:4)
    ).then(
        (_)=>handler.dispose()
    );
    super.dispose();
  }



   @override
   Widget build(BuildContext context) {

     return RequiredAuthScreen(
       userBuilder: (final BuildContext context ,final CustomerModel user ) {
          return Scaffold(
               appBar:AppBar(
                 title:Text(
                     label
                 ),
               ),

             body:ListView(
               padding:const EdgeInsets.all(10),
               children: [


                 fieldTitle(Language.name),
                 RoyalTextFormField(controller: handler.name),

                 const SizedBox(height:15,),
                 fieldTitle(Language.price),
                 RoyalTextFormField(
                   controller: handler.price,
                  inputType:TextInputType.phone,
                 ),

                 const SizedBox(height:40,),

                 RoyalRoundedButton(
                   onPressed:()async{
                     if ( isCreating ) {
                       await handler.createShippingArea();
                       return ;
                     }
                    await handler.updateShippingArea(widget.model!.id.toString());
                   },
                   title:label,
                 ),

                 if(!isCreating)
                   ...[

                     const SizedBox(height:15,),
                     TextButton(onPressed: (){

                       ShararaDialogController
                       .instance
                           .doYouReallyWantToTakeThisAction(
                           LocalDialogHelper
                           .generateHolder(()async{ await handler.delete();})
                       );
                     },
                         style:const ButtonStyle(
                           foregroundColor:WidgetStatePropertyAll(
                             RoyalColors.red
                           )
                         ),
                         child:  Text(Language.delete,),
                     )
                   ],


                 const SizedBox(height:40,),
               ],
             ),
          );
       });
   }

   Widget fieldTitle(final String title) {
     return Padding(
       padding: const EdgeInsets.symmetric(horizontal:10.0),
       child: Text(title, style:const TextStyle(
           fontSize:18,
           fontWeight:FontWeight.bold
       ),),
     );
   }
 }
 