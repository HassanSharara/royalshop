

import 'dart:ui';

abstract class LanguageInterFace {
   const LanguageInterFace._();
   abstract final Locale locale;

   abstract final String languageName;
   abstract final String home;
   abstract final String categories;
   abstract final String cart;
   abstract final String profile;


   // highlights
   abstract final String settings;
   abstract final String shopPanel;
   abstract final String createShop;
   abstract final String description;
   abstract final String privacy;
   abstract final String doneSuccessfully;
   abstract final String theLanguage;
   abstract final String update;
   abstract final String edit;
   abstract final String add;
   abstract final String create;
   abstract final String delete;
   abstract final String reload;
   abstract final String yes;
   abstract final String no;
   abstract final String back;
   abstract final String logout;
   abstract final String clickToChose;
   abstract final String currency;
   abstract final String count;
   abstract final String addToCart;
   abstract final String orderNow;

   // person highlights
  abstract final String name;
  abstract final String email;
  abstract final String price;
  abstract final String totalPrice;
  abstract final String noData;
  abstract final String phone;
  abstract final String password;
  abstract final String confirmationPassword;
  abstract final String changeProfilePhoto;
  abstract final String imagesStudio;
  abstract final String image;

  // messages
  abstract final String choseCategoryPlease;
  abstract final String doYouWantToDeleteThis;
  abstract final String doYouReallyWantToDoThis;
  String xMustBeRightNumber(String input);


  // quantities
  abstract final String minimumQuantityForSell;
  abstract final String quantityInStock;

  // product
  abstract final String productCategory;
  // shipping
  abstract final String isShippingFree ;


  // shop
  abstract final String yourShop;
  abstract final String shopName;
  abstract final String shopDescription;
  abstract final String shopPhone;
  abstract final String generalDeliveryPrice;

  abstract final String products;
  abstract final String productAlreadyInCart;
  abstract final String shopSettings;
  abstract final String orders;
  abstract final String shippingAreas;
  abstract final String explainWhatIfFreeShippingIsFalse;



   abstract final String choseTheAppropriateTheme;
   abstract final String changeAppDirection;
   abstract final String darkMode;
   // colors
   abstract final String indigo;
   abstract final String red;
   abstract final String blue;
   abstract final String pinkAndPurple;
   abstract final String purple;
   abstract final String green;
   abstract final String blueAccent;
   abstract final String brown;
   abstract final String orange;
   abstract final String yellow;
   abstract final String blueGrey;
   abstract final String tealAndBlueAccent;
 }