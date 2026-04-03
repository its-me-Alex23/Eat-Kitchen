import 'package:eat_kitchen/common/widgets/confirmation_dialog_widget.dart';
import 'package:eat_kitchen/common/widgets/custom_snackbar_widget.dart';
import 'package:eat_kitchen/features/auth/controllers/auth_controller.dart';
import 'package:eat_kitchen/features/menu/domain/models/menu_model.dart';
import 'package:eat_kitchen/features/menu/widgets/profile_image_widget.dart';
import 'package:eat_kitchen/helper/route_helper.dart';
import 'package:eat_kitchen/util/dimensions.dart';
import 'package:eat_kitchen/util/images.dart';
import 'package:eat_kitchen/util/styles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MenuButtonWidget extends StatelessWidget {
  final MenuModel menu;
  final bool isProfile;
  final bool isLogout;
  const MenuButtonWidget(
      {super.key,
      required this.menu,
      required this.isProfile,
      required this.isLogout});

  @override
  Widget build(BuildContext context) {
    double size = (context.width / 4) - Dimensions.paddingSizeDefault;

    return InkWell(
      onTap: () {
        if (menu.isBlocked) {
          showCustomSnackBar('this_feature_is_blocked_by_admin'.tr);
        } else if (menu.isNotSubscribe) {
          showCustomSnackBar('you_have_no_available_subscription'.tr);
        } else {
          if (isLogout) {
            Get.back();
            if (Get.find<AuthController>().isLoggedIn()) {
              Get.dialog(
                  ConfirmationDialogWidget(
                      icon: Images.support,
                      description: 'are_you_sure_to_logout'.tr,
                      isLogOut: true,
                      onYesPressed: () {
                        Get.find<AuthController>().clearSharedData();
                        Get.offAllNamed(RouteHelper.getSignInRoute());
                      }),
                  useSafeArea: false);
            } else {
              Get.find<AuthController>().clearSharedData();
              Get.toNamed(RouteHelper.getSignInRoute());
            }
          } else {
            Get.offNamed(menu.route);
          }
        }
      },
      child: Column(children: [
        Container(
          height: size - (size * 0.2),
          padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
          margin: const EdgeInsets.symmetric(
              horizontal: Dimensions.paddingSizeSmall),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
            color: isLogout
                ? Get.find<AuthController>().isLoggedIn()
                    ? Theme.of(context).colorScheme.error
                    : Colors.green
                : Theme.of(context).primaryColor,
            boxShadow: [
              BoxShadow(
                  color: Colors.grey[Get.isDarkMode ? 800 : 200]!,
                  spreadRadius: 1,
                  blurRadius: 5)
            ],
          ),
          alignment: Alignment.center,
          child: isProfile
              ? ProfileImageWidget(size: size)
              : Image.asset(menu.icon,
                  width: size, height: size, color: Colors.white),
        ),
        const SizedBox(height: Dimensions.paddingSizeExtraSmall),
        Text(menu.title,
            style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall),
            textAlign: TextAlign.center),
      ]),
    );
  }
}
