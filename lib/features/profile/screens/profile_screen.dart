
// ignore_for_file: avoid_unnecessary_containers

import 'package:eat_kitchen/common/widgets/confirmation_dialog_widget.dart';
import 'package:eat_kitchen/common/widgets/custom_image_widget.dart';
import 'package:eat_kitchen/features/notification/controllers/notification_controller.dart';
import 'package:eat_kitchen/features/splash/controllers/splash_controller.dart';
import 'package:eat_kitchen/features/profile/controllers/profile_controller.dart';
import 'package:eat_kitchen/features/profile/widgets/profile_bg_widget.dart';
import 'package:eat_kitchen/helper/route_helper.dart';
import 'package:eat_kitchen/util/dimensions.dart';
import 'package:eat_kitchen/util/images.dart';
import 'package:eat_kitchen/util/styles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../auth/controllers/auth_controller.dart';
import '../../payment/screens/wallet_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    Get.find<ProfileController>().getProfile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(50.0),
        child: AppBar(
          backgroundColor: Colors.white,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(30.0),
              bottomRight: Radius.circular(30.0),
            ),
          ),
          leading: Container(),
          elevation: 0,
          flexibleSpace: Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                bottomRight: Radius.circular(30.0),
                bottomLeft: Radius.circular(30.0),
              ),
              boxShadow: [
                BoxShadow(
                  color: Color(0xfff0f0f0),
                  offset: Offset(0, 2),
                  blurRadius: 2.0,
                  spreadRadius: 2.0,
                ),
              ],
            ),
            child: Center(
                child: Stack(
              children: [
                Padding(
                  padding:
                      const EdgeInsets.only(left: 15.0, right: 15, top: 20),
                  child: Container(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Profile',
                          style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                              fontSize: 15),
                        ),

                        InkWell(
                          onTap: () => Get.toNamed(RouteHelper.getNotificationRoute()),
                          child: GetBuilder<NotificationController>(
                              builder: (notificationController) {
                            bool hasNewNotification = false;
                            if (notificationController.notificationList != null) {
                              hasNewNotification = notificationController
                                      .notificationList!.length !=
                                  notificationController
                                      .getSeenNotificationCount();
                            }
                            return Stack(children: [
                              Image.asset(
                                "assets/image/28.png",
                                width: 20,
                                height: 30,
                                fit: BoxFit.cover,
                              ),
                              hasNewNotification
                                  ? Positioned(
                                      top: 0,
                                      right: 0,
                                      child: Container(
                                        height: 10,
                                        width: 10,
                                        decoration: const BoxDecoration(
                                          color: Color(0xffff3030),
                                          shape: BoxShape.circle,
                                        ),
                                      ))
                                 : const SizedBox(),
                            ]);
                          }),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            )),
          ),
        ),
      ),
      body: GetBuilder<ProfileController>(builder: (profileController) {
        return profileController.profileModel == null
            ?  Center(child: CircularProgressIndicator())
            : ProfileBgWidget(
                backButton: true,
                circularImage: Container(
                  padding:
                      EdgeInsets.only(left: 15, top: 15, bottom: 15, right: 15),
                  margin: EdgeInsets.only(left: 15, top: 15, right: 15),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Color(0xfffafae8)),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      ClipOval(
                          child: CustomImageWidget(
                        image:
                            '${Get.find<SplashController>().configModel!.baseUrls!.vendorImageUrl}'
                            '/${profileController.profileModel != null ? profileController.profileModel!.image : ''}',
                        height: 60,
                        width: 60,
                        fit: BoxFit.cover,
                      )),
                      const SizedBox(width: Dimensions.paddingSizeDefault),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${profileController.profileModel!.fName} ${profileController.profileModel!.lName}',
                            style: robotoMedium.copyWith(
                                fontSize: Dimensions.fontSizeLarge),
                          ),
                          SizedBox(
                            height: 5,
                          ),
                          Text(
                            '${profileController.profileModel!.phone} ',
                            style: robotoMedium.copyWith(
                                color: Color(0xff474745), fontSize: 10),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                mainWidget: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Container(
                      width: 1170,
                      color: Theme.of(context).cardColor,
                      padding: const EdgeInsets.all(15),
                      child: Column(children: [
                        InkWell(
                          onTap: () =>
                              Get.toNamed(RouteHelper.getUpdateProfileRoute()),
                          child: Container(
                            padding: EdgeInsets.all(15),
                            margin: EdgeInsets.only(bottom: 15),
                            decoration: BoxDecoration(
                              color: Color(0xfff5f5f5),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Image.asset(
                                      "assets/image/21.png",
                                      width: 26,
                                      height: 26,
                                      color: Color(0xff58b368),
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Text(
                                      "My Account",
                                      style: TextStyle(
                                          color: Color(0xff2e2e2e),
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500),
                                    )
                                  ],
                                ),
                                Image.asset(
                                  "assets/image/34.png",
                                  width: 15,
                                  height: 15,
                                  color: Color(0xff858586),
                                ),
                              ],
                            ),
                          ),
                        ),

                        InkWell(
                          onTap: () {
                            // Navigator.push(
                            //     context, MaterialPageRoute(builder: (context) => BankDetail()));
                            Navigator.push(
                                context, MaterialPageRoute(builder: (context) => WalletScreen()));
                          },
                          child: Container(
                            padding: EdgeInsets.all(15),
                            margin: EdgeInsets.only(bottom: 15),
                            decoration: BoxDecoration(
                              color: Color(0xfff5f5f5),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Image.asset(
                                      "assets/image/ew.png",
                                      width: 26,
                                      height: 26,
                                      color: Color(0xff58b368),
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Text(
                                      "Wallet",
                                      style: TextStyle(
                                          color: Color(0xff2e2e2e),
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500),
                                    )
                                  ],
                                ),
                                Image.asset(
                                  "assets/image/34.png",
                                  width: 15,
                                  height: 15,
                                  color: Color(0xff858586),
                                ),
                              ],
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            Get.toNamed(RouteHelper.getResetPasswordRoute(
                                '', '', 'password-change'));
                          },
                          child: Container(
                            padding: EdgeInsets.all(15),
                            margin: EdgeInsets.only(bottom: 15),
                            decoration: BoxDecoration(
                              color: Color(0xfff5f5f5),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Image.asset(
                                      "assets/image/4.png",
                                      width: 26,
                                      height: 26,
                                      color: Color(0xff58b368),
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Text(
                                      "Change Password",
                                      style: TextStyle(
                                          color: Color(0xff2e2e2e),
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500),
                                    )
                                  ],
                                ),
                                Image.asset(
                                  "assets/image/34.png",
                                  width: 15,
                                  height: 15,
                                  color: Color(0xff858586),
                                ),
                              ],
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            Get.toNamed(RouteHelper.getPrivacyRoute());
                          },
                          child: Container(
                            padding: EdgeInsets.all(15),
                            margin: EdgeInsets.only(bottom: 15),
                            decoration: BoxDecoration(
                              color: Color(0xfff5f5f5),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Image.asset(
                                      "assets/image/31.png",
                                      width: 26,
                                      height: 26,
                                      color: Color(0xff58b368),
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Text(
                                      "Privacy policy",
                                      style: TextStyle(
                                          color: Color(0xff2e2e2e),
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500),
                                    )
                                  ],
                                ),
                                Image.asset(
                                  "assets/image/34.png",
                                  width: 15,
                                  height: 15,
                                  color: Color(0xff858586),
                                ),
                              ],
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            Get.toNamed(RouteHelper.getTermsRoute());
                          },
                          child: Container(
                            padding: EdgeInsets.all(15),
                            margin: EdgeInsets.only(bottom: 15),
                            decoration: BoxDecoration(
                              color: Color(0xfff5f5f5),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Image.asset(
                                      "assets/image/32.png",
                                      width: 26,
                                      height: 26,
                                      color: Color(0xff58b368),
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Text(
                                      "Terms and conditions",
                                      style: TextStyle(
                                          color: Color(0xff2e2e2e),
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500),
                                    )
                                  ],
                                ),
                                Image.asset(
                                  "assets/image/34.png",
                                  width: 15,
                                  height: 15,
                                  color: Color(0xff858586),
                                ),
                              ],
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () {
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
                          },
                          child: Container(
                            padding: EdgeInsets.all(15),
                            margin: EdgeInsets.only(bottom: 15),
                            decoration: BoxDecoration(
                              color: Color(0xffffe1e1),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Image.asset(
                                      "assets/image/36.png",
                                      width: 26,
                                      height: 26,
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Text(
                                      "Logout",
                                      style: TextStyle(
                                          color: Color(0xffff0909),
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500),
                                    )
                                  ],
                                ),
                                Image.asset(
                                  "assets/image/34.png",
                                  width: 20,
                                  height: 20,
                                  color: Color(0xffff0909),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 30),
                        // Row(children: [
                        //   ProfileCardWidget(
                        //       title: 'since_joining'.tr,
                        //       data:
                        //           '${profileController.profileModel!.memberSinceDays} ${'days'.tr}'),
                        //   const SizedBox(width: Dimensions.paddingSizeSmall),
                        //   ProfileCardWidget(
                        //       title: 'total_order'.tr,
                        //       data: profileController.profileModel!.orderCount
                        //           .toString()),
                        // ]),
                        // const SizedBox(height: 30),
                        // SwitchButtonWidget(
                        //     icon: Icons.dark_mode,
                        //     title: 'dark_mode'.tr,
                        //     isButtonActive: Get.isDarkMode,
                        //     onTap: () {
                        //       Get.find<ThemeController>().toggleTheme();
                        //     }),
                        // const SizedBox(height: Dimensions.paddingSizeSmall),
                        // SwitchButtonWidget(
                        //   icon: Icons.notifications,
                        //   title: 'notification'.tr,
                        //   isButtonActive: profileController.notification,
                        //   onTap: () {
                        //     profileController.setNotificationActive(
                        //         !profileController.notification);
                        //   },
                        // ),
                        // const SizedBox(height: Dimensions.paddingSizeSmall),
                        // SwitchButtonWidget(
                        //     icon: Icons.lock,
                        //     title: 'change_password'.tr,
                        //     onTap: () {
                        //       Get.toNamed(RouteHelper.getResetPasswordRoute(
                        //           '', '', 'password-change'));
                        //     }),
                        // const SizedBox(height: Dimensions.paddingSizeSmall),
                        // SwitchButtonWidget(
                        //     icon: Icons.edit,
                        //     title: 'edit_profile'.tr,
                        //     onTap: () {
                        //       Get.toNamed(RouteHelper.getUpdateProfileRoute());
                        //     }),
                        // const SizedBox(height: Dimensions.paddingSizeSmall),
                        // SwitchButtonWidget(
                        //   icon: Icons.delete,
                        //   title: 'delete_account'.tr,
                        //   onTap: () {
                        //     Get.dialog(
                        //       ConfirmationDialogWidget(
                        //         icon: Images.warning,
                        //         title: 'are_you_sure_to_delete_account'.tr,
                        //         description:
                        //             'it_will_remove_your_all_information'.tr,
                        //         isLogOut: true,
                        //         onYesPressed: () =>
                        //             profileController.deleteVendor(),
                        //       ),
                        //       useSafeArea: false,
                        //     );
                        //   },
                        // ),
                        // const SizedBox(height: Dimensions.paddingSizeLarge),
                        // Row(
                        //     mainAxisAlignment: MainAxisAlignment.center,
                        //     children: [
                        //       Text('${'version'.tr}:',
                        //           style: robotoRegular.copyWith(
                        //               fontSize: Dimensions.fontSizeExtraSmall)),
                        //       const SizedBox(
                        //           width: Dimensions.paddingSizeExtraSmall),
                        //       Text(AppConstants.appVersion.toString(),
                        //           style: robotoMedium.copyWith(
                        //               fontSize: Dimensions.fontSizeExtraSmall)),
                        //     ]),
                      ]),
                    )),
              );
      }),
    );
  }
}
