import 'dart:ui';

import 'package:royalshop/Services/Language/abstraction/language_interface.dart';

final class Arabic implements LanguageInterFace {

  const Arabic();
  @override
  final Locale locale = const Locale('ar', '');

  @override
  final String languageName = "العربية";

  @override
  final String blue = "أزرق";
  @override
  final String back = "رجوع";

  @override
  final String blueAccent = "أزرق مائل إلى اللمعان";


  @override
  final String theLanguage = "اللغة";



  @override
  final String doneSuccessfully = "تمت العملية بنجاح";

  @override
  final String productAlreadyInCart = "المنتج موجود فعلاً في السلة";

  @override
  final String privacy = "سياسة الخصوصية";
  @override
  final String blueGrey = "أزرق رمادي";

  @override
  final String brown = "بني";

  @override
  final String cart = "عربة التسوق";

  @override
  final String categories = "الفئات";

  @override
  final String changeAppDirection = "تغيير اتجاه التطبيق";

  @override
  final String changeProfilePhoto = "تغيير صورة الملف الشخصي";

  @override
  final String choseTheAppropriateTheme = "اختر السمة المناسبة";

  @override
  final String confirmationPassword = "تأكيد كلمة المرور";

  @override
  final String createShop = "إنشاء متجر";

  @override
  final String darkMode = "وضع الظلام";

  @override
  final String generalDeliveryPrice = "سعر التوصيل العام";

  @override
  final String green = "أخضر";

  @override
  final String home = "الرئيسية";

  @override
  final String indigo = "نيلي";

  @override
  final String logout = "تسجيل الخروج";

  @override
  final String name = "الاسم";

  @override
  final String orange = "برتقالى";

  @override
  final String orders = "الطلبات";

  @override
  final String password = "كلمة المرور";

  @override
  final String phone = "الهاتف";

  @override
  final String pinkAndPurple = "وردي وبنفسجي";

  @override
  final String products = "المنتجات";

  @override
  final String profile = "الملف الشخصي";

  @override
  final String purple = "بنفسجي";

  @override
  final String addToCart = "اضافة الى السلة";

  @override
  final String orderNow = "طلب الآن";

  @override
  final String noData = "لا توجد بيانات";

  @override
  final String totalPrice = "السعر الكلي";
  @override
  final String email = "البريد الالكتروني";

  @override
  final String red = "أحمر";

  @override
  final String settings = "الإعدادات";

  @override
  final String shippingAreas = "مناطق الشحن";

  @override
  final String shopDescription = "وصف المتجر";

  @override
  final String shopName = "اسم المتجر";

  @override
  final String shopPanel = "لوحة المتجر";

  @override
  final String shopPhone = "هاتف المتجر";

  @override
  final String shopSettings = "إعدادات المتجر";

  @override
  final String tealAndBlueAccent = "فيروزي وأزرق لامع";

  @override
  final String yellow = "أصفر";

  @override
  final String yourShop = "متجرك";


  @override
  final String price = "السعر";


  @override
  final String description = "الوصف";

  @override
  final String update = "تحديث";
  @override
  final String create = "انشاء";
  @override
  final String delete = "حذف";

  @override
  final String no = "لا";

  @override
  final String currency = "دينار عراقي";
  @override
  final String count = "عدد";
  @override
  final String yes = "نعم";

  @override
  final String minimumQuantityForSell = "اقل كمية للبيع ";

  @override
  final String quantityInStock = "الكمية المتوفرة في المخزن";


  @override
  final String isShippingFree = "هل التوصيل مجاني";

  @override
  final String edit = "تعديل";


  @override
  final String reload = "اعادة التحميل";

  @override
  final String clickToChose = "اضغط للاختيار";

  @override
  final String productCategory = "قسم المنتج";
  @override
  final String explainWhatIfFreeShippingIsFalse = "اذا كان التوصيل غير مجاني فيجب عليك اضافة مناطق توصيل وتحديد سعر التوصيل لكل مناطق التوصيل حتى يتسنى للزبون اختيار منطقة التوصيل الذي يريدها";

  @override
  final String add = "اضافة";
  @override
  final String image = "صورة";

  @override
  final String choseCategoryPlease = "يرحى اختيار قسم من فضلك";

  @override
  final String imagesStudio = "ستوديو الصور";


  @override
  final String doYouReallyWantToDoThis = "هل انت متأكد من اجرائك ؟";

  @override
  final String doYouWantToDeleteThis = "هل فعلاً تريد الحذف ؟";

  @override
  String xMustBeRightNumber(String input) {
    return "يجب ان يكون $input رقم صحيح ";
  }
}
