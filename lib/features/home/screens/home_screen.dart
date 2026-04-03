import 'package:eat_kitchen/common/controllers/theme_controller.dart';
import 'package:eat_kitchen/common/widgets/confirmation_dialog_widget.dart';
import 'package:eat_kitchen/common/widgets/order_shimmer_widget.dart';
import 'package:eat_kitchen/common/widgets/order_widget.dart';
import 'package:eat_kitchen/features/auth/controllers/auth_controller.dart';
import 'package:eat_kitchen/features/notification/controllers/notification_controller.dart';
import 'package:eat_kitchen/features/order/controllers/order_controller.dart';
import 'package:eat_kitchen/features/order/domain/models/order_model.dart';
import 'package:eat_kitchen/features/home/widgets/order_button_widget.dart';
import 'package:eat_kitchen/features/profile/controllers/profile_controller.dart';
import 'package:eat_kitchen/helper/price_converter_helper.dart';
import 'package:eat_kitchen/helper/route_helper.dart';
import 'package:eat_kitchen/util/dimensions.dart';
import 'package:eat_kitchen/util/images.dart';
import 'package:eat_kitchen/util/styles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

import '../../../api/http_client.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {


  var kural = '';
  bool pageloading = false;


  ProfileController catController =  Get.find<ProfileController>();

  Future<void> hanleKural() async {
    setState(() {
      pageloading = true;
    });
    HttpApiClient().get('/api/v1/thirukkural').then((value) {
      setState(() {
        kural = value['kural'];
        catController.thiruKural = value['kural'];
        pageloading = false;
      });
    }).catchError((onError){
      setState(() {
        pageloading = false;
      });
    });
  }


  @override
  void initState() {
    super.initState();
    _loadData1();
  }


  Future<void> _loadData() async {
    // await Get.find<ProfileController>().getProfile();
    // await Get.find<OrderController>().getCurrentOrders();
    await Get.find<NotificationController>().getNotificationList();
    // hanleKural();
  }

  Future<void> _loadData1() async {
    await Get.find<ProfileController>().getProfile();
    await Get.find<OrderController>().getCurrentOrders();
    await Get.find<NotificationController>().getNotificationList();
    hanleKural();
  }

  final WidgetStateProperty<Icon?> thumbIcon =
      WidgetStateProperty.resolveWith<Icon?>(
    (Set<WidgetState> states) {
      if (states.contains(WidgetState.selected)) {
        return Icon(Icons.circle,
            color: Get.find<ThemeController>().darkTheme
                ? Color(0xffe1e1e1)
                : Colors.white);
      }
      return Icon(Icons.circle,
          color: Get.find<ThemeController>().darkTheme
              ? Colors.white
              : Color(0xffe1e1e1));
    },
  );



  @override
  Widget build(BuildContext context) {
    _loadData();
    return Scaffold(
      backgroundColor: Colors.white,
      // appBar: AppBar(
      //   backgroundColor: Theme.of(context).cardColor,
      //   leading: Padding(
      //     padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
      //     child: Image.asset(Images.logo, height: 30, width: 30),
      //   ),
      //   titleSpacing: 0,
      //   elevation: 0,
      //   title: Image.asset(Images.logoName, width: 120),
      //   actions: [
      //     IconButton(
      //       icon: GetBuilder<NotificationController>(
      //           builder: (notificationController) {
      //         bool hasNewNotification = false;
      //
      //         if (notificationController.notificationList != null) {
      //           hasNewNotification =
      //               notificationController.notificationList!.length !=
      //                   notificationController.getSeenNotificationCount();
      //         }
      //
      //         return Stack(children: [
      //           Icon(Icons.notifications,
      //               size: 25,
      //               color: Theme.of(context).textTheme.bodyLarge!.color),
      //           hasNewNotification
      //               ? Positioned(
      //                   top: 0,
      //                   right: 0,
      //                   child: Container(
      //                     height: 10,
      //                     width: 10,
      //                     decoration: BoxDecoration(
      //                       color: Theme.of(context).primaryColor,
      //                       shape: BoxShape.circle,
      //                       border: Border.all(
      //                           width: 1, color: Theme.of(context).cardColor),
      //                     ),
      //                   ))
      //               : const SizedBox(),
      //         ]);
      //       }),
      //       onPressed: () => Get.toNamed(RouteHelper.getNotificationRoute()),
      //     )
      //   ],
      // ),
      body: RefreshIndicator(
        onRefresh: () async {
          await _loadData1();
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(children: [
            GetBuilder<ProfileController>(builder: (profileController) {
              return Column(children: [
                Container(
                  padding : EdgeInsets.only(left: 15,right: 15,bottom: 15,top: 35),
                 decoration: BoxDecoration(
                   borderRadius: BorderRadius.only(
                     bottomRight: Radius.circular(30.0),
                     bottomLeft: Radius.circular(30.0),
                   ),
                   color: Color(0xff58b368),
                 ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment : MainAxisAlignment.spaceBetween,
                        crossAxisAlignment : CrossAxisAlignment.center,
                        children: [
                           Image.asset("assets/image/22.png",width: 100,height: 60,fit: BoxFit.cover,),
                          InkWell(
                            onTap: () => Get.toNamed(RouteHelper.getNotificationRoute()),
                            child: GetBuilder<NotificationController>(
                                builder: (notificationController) {
                                  bool hasNewNotification = false;
                                  if (notificationController.notificationList != null) {
                                    hasNewNotification =
                                        notificationController.notificationList!.length !=
                                            notificationController.getSeenNotificationCount();
                                  }
                                  return Stack(children: [
                                    Image.asset("assets/image/23.png",width: 20,height: 30,fit: BoxFit.cover,),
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
                      Divider(thickness:1,color: Color(0xff78c185),),
          
                      catController.thiruKural != null ?
          
                      Container(
                        margin: EdgeInsets.only(bottom: 15,top: 10),
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                            color: Color(0xff447c47),
                            borderRadius: BorderRadius.circular(20)
                        ),
                        child: Row(
                          children: [
                            Image.asset("assets/image/86.png",width: 60,height: 70,),
                            SizedBox(
                              width: 0.5, // Width of the line
                              height: 50.0, // Height of the line
                              child: CustomPaint(
                                painter: DashedLinePainter(),
                              ),
                            ),
                            SizedBox(width: 10,),
                            Expanded(
                                child: Text( catController.thiruKural ?? kural,
                                  style: TextStyle(
                                      color: Colors.white,
                                      height: 1.8,
                                      fontSize: 8,
                                      fontWeight: FontWeight.w600
                                  ),)
                            )
                          ],
                        ),
                      ) : Container(),
                      Container(
                        padding: const EdgeInsets.only(left: 15,right: 15,top: 10,bottom: 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          color: Color(0xffeff8f0),
                        ),
                        child: Row(children: [
                          Expanded(
                              child: Text(
                            'Kitchen Available'.tr,
                            style: TextStyle(
                              color: Color(0xff2e3240),
                              fontSize: 13,
                              fontWeight: FontWeight.w500
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          )),
                          profileController.profileModel != null
                              ? SizedBox(
                            width:50,
                            height: 26,
                                child: FittedBox(
                                  child: Switch(
                                      // thumbIcon: thumbIcon,
          
                                    inactiveThumbColor: Theme.of(context).primaryColor,
                                      value: !profileController
                                          .profileModel!.restaurants![0].active!,
                                      activeThumbColor: Color(0xffc0c0c0),
                                      materialTapTargetSize:MaterialTapTargetSize.shrinkWrap,
                                      onChanged: (bool isActive) {
                                        Get.dialog(ConfirmationDialogWidget(
                                          icon: Images.warning,
                                          description: isActive
                                              ? 'are_you_sure_to_close_restaurant'.tr
                                              : 'are_you_sure_to_open_restaurant'.tr,
                                          onYesPressed: () {
                                            Get.back();
                                            Get.find<AuthController>()
                                                .toggleRestaurantClosedStatus();
                                          },
                                        ));
                                      },
                                    ),
                                ),
                              )
                              : Shimmer(
                                  duration: const Duration(seconds: 2),
                                  child: Container(
                                      height: 30,
                                      width: 50,
                                      color: Colors.grey[300])),
                        ]),
                      ),
                      const SizedBox(height: Dimensions.paddingSizeSmall),
                    ],
                  ),
                ),
                Container(
                  margin : EdgeInsets.only(left: 15,right: 15,top: 15),
                  padding: const EdgeInsets.all(Dimensions.paddingSizeLarge),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Color(0xffefeeb4),
                  ),
                  child: Column(children: [
                    Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Image.asset(Images.wallet, width: 60, height: 60,color: Colors.black,),
                      const SizedBox(width: Dimensions.paddingSizeLarge),
                      Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'today'.tr,
                              style: robotoMedium.copyWith(
                                  fontSize: Dimensions.fontSizeSmall,
                                  color: Colors.black),
                            ),
                            const SizedBox(height: Dimensions.paddingSizeSmall),
                            Text(
                              profileController.profileModel != null
                                  ? PriceConverter.convertPrice(
                                      profileController
                                          .profileModel!.todaysEarning)
                                  : '0',
                              style: robotoBold.copyWith(
                                  fontSize: 24,
                                  color: Colors.black),
                              textDirection: TextDirection.ltr,
                            ),
                          ]),
                    ]),
                    const SizedBox(height: 30),
                    Row(children: [
                      Expanded(
                          child: Column(children: [
                        Text(
                          'this_week'.tr,
                          style: robotoMedium.copyWith(
                              fontSize: Dimensions.fontSizeSmall,
                              color: Color(0xff2e3240)),
                        ),
                        const SizedBox(height: Dimensions.paddingSizeSmall),
                        Text(
                          profileController.profileModel != null
                              ? PriceConverter.convertPrice(profileController
                                  .profileModel!.thisWeekEarning)
                              : '0',
                          style: robotoMedium.copyWith(
                              fontSize: Dimensions.fontSizeExtraLarge,
                              color: Color(0xff2e3240)),
                          textDirection: TextDirection.ltr,
                        ),
                      ])),
                      Container(
                          height: 30,
                          width: 1,
                          color: Color(0xff8e907a)),
                      Expanded(
                          child: Column(children: [
                        Text(
                          'this_month'.tr,
                          style: robotoMedium.copyWith(
                              fontSize: Dimensions.fontSizeSmall,
                              color: Color(0xff2e3240)),
                        ),
                        const SizedBox(height: Dimensions.paddingSizeSmall),
                        Text(
                          profileController.profileModel != null
                              ? PriceConverter.convertPrice(profileController
                                  .profileModel!.thisMonthEarning)
                              : '0',
                          style: robotoMedium.copyWith(
                              fontSize: Dimensions.fontSizeExtraLarge,
                              color: Color(0xff2e3240)),
                          textDirection: TextDirection.ltr,
                        ),
                      ])),
                    ]),
                  ]),
                ),
              ]);
            }),
            const SizedBox(height: Dimensions.paddingSizeLarge),
            GetBuilder<OrderController>(builder: (orderController) {
              List<OrderModel> orderList = [];
          
              if (orderController.runningOrders != null) {
                orderList = orderController
                    .runningOrders![orderController.orderIndex].orderList;
              }
          
              return Padding(
                padding: const EdgeInsets.only(left: 15,right: 15,),
                child: Column(children: [
                  Row(children: [
                    // orderController.runningOrders != null
                    //     ? InkWell(
                    //   onTap: () => orderController.toggleCampaignOnly(),
                    //   child: Row(children: [
                    //     Checkbox(
                    //       activeColor: Theme.of(context).primaryColor,
                    //       value: orderController.campaignOnly,
                    //       onChanged: (isActive) =>
                    //           orderController.toggleCampaignOnly(),
                    //     ),
                    //     Text(
                    //       'campaign_order'.tr,
                    //       style: robotoRegular.copyWith(
                    //           fontSize: Dimensions.fontSizeSmall,
                    //           color: Theme.of(context).disabledColor),
                    //     ),
                    //   ]),
                    // )
                    //     : const SizedBox(),
                    orderController.runningOrders != null
                        ? InkWell(
                      onTap: () => orderController.toggleSubscriptionOnly(),
                      child: Row(
                          children: [
                        SizedBox(
                          width:30,
                          child: Checkbox(
                            activeColor: Theme.of(context).primaryColor,
                            value: orderController.subscriptionOnly,
                            side: WidgetStateBorderSide.resolveWith(
                                  (states) => BorderSide(width: 1.0, color: Color(0xffebebeb)),
                            ),
                            onChanged: (isActive) =>
                                orderController.toggleSubscriptionOnly(),
                          ),
                        ),
                        SizedBox(width: 5,),
                        Text(
                          'subscription_order'.tr,
                          style: robotoRegular.copyWith(
                              fontSize: Dimensions.fontSizeSmall,
                              color: Theme.of(context).disabledColor),
                        ),
                      ]),
                    )
                        : const SizedBox(),
                  ]),
                  SizedBox(height: 10,),
                  orderController.runningOrders != null
                      ? SizedBox(
                          height: 40,
                          // decoration: BoxDecoration(
                          //   border: Border.all(
                          //       color: Theme.of(context).disabledColor, width: 1),
                          //   borderRadius:
                          //       BorderRadius.circular(Dimensions.radiusSmall),
                          // ),
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: orderController.runningOrders!.length,
                            itemBuilder: (context, index) {
                              return OrderButtonWidget(
                                title: orderController
                                    .runningOrders![index].status.tr,
                                index: index,
                                orderController: orderController,
                                fromHistory: false,
                              );
                            },
                          ),
                        )
                      : const SizedBox(),
          
                  orderController.runningOrders != null
                      ? orderList.isNotEmpty
                          ? ListView.builder(
                              physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemCount: orderList.length,
                              itemBuilder: (context, index) {
                                return OrderWidget(
                                    orderModel: orderList[index],
                                    hasDivider: index != orderList.length - 1,
                                    isRunning: true);
                              },
                            )
                          : Padding(
                              padding: const EdgeInsets.only(top: 20,bottom: 20),
                              child: Center(child: Column(
                                mainAxisSize : MainAxisSize.min,
                                crossAxisAlignment : CrossAxisAlignment.center,
                                mainAxisAlignment : MainAxisAlignment.center,
                                children: [
                                  Image.asset("assets/image/75.png",width: 150,height: 100,fit: BoxFit.cover,),
                                  Text('no_order_found'.tr),
                                ],
                              )),
                            )
                      : ListView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: 10,
                          itemBuilder: (context, index) {
                            return OrderShimmerWidget(
                                isEnabled: orderController.runningOrders == null);
                          },
                        ),
                ]),
              );
            }),
          ]),
        ),
      ),
    );
  }
}
class DashedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = Color(0xffc6d7c7)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    final double dashWidth = 5.0; // Width of each dash
    final double dashSpace = 3.0; // Space between dashes

    double startY = 0.0;

    while (startY < size.height) {
      canvas.drawLine(
        Offset(0, startY),
        Offset(0, startY + dashWidth),
        paint,
      );

      startY += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}