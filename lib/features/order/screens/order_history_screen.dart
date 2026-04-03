
import 'package:eat_kitchen/features/order/controllers/order_controller.dart';
import 'package:eat_kitchen/features/home/widgets/order_button_widget.dart';
import 'package:eat_kitchen/features/order/widgets/count_widget.dart';
import 'package:eat_kitchen/features/order/widgets/order_view_widget.dart';
import 'package:eat_kitchen/features/profile/controllers/profile_controller.dart';
import 'package:eat_kitchen/util/dimensions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderHistoryScreen extends StatelessWidget {
  const OrderHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.find<OrderController>().getPaginatedOrders(1, true);

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(55.0),
        child: AppBar(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              bottomLeft:
              Radius.circular(30.0),
              bottomRight:
              Radius.circular(30.0),
            ),
          ),
          leading: Container(),
          elevation: 0,
          flexibleSpace: Container(
            decoration: BoxDecoration(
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
            child: Center(child: Padding(
              padding: const EdgeInsets.only(left: 15.0, right: 15,top: 25),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // InkWell(
                  //   onTap: () {
                  //     Navigator.pop(context);
                  //   },
                  //   child: Image.asset(
                  //     "assets/image/11.png",
                  //     height: 25,
                  //     width: 22,
                  //   ),
                  // ),
                  SizedBox(width: 15,),
                  Text(
                    'Order Report'.tr,
                    style: TextStyle(
                        fontWeight: FontWeight.w600, color: Colors.black, fontSize: 15),
                  ),
              
                ],
              ),
            )),
          ),
        ),
      ),
      // appBar: CustomAppBarWidget(
      //     title: 'order_history'.tr, isBackButtonExist: true,),
      body: GetBuilder<OrderController>(builder: (orderController) {
        return Padding(
          padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
          child: Column(children: [
            GetBuilder<ProfileController>(builder: (profileController) {
              return profileController.profileModel != null
                  ? Container(
                padding: EdgeInsets.only(left: 20,right: 10,top: 10,bottom: 10),
                      decoration: BoxDecoration(
                        color: Color(0xfffafae8),
                        borderRadius:
                            BorderRadius.circular(20),
                      ),
                      child: Row(

                          children: [
                        CountWidget(
                            title: 'today'.tr,
                            count: profileController
                                .profileModel!.todaysOrderCount),
                        Container(
                          width: 1,
                          height: 40,
                          color: Color(0xff949694),
                        ),
                        SizedBox(width: 20,),
                        CountWidget(
                            title: 'this_week'.tr,
                            count: profileController
                                .profileModel!.thisWeekOrderCount),
                            Container(
                              width: 1,
                              height: 40,
                              color: Color(0xff949694),
                            ),
                            SizedBox(width: 20,),
                        CountWidget(
                            title: 'this_month'.tr,
                            count: profileController
                                .profileModel!.thisMonthOrderCount),
                      ]),
                    )
                  : const SizedBox();
            }),
            const SizedBox(height: Dimensions.paddingSizeLarge),
            SizedBox(
              height: 40,
              // decoration: BoxDecoration(
              //   border: Border.all(
              //       color: Theme.of(context).disabledColor, width: 1),
              //   borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
              // ),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: orderController.statusList.length,
                itemBuilder: (context, index) {
                  return OrderButtonWidget(
                    title: orderController.statusList[index].tr,
                    index: index,
                    orderController: orderController,
                    fromHistory: true,
                  );
                },
              ),
            ),
            SizedBox(
                height: orderController.historyOrderList != null
                    ? Dimensions.paddingSizeSmall
                    : 0),
            Expanded(
              child: orderController.historyOrderList != null
                  ? orderController.historyOrderList!.isNotEmpty
                      ? const OrderViewWidget()
                      : Center(child: Text('no_order_found'.tr))
                  : const Center(child: CircularProgressIndicator()),
            ),
          ]),
        );
      }),
    );
  }
}
