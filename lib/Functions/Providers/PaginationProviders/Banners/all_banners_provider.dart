

 import 'package:royalshop/Constants/ApiUrls/api.dart';
import 'package:royalshop/Models/Api/Banner/banner_model.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';

base class AllBannersProvider extends LaravelPaginationProvider<BannerModel>{
    AllBannersProvider():super(
      url:BannersApiUrls.allBanners,
      builder:BannerModel.fromJson,
      defaultQuery:LaravelQueryBuilder.create.orderBy("t")
    );
}