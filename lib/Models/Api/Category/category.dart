import 'package:royalshop/Models/Mixin/Price/price_mixin.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';

class CategoryModel extends GeneralLaravelModel with PriceMixin{
  String? name,description;
  CategoryModel.fromJson(super.parsed) : super.fromJson();
  final List<CategoryModel> children  = [];
  @override
  void buildModelProperties() {
    name = get("name");
    description = get("description");
    price = doubleParse("price");
    _buildCategories();
  }

  _buildCategories(){
    final dynamic childs = get("childs");
    if (childs is! List) return;
    children.clear();
    for (final dynamic j  in childs ) {
      final CategoryModel? model = FunctionHelpers
          .tryCatch(()=> CategoryModel.fromJson(j));
      if(model == null) continue;
      children.add(model);
    }
  }
}