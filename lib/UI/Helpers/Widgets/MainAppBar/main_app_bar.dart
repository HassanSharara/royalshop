import 'package:flutter/material.dart';
import 'package:royalshop/Functions/Providers/Statics/UserProvider/user_provider.dart';
import 'package:royalshop/Services/Language/provider/language_provider.dart';
import 'package:royalshop/UI/Screens/CartPage/cart_page.dart';
import 'package:royalshop/UI/Screens/Notifications/notifications.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';
import 'package:sharara_laravel_sdk/ui.dart';

class MainAppBar extends AppBar {
  final BuildContext context;
  final bool hideSetting;

  MainAppBar(this.context, {super.key, super.title, this.hideSetting = false})
      : super(centerTitle: true, actions: [
          GestureDetector(
              onTap: () => FunctionHelpers.jumpTo(context, const CartPage()),
              child: const Icon(Icons.shopping_cart)),
          if (!hideSetting) ...[
            const SizedBox(
              width: 18,
            ),
            if (UserProvider.instance.user != null)
              GestureDetector(
                  onTap: () => FunctionHelpers.jumpTo(
                      context,
                      const NotificationScreen()),
                  child: const Icon(Icons.notifications,
                  ))
            else
              GestureDetector(
                  onTap: () => FunctionHelpers.jumpTo(
                      context,
                      ShararaThemePicker(
                        title: Language.choseTheAppropriateTheme,
                        directionHint: Language.changeAppDirection,
                        darkModeName: Language.darkMode,
                      )),
                  child: const Icon(Icons.settings)),
          ],
          const SizedBox(
            width: 7,
          ),
        ]);
}
