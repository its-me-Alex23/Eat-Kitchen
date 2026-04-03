
import 'package:flutter/material.dart';

class ProfileBgWidget extends StatelessWidget {
  final Widget circularImage;
  final Widget mainWidget;
  final bool backButton;
  const ProfileBgWidget(
      {super.key,
      required this.mainWidget,
      required this.circularImage,
      required this.backButton});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      // Text(
      //   'profile'.tr,
      //   textAlign: TextAlign.center,
      //   style: robotoRegular.copyWith(
      //       fontSize: Dimensions.fontSizeLarge,
      //       color: Theme.of(context).cardColor),
      // ),
      // backButton
      //     ? Positioned(
      //         top: MediaQuery.of(context).padding.top,
      //         left: 10,
      //         child: IconButton(
      //           icon: Icon(Icons.arrow_back_ios,
      //               color: Theme.of(context).cardColor, size: 20),
      //           onPressed: () => Get.back(),
      //         ),
      //       )
      //     : const SizedBox(),

      // Positioned(
      //   top: 150,
      //   left: 0,
      //   right: 0,
      //   child: circularImage,
      // ),

      Container(
        child: circularImage,
      ),
      
      Expanded(child: mainWidget),
    ]);
  }
}
