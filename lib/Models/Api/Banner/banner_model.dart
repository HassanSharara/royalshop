
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';

base class BannerModel extends GeneralLaravelModel{
  static List<BannerActionTypes> requiredMetaActionsTypes = [
    BannerActionTypes.shopLaunch,
  ];
  BannerModel.fromJson(super.parsed) : super.fromJson();
  String? title,body,metadata;
  BannerActionTypes? actionType;
  @override
  void buildModelProperties() {
    title = get('title');
    body = get('body');
    metadata = get('metadata');
    final String? actionType = get('action_type');
    for(final type in BannerActionTypes.values){
      if(type.name == actionType){
        this.actionType = type;
        break;
      }
    }
  }
  bool get isHaveActionButton =>actionType!=null&&
      (!requiredMetaActionsTypes.contains(actionType) || metadata!=null);


  String get actionLabel {
    switch(actionType){
      case BannerActionTypes.shopLaunch:
        return "زيارة المتجر";

      default:
        return "تجربة الآن";
    }
  }
}

 enum BannerActionTypes {
  shopLaunch
 }
