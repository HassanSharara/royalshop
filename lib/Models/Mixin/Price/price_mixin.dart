


import 'package:royalshop/Constants/Const/constants.dart';

mixin  PriceMixin {
    double? price;

    String? get getPriceWithCurrency {
      if(price==null)return null;
      return Constants.getPriceFormat(price??0);
    }
    String? get getPriceWithFullCurrencyName {
      if(price==null)return null;
      return Constants.getPriceFormat(price??0);
    }
  }