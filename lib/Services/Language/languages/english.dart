

 import 'dart:ui';

import 'package:royalshop/Services/Language/abstraction/language_interface.dart';

final class English implements LanguageInterFace {
  const English();
  @override
  final Locale locale = const Locale('en', '');


  @override
  final String languageName = "English";

  @override
  final String blue = "Blue";

  @override
  final String blueAccent = "Blue Accent";

  @override
  final String blueGrey = "Blue Grey";

  @override
  final String brown = "Brown";


  @override
  final String theLanguage = "language";


  @override
  final String doneSuccessfully = "done successfully";

  @override
  final String privacy = "privacy and policy";

  @override
  final String cart = "Cart";

  @override
  final String categories = "Categories";

  @override
  final String changeAppDirection = "Change App Direction";

  @override
  final String changeProfilePhoto = "Change Profile Photo";

  @override
  final String choseTheAppropriateTheme = "Choose the Appropriate Theme";

  @override
  final String confirmationPassword = "Confirmation Password";

  @override
  final String createShop = "Create Shop";

  @override
  final String darkMode = "Dark Mode";

  @override
  final String generalDeliveryPrice = "General Delivery Price";

  @override
  final String green = "Green";

  @override
  final String home = "Home";

  @override
  final String indigo = "Indigo";



  @override
  final String logout = "Logout";

  @override
  final String name = "Name";

  @override
  final String orange = "Orange";

  @override
  final String orders = "Orders";

  @override
  final String password = "Password";

  @override
  final String phone = "Phone";

  @override
  final String pinkAndPurple = "Pink and Purple";

  @override
  final String products = "Products";

  @override
  final String profile = "Profile";

  @override
  final String purple = "Purple";

  @override
  final String red = "Red";

  @override
  final String settings = "Settings";

  @override
  final String shippingAreas = "Shipping Areas";

  @override
  final String shopDescription = "Shop Description";

  @override
  final String shopName = "Shop Name";

  @override
  final String shopPanel = "Shop Panel";

  @override
  final String shopPhone = "Shop Phone";

  @override
  final String shopSettings = "Shop Settings";

  @override
  final String tealAndBlueAccent = "Teal and Blue Accent";

  @override
  final String yellow = "Yellow";

  @override
  final String yourShop = "Your Shop";


  @override
  final String update = "update";
  @override
  final String create = "create";
  @override
  final String delete = "delete";



  @override
  final String price = "price";

  @override
  final String description = "description";

  @override
  final String minimumQuantityForSell = "minimum quantity for sell";
  @override
  final String quantityInStock = "quantity in stock";
  @override
  final String productCategory = "product category";

  @override
  final String isShippingFree = "is shipping free";

  @override
  final String explainWhatIfFreeShippingIsFalse = "If delivery is not free, you must add delivery zones and set a delivery price for each zone so that the customer can choose the delivery area they want.";

  @override
  final String clickToChose = "click to chose";
  @override
  final String back = "back";

  @override
  final String no = "no";
  @override
  final String email = "email";
  @override
  final String productAlreadyInCart = "product already in cart";

  @override
  final String count = "count";

  @override
  final String noData = "no data";
  @override
  final String totalPrice = "total price";


  @override
  final String addToCart = "add to cart";

  @override
  final String orderNow = "order now";

  @override
  final String currency = "IQD";
  @override
  final String yes = "yes";

  @override
  final String choseCategoryPlease = "chose category please";

  @override
  final String imagesStudio = "Images Studio";
  @override
  final String add = "add";
  @override
  final String image = "image";


  @override
  final String reload = "reload";
  @override
  final String edit = "edit";

  @override
  final String doYouReallyWantToDoThis = "do you really want to do this ?";

  @override
  final String doYouWantToDeleteThis = "do you want to delete this ?";

  @override
  String xMustBeRightNumber(String input) {
    return "$input must be right number";
  }
}