


 import 'package:royalshop/Services/Language/provider/language_provider.dart';
import 'package:sharara_laravel_sdk/ui.dart';

final class LocalDialogHelper {

   LocalDialogHelper._();
   static DialogAskHolder generateHolder(
        final Future Function() onAgree,
       {final String? message}){
     return DialogAskHolder(
         onAgree: onAgree,
         message: message ?? Language.doYouReallyWantToDoThis,
         agreeHint:Language.yes,
         refuseHint:Language.no
     );
   }
 }