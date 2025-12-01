

import 'package:flutter/cupertino.dart';
import 'package:royalshop/Models/Api/Customer/customer_model.dart';

final class UserProfileHandler {
  final CustomerModel user;
  UserProfileHandler({required this.user});
  bool disposed = false;

  final TextEditingController name = TextEditingController();
  final TextEditingController phone = TextEditingController();

  dispose(){
    disposed = true;

  }
}