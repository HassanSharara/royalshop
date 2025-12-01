

import 'package:intl/intl.dart' as intl;
import 'package:royalshop/Services/Language/provider/language_provider.dart';

final class Constants {


  static String getPriceFormat(final double price,{final String priceFormat = "#,##0"}){
    final intl.NumberFormat format =  intl.NumberFormat(priceFormat,"en_US");
    format.currencyName= Language.currency;
    return "${format.format(price)} ${Language.currency} ";
  }
}