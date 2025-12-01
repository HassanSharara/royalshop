

 import 'package:royalshop/Constants/Boxes/boxes.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';

final class LanguageCacheSystem extends NormalCache {
  LanguageCacheSystem():super(
    boxName:BoxesNames.language
  );

}