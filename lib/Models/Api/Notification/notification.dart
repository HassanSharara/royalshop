

 import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';

final class NotificationModel extends GeneralLaravelModel {
  NotificationModel.fromJson(super.parsed) : super.fromJson();
  String? title,body;

  @override
  void buildModelProperties() {
    title = get("title");
    body = get("body");
  }

}