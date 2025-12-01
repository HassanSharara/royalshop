

import 'package:royalshop/Constants/ApiUrls/api.dart';
import 'package:royalshop/Models/Api/Notification/notification.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';

final class NotificationsProvider extends
    LaravelPaginationProvider<NotificationModel> {
   NotificationsProvider():super(
     url:NotificationsUrls.all,
     builder:NotificationModel.fromJson
   );
}