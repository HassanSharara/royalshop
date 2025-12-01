
import 'package:royalshop/Config/app_config.dart';

final class ApiUrls {
   ApiUrls._();
   static const String uploadedImagesEndpoint = "${ApplicationConfigs.mainAppUrl}/uploads/files/images";
   static const String uploadedPdfEndpoint = "${ApplicationConfigs.mainAppUrl}/uploads/files/pdf";
   static const String mainApi = "${ApplicationConfigs.mainAppUrl}/RoyalApi";
   static const String firsterApi = "${ApplicationConfigs.mainAppUrl}/RoyalFirster";
}


final class CategoriesApiUrls {
  CategoriesApiUrls._();
  static const String _prefix = "${ApiUrls.firsterApi}/categories";
  static const String all = "$_prefix/all";
  static const String forShowing = "$_prefix/forShowing";
}


final class BannersApiUrls {
  BannersApiUrls._();
  static const String _prefix = "${ApiUrls.firsterApi}/banners";
  static const String allBanners = "$_prefix/allBanners";
}

final class ProductsApiUrls {
  ProductsApiUrls._();
  static const String _prefix = "${ApiUrls.firsterApi}/products";
  static const String _apiPrefix = "${ApiUrls.mainApi}/products";
  static const String all = "$_prefix/all";
  static const String random = "$_prefix/random";
  static const String byCat = "$_prefix/byCat";
  static const String updateProductModel = "$_apiPrefix/updateProductModel";
  static const String removePdf = "$_apiPrefix/removePdf";
  static const String updatePdf = "$_apiPrefix/updatePdf";
  static const String addImageToProduct = "$_apiPrefix/addImageToProduct";
  static const String removeImage = "$_apiPrefix/removeImage";
  static const String removeProduct = "$_apiPrefix/removeProduct";
  static const String vendorProducts = "$_apiPrefix/vendorProducts";
}
final class ShopApiUrls {
  ShopApiUrls._();
  static const String _prefix = "${ApiUrls.mainApi}/shops";
  static const String updateShopInfo = "$_prefix/updateShopInfo";
}
final class CustomerApiUrls {
  CustomerApiUrls._();
  static const String _prefix = "${ApiUrls.mainApi}/customers";
  static const String refresh = "$_prefix/refresh";
  static const String updateProfile = "$_prefix/updateProfile";
  static const String updateProfileImage = "$_prefix/updateProfileImage";
}


final class ShippingAreaUrls {
    ShippingAreaUrls._();
    static const String _prefix = "${ApiUrls.mainApi}/shippingArea";
    static const String allForShop = "$_prefix/all";
    static const String public = "$_prefix/public";
    static const String updateModel = "$_prefix/updateModel";
    static const String delete = "$_prefix/delete";
}
final class OrderUrls {
  OrderUrls._();
    static const String _prefix = "${ApiUrls.mainApi}/orders";
    static const String placeOrder = "$_prefix/placeOrder";
    static const String vendorOrders = "$_prefix/vendorOrders";
    static const String customerOrders = "$_prefix/customerOrders";
    static const String updateOrder = "$_prefix/updateOrder";
}

final class NotificationsUrls {
  NotificationsUrls._();
    static const String _prefix = "${ApiUrls.mainApi}/notifications";
    static const String all = "$_prefix/all";

}