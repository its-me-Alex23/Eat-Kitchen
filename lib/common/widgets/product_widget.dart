// ignore_for_file: sized_box_for_whitespace

import 'package:eat_kitchen/common/widgets/confirmation_dialog_widget.dart';
import 'package:eat_kitchen/common/widgets/custom_image_widget.dart';
import 'package:eat_kitchen/common/widgets/custom_snackbar_widget.dart';
import 'package:eat_kitchen/common/widgets/discount_tag_widget.dart';
import 'package:eat_kitchen/common/widgets/not_available_widget.dart';
import 'package:eat_kitchen/common/widgets/rating_bar_widget.dart';
import 'package:eat_kitchen/features/profile/controllers/profile_controller.dart';
import 'package:eat_kitchen/features/restaurant/controllers/restaurant_controller.dart';
import 'package:eat_kitchen/features/splash/controllers/splash_controller.dart';
import 'package:eat_kitchen/common/models/config_model.dart';
import 'package:eat_kitchen/features/restaurant/domain/models/product_model.dart';
import 'package:eat_kitchen/features/restaurant/screens/product_details_screen.dart';
import 'package:eat_kitchen/helper/date_converter_helper.dart';
import 'package:eat_kitchen/helper/price_converter_helper.dart';
import 'package:eat_kitchen/helper/responsive_helper.dart';
import 'package:eat_kitchen/helper/route_helper.dart';
import 'package:eat_kitchen/util/dimensions.dart';
import 'package:eat_kitchen/util/images.dart';
import 'package:eat_kitchen/util/styles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductWidget extends StatelessWidget {
  final Product product;
  final int index;
  final int length;
  final bool inRestaurant;
  final bool isCampaign;
  const ProductWidget(
      {super.key,
      required this.product,
      required this.index,
      required this.length,
      this.inRestaurant = false,
      this.isCampaign = false});

  @override
  Widget build(BuildContext context) {
    BaseUrls? baseUrls = Get.find<SplashController>().configModel!.baseUrls;
    bool desktop = ResponsiveHelper.isDesktop(context);
    double? discount;
    String? discountType;
    bool isAvailable;

    discount = (product.restaurantDiscount == 0 || isCampaign)
        ? product.discount
        : product.restaurantDiscount;
    discountType = (product.restaurantDiscount == 0 || isCampaign)
        ? product.discountType
        : 'percent';
    isAvailable = DateConverter.isAvailable(
            product.availableTimeStarts, product.availableTimeEnds) &&
        DateConverter.isAvailable(
            product.restaurantOpeningTime, product.restaurantClosingTime);

    return InkWell(
      onTap: () => Get.toNamed(RouteHelper.getProductDetailsRoute(product),
          arguments: ProductDetailsScreen(product: product)),
      child: Container(

        padding: EdgeInsets.all(10),
        margin: EdgeInsets.only(bottom: 10,),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Color(0xfff0f0f0),
              offset: Offset(0, 2),
              blurRadius: 2.0,
              spreadRadius: 2.0,
            ),
          ],
        ),

        // padding: ResponsiveHelper.isDesktop(context)
        //     ? const EdgeInsets.all(Dimensions.paddingSizeSmall)
        //     : null,
        // decoration: BoxDecoration(
        //   borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
        //   color: ResponsiveHelper.isDesktop(context)
        //       ? Theme.of(context).cardColor
        //       : null,
        //   boxShadow: ResponsiveHelper.isDesktop(context)
        //       ? [
        //           BoxShadow(
        //             color: Colors.grey[Get.isDarkMode ? 700 : 300]!,
        //             spreadRadius: 1,
        //             blurRadius: 5,
        //           )
        //         ]
        //       : null,
        // ),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Expanded(
              child: Row(children: [
                // (product.image != null && product.image!.isNotEmpty)
                //     ?
                Stack(children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(13),
                          child: CustomImageWidget(
                            image:
                                '${isCampaign ? baseUrls!.campaignImageUrl : baseUrls!.productImageUrl}/${product.image}',
                            height: desktop ? 120 : 80,
                            width: desktop ? 120 : 80,
                            fit: BoxFit.cover,
                            // placeholder: 'assets/image/22.png',
                          ),
                        ),
                        DiscountTagWidget(
                          discount: discount,
                          discountType: discountType,
                          freeDelivery: false,
                        ),
                        isAvailable
                            ? const SizedBox()
                            : const NotAvailableWidget(isRestaurant: false),
                      ]),
                    // : const SizedBox(),
                const SizedBox(width: Dimensions.paddingSizeSmall),
                Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          product.name!,
                          style: robotoMedium.copyWith(
                            fontWeight: FontWeight.w600,
                              fontSize: 13),
                          maxLines: desktop ? 2 : 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 10),
                        RatingBarWidget(
                          rating: product.avgRating,
                          size: desktop ? 15 : 12,
                          ratingCount: product.ratingCount,
                        ),
                        const SizedBox(height: 10),
                        Row(children: [
                          Text(
                            PriceConverter.convertPrice(product.price,
                                discount: discount, discountType: discountType),
                            style: robotoMedium.copyWith(
                              color: Color(0xff58b368),
                                fontWeight: FontWeight.w600,
                                fontSize: 12),
                            textDirection: TextDirection.ltr,
                          ),
                          SizedBox(
                              width: discount! > 0
                                  ? Dimensions.paddingSizeExtraSmall
                                  : 0),
                          discount > 0
                              ? Text(
                                  PriceConverter.convertPrice(product.price),
                                  textDirection: TextDirection.ltr,
                                  style: robotoMedium.copyWith(
                                    fontSize: Dimensions.fontSizeExtraSmall,
                                    color: Theme.of(context).disabledColor,
                                    decoration: TextDecoration.lineThrough,
                                  ),
                                )
                              : const SizedBox(),
                          (product.image != null && product.image!.isNotEmpty)
                              ? const SizedBox()
                              : Text(
                                  '(${discount > 0 ? '$discount${discountType == 'percent' ? '%' : Get.find<SplashController>().configModel!.currencySymbol}${'off'.tr}' : 'free_delivery'.tr})',
                                  style: robotoMedium.copyWith(
                                      color: Theme.of(context).primaryColor,
                                      fontSize: ResponsiveHelper.isMobile(context)
                                          ? 8
                                          : 12),
                                  textAlign: TextAlign.center,
                                ),
                        ]),
                      ]),
                ),
                Container(
                  width: 30,
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    onPressed: () {
                      if (Get.find<ProfileController>()
                          .profileModel!
                          .restaurants![0]
                          .foodSection!) {
                        Get.find<RestaurantController>()
                            .getProductDetails(product.id!)
                            .then((itemDetails) {
                          if (itemDetails != null) {
                            Get.toNamed(RouteHelper.getProductRoute(itemDetails));
                          }
                        });
                      } else {
                        showCustomSnackBar('this_feature_is_blocked_by_admin'.tr);
                      }
                    },
                    icon: Image.asset("assets/image/24.png",width: 20,height: 20,fit: BoxFit.cover,color: Color(0xff58b368),),
                  ),
                ),
                SizedBox(
                  width: 30,
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    onPressed: () {
                      if (Get.find<ProfileController>()
                          .profileModel!
                          .restaurants![0]
                          .foodSection!) {
                        Get.dialog(ConfirmationDialogWidget(
                          icon: Images.warning,
                          description:
                              'are_you_sure_want_to_delete_this_product'.tr,
                          onYesPressed: () => Get.find<RestaurantController>()
                              .deleteProduct(product.id!),
                        ));
                      } else {
                        showCustomSnackBar('this_feature_is_blocked_by_admin'.tr);
                      }
                    },
                    icon: Image.asset("assets/image/50.png",width: 20,height: 20,fit: BoxFit.cover,),
                  ),
                ),
              ])),
          // desktop
          //     ? const SizedBox()
          //     : Padding(
          //         padding: EdgeInsets.only(left: desktop ? 130 : 90),
          //         child: Divider(
          //             color: index == length - 1
          //                 ? Colors.transparent
          //                 : Theme.of(context).disabledColor),
          //       ),
        ]),
      ),
    );
  }
}
