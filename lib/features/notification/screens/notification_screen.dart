// ignore_for_file: avoid_print

import 'package:eat_kitchen/common/widgets/custom_app_bar_widget.dart';
import 'package:eat_kitchen/common/widgets/custom_image_widget.dart';
import 'package:eat_kitchen/features/notification/controllers/notification_controller.dart';
import 'package:eat_kitchen/features/splash/controllers/splash_controller.dart';
import 'package:eat_kitchen/features/notification/widgets/notification_dialog_widget.dart';
import 'package:eat_kitchen/helper/date_converter_helper.dart';
import 'package:eat_kitchen/helper/route_helper.dart';
import 'package:eat_kitchen/util/dimensions.dart';
import 'package:eat_kitchen/util/styles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NotificationScreen extends StatelessWidget {
  final bool fromNotification;
  const NotificationScreen({super.key, this.fromNotification = false});

  @override
  Widget build(BuildContext context) {
    Get.find<NotificationController>().getNotificationList();


    return PopScope(
      canPop: Navigator.canPop(context),
      onPopInvokedWithResult: (didPop, result) async {
        if (fromNotification) {
          Get.offAllNamed(RouteHelper.getInitialRoute());
        } else {
          return;
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: CustomAppBarWidget(
            title: 'notification'.tr,
            onBackPressed: () {
              if (fromNotification) {
                Get.offAllNamed(RouteHelper.getInitialRoute());
              } else {
                Get.back();
              }
            }),
        body: GetBuilder<NotificationController>(
            builder: (notificationController) {
              print("dhfgjgfjhdfd ${notificationController.notificationList}");
              if (notificationController.notificationList != null) {
            notificationController.saveSeenNotificationCount(
                notificationController.notificationList!.length);
          }

          List<DateTime> dateTimeList = [];

          return notificationController.notificationList != null
              ? notificationController.notificationList!.isNotEmpty
                  ? RefreshIndicator(
                      onRefresh: () async {
                        await notificationController.getNotificationList();
                      },
                      child: SingleChildScrollView(
                          child: Center(
                              child: SizedBox(
                                  width: 1170,
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: ListView.builder(
                                      itemCount: notificationController
                                          .notificationList!.length,
                                      padding: EdgeInsets.zero,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      shrinkWrap: true,
                                      itemBuilder: (context, index) {
                                        DateTime originalDateTime =
                                            DateConverter.dateTimeStringToDate(
                                                notificationController
                                                    .notificationList![index]
                                                    .createdAt!);
                                        DateTime convertedDate = DateTime(
                                            originalDateTime.year,
                                            originalDateTime.month,
                                            originalDateTime.day);
                                        bool addTitle = false;

                                        if (!dateTimeList
                                            .contains(convertedDate)) {
                                          addTitle = true;
                                          dateTimeList.add(convertedDate);
                                        }

                                        return Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              addTitle
                                                  ? Padding(
                                                      padding: const EdgeInsets
                                                          .fromLTRB(
                                                          10, 10, 10, 0),
                                                      child: Text(DateConverter.dateTimeStringToDateOnly( notificationController.notificationList![index].createdAt!),
                                                        style: const TextStyle(
                                                          color: Colors.black,
                                                          fontSize: 14,
                                                          fontWeight: FontWeight.w500
                                                        ),
                                                      ),
                                                    )
                                                  : const SizedBox(),
                                              ListTile(
                                                onTap: () {
                                                  showDialog(
                                                      context: context,
                                                      builder:
                                                          (BuildContext context) {
                                                        return NotificationDialogWidget(
                                                            notificationModel:
                                                                notificationController
                                                                        .notificationList![
                                                                    index]);
                                                      });
                                                },
                                                leading: ClipOval(
                                                    child: CustomImageWidget(
                                                  image:
                                                      '${Get.find<SplashController>().configModel!.baseUrls!.notificationImageUrl}'
                                                      '/${notificationController.notificationList![index].image}',
                                                  height: 40,
                                                  width: 40,
                                                  fit: BoxFit.cover,
                                                )),
                                                title: Text(
                                                  notificationController
                                                          .notificationList![
                                                              index]
                                                          .title ??
                                                      '',
                                                  style: robotoMedium.copyWith(
                                                      fontSize: Dimensions
                                                          .fontSizeSmall),
                                                ),
                                                subtitle: Text(
                                                  notificationController
                                                          .notificationList![
                                                              index]
                                                          .description.toString(),
                                                  style: robotoRegular.copyWith(
                                                      fontSize: Dimensions
                                                          .fontSizeSmall),
                                                ),
                                              ),
                                              Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: Dimensions
                                                            .paddingSizeSmall),
                                                child: Divider(
                                                    color: Theme.of(context)
                                                        .disabledColor),
                                              ),
                                            ]);
                                      },
                                    ),
                                  )))),
                    )
                  : Center(child: Text('no_notification_found'.tr))
              : const Center(child: CircularProgressIndicator());
        }),
      ),
    );
  }
}
