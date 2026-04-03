// ignore_for_file: avoid_unnecessary_containers

import 'dart:convert';
import 'dart:io';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:eat_kitchen/common/widgets/confirmation_dialog_widget.dart';
import 'package:eat_kitchen/common/widgets/custom_button_widget.dart';
import 'package:eat_kitchen/common/widgets/custom_snackbar_widget.dart';
import 'package:eat_kitchen/common/widgets/custom_text_field_widget.dart';
import 'package:eat_kitchen/features/auth/controllers/auth_controller.dart';
import 'package:eat_kitchen/features/auth/controllers/location_controller.dart';
import 'package:eat_kitchen/features/language/controllers/localization_controller.dart';
import 'package:eat_kitchen/common/models/config_model.dart';
import 'package:eat_kitchen/features/restaurant/controllers/restaurant_controller.dart';
import 'package:eat_kitchen/features/restaurant/domain/models/product_model.dart';
import 'package:eat_kitchen/features/auth/domain/models/restaurant_body_model.dart';
import 'package:eat_kitchen/features/auth/widgets/additional_data_section_widget.dart';
import 'package:eat_kitchen/features/auth/widgets/pass_view_widget.dart';
import 'package:eat_kitchen/features/auth/widgets/select_location_view_widget.dart';
import 'package:eat_kitchen/features/splash/controllers/splash_controller.dart';
import 'package:eat_kitchen/helper/responsive_helper.dart';
import 'package:eat_kitchen/helper/route_helper.dart';
import 'package:eat_kitchen/util/dimensions.dart';
import 'package:eat_kitchen/util/images.dart';
import 'package:eat_kitchen/util/styles.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RestaurantRegistrationScreen extends StatefulWidget {
  const RestaurantRegistrationScreen({super.key});

  @override
  State<RestaurantRegistrationScreen> createState() =>
      _RestaurantRegistrationScreenState();
}

class _RestaurantRegistrationScreenState
    extends State<RestaurantRegistrationScreen> {
  final ScrollController _scrollController = ScrollController();
  final List<TextEditingController> _nameController = [];
  final List<TextEditingController> _addressController = [];
  final TextEditingController _vatController = TextEditingController();
  final TextEditingController _fNameController = TextEditingController();
  final TextEditingController _lNameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _pancontroller = TextEditingController();
  final TextEditingController _fSSAiController = TextEditingController();
  final TextEditingController _aadharController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  final List<FocusNode> _nameFocus = [];
  final List<FocusNode> _addressFocus = [];
  final FocusNode _vatFocus = FocusNode();
  final FocusNode _fNameFocus = FocusNode();
  final FocusNode _panFocus = FocusNode();
  final FocusNode _fSSAiFocus = FocusNode();
  final FocusNode _aadharFocus = FocusNode();
  final FocusNode _lNameFocus = FocusNode();
  final FocusNode _phoneFocus = FocusNode();
  final FocusNode _emailFocus = FocusNode();
  final FocusNode _passwordFocus = FocusNode();
  final FocusNode _confirmPasswordFocus = FocusNode();
  final bool _canBack = false;
  bool firstTime = true;

  final List<Language>? _languageList =
      Get.find<SplashController>().configModel!.language;
  String? _countryDialCode;

  @override
  void initState() {
    super.initState();
    // Clear images
    _countryDialCode = CountryCode.fromCountryCode(
            Get.find<SplashController>().configModel!.country!)
        .dialCode;
    for (var language in _languageList!) {
      if (kDebugMode) {
        print(language);
      }
      _nameController.add(TextEditingController());
      _addressController.add(TextEditingController());
      _nameFocus.add(FocusNode());
      _addressFocus.add(FocusNode());
    }

    Get.find<AuthController>().setJoinUsPageData(willUpdate: false);

    Get.find<AuthController>().storeStatusChange(0.4, willUpdate: false);

    Get.find<RestaurantController>().getCuisineList();

    Get.find<LocationController>().getZoneList();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AuthController>(builder: (authController) {
      return GetBuilder<LocationController>(builder: (locationController) {
        return GetBuilder<RestaurantController>(
            builder: (restaurantController) {
          if (locationController.storeAddress != null &&
              _languageList!.isNotEmpty) {
            _addressController[0].text =
                locationController.storeAddress.toString();
          }
          List<int> cuisines = [];
          if (restaurantController.cuisineModel != null) {
            for (int index = 0;
                index < restaurantController.cuisineModel!.cuisines!.length;
                index++) {
              if (restaurantController.cuisineModel!.cuisines![index].status ==
                      1 &&
                  !restaurantController.selectedCuisines!.contains(index)) {
                cuisines.add(index);
              }
            }
          }

          return PopScope(
            canPop: false,
            onPopInvokedWithResult: (didPop, result) async {
              if (_canBack) {
                return;
              } else {
                Get.find<AuthController>().clearPickedImages();
                _showBackPressedDialogue('your_registration_not_setup_yet'.tr);
              }
            },
            child: Scaffold(
              backgroundColor: Colors.white,
              // appBar: PreferredSize(
              //   preferredSize: Size.fromHeight(65.0),
              //   child: AppBar(
              //     backgroundColor: Colors.white,
              //     shape: RoundedRectangleBorder(
              //       borderRadius: BorderRadius.only(
              //         bottomLeft:
              //         Radius.circular(30.0),
              //         bottomRight:
              //         Radius.circular(30.0),
              //       ),
              //     ),
              //     leading: Container(),
              //     elevation: 0,
              //     flexibleSpace: Center(child: Container(
              //       height: 65,
              //       decoration: BoxDecoration(
              //         color: Colors.white,
              //         borderRadius: BorderRadius.only(
              //           bottomRight: Radius.circular(25.0),
              //           bottomLeft: Radius.circular(25.0),
              //         ),
              //         boxShadow: [
              //           BoxShadow(
              //             color: Color(0xfff0f0f0),
              //             offset: Offset(0, 3),
              //             blurRadius: 1.0,
              //             spreadRadius: 0.0,
              //           ),
              //         ],
              //       ),
              //       child: Padding(
              //         padding: const EdgeInsets.only(left: 15.0, right: 15,top: 15),
              //         child: Container(
              //           child: Row(
              //             mainAxisAlignment: MainAxisAlignment.start,
              //             crossAxisAlignment: CrossAxisAlignment.center,
              //             children: [
              //               InkWell(
              //               onTap: () => _showBackPressedDialogue(
              //             'your_registration_not_setup_yet'.tr),
              //                   child: Image.asset("assets/image/11.png",width: 20,height: 20,)),
              //               SizedBox(width: 10,),
              //               Text(
              //                 'Registration'.tr,
              //                 style: TextStyle(
              //                     fontWeight: FontWeight.w600, color: Colors.black, fontSize: 16),
              //               ),
              //
              //             ],
              //           ),
              //         ),
              //       ),
              //     )),
              //   ),
              // ),
              // appBar: CustomAppBarWidget(
              //     title: 'restaurant_application'.tr,
              //     onBackPressed: () => _showBackPressedDialogue(
              //         'your_registration_not_setup_yet'.tr)),
              body: Stack(
                children: [
                  SizedBox(
                    width: context.width,
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: 45,
                          ),
                          Container(
                            margin: EdgeInsets.only(bottom: 10),
                            color: Color(0xfffafae8),
                            child: Padding(
                              padding: const EdgeInsets.only(
                                  left: 15, right: 15, top: 55),
                              child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Row(
                                          children: [
                                            Container(
                                              width: 25,
                                              height: 25,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(50),
                                                color: authController
                                                            .storeStatus ==
                                                        0.4
                                                    ? Color(0xff0f6b1f)
                                                    : Color(0xff464646),
                                              ),
                                              child: Center(
                                                child: Text(
                                                  '1',
                                                  style: robotoRegular.copyWith(
                                                      fontSize: Dimensions
                                                          .fontSizeSmall,
                                                      color: Colors.white),
                                                ),
                                              ),
                                            ),
                                            SizedBox(
                                              width: 5,
                                            ),
                                            Text(
                                              'Kitchen Detail',
                                              style: robotoRegular.copyWith(
                                                fontSize:
                                                    Dimensions.fontSizeSmall,
                                                color: authController
                                                            .storeStatus ==
                                                        0.4
                                                    ? Color(0xff0f6b1f)
                                                    : Color(0xff464646),
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(
                                          width: 15,
                                        ),
                                        Container(
                                          height: 2,
                                          width: 10,
                                          color: Color(0xffbdc7bd),
                                        ),
                                        SizedBox(
                                          width: 15,
                                        ),
                                        Row(
                                          children: [
                                            Container(
                                              width: 25,
                                              height: 25,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(50),
                                                color: authController
                                                            .storeStatus ==
                                                        0.4
                                                    ? Color(0xff464646)
                                                    : Color(0xff0f6b1f),
                                              ),
                                              child: Center(
                                                child: Text(
                                                  '2'.tr,
                                                  style: robotoRegular.copyWith(
                                                      fontSize: Dimensions
                                                          .fontSizeSmall,
                                                      color: Colors.white),
                                                ),
                                              ),
                                            ),
                                            SizedBox(
                                              width: 5,
                                            ),
                                            Text(
                                              'Documant Details',
                                              style: robotoRegular.copyWith(
                                                fontSize:
                                                    Dimensions.fontSizeSmall,
                                                color: authController
                                                            .storeStatus ==
                                                        0.4
                                                    ? Color(0xff464646)
                                                    : Color(0xff0f6b1f),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    const SizedBox(
                                        height: Dimensions.paddingSizeSmall),
                                    LinearProgressIndicator(
                                      borderRadius: BorderRadius.circular(3),
                                      backgroundColor: Colors.transparent,
                                      minHeight: 4,
                                      color: Color(0xff0f6b1f),
                                      value: authController.storeStatus,
                                    ),
                                  ]),
                            ),
                          ),
                          Expanded(
                            child: SingleChildScrollView(
                              controller: _scrollController,
                              padding: const EdgeInsets.symmetric(
                                  vertical: Dimensions.paddingSizeSmall,
                                  horizontal: Dimensions.paddingSizeDefault),
                              child: SizedBox(
                                width: Dimensions.webMaxWidth,
                                child: Column(children: [
                                  Visibility(
                                    visible: authController.storeStatus == 0.4,
                                    child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          SizedBox(
                                            height: 15,
                                          ),
                                          Text(
                                            "Kitchen Details",
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600),
                                          ),
                                          SizedBox(
                                            height: 10,
                                          ),

                                          Container(
                                            padding: EdgeInsets.all(15),
                                            width: double.infinity,
                                            decoration: BoxDecoration(
                                                color: Color(0xfffdede9),
                                                borderRadius:
                                                    BorderRadius.circular(25)),
                                            child: RichText(
                                              text: TextSpan(
                                                children: <TextSpan>[
                                                  TextSpan(
                                                    text: 'NOTE: ',
                                                    style: robotoBold.copyWith(
                                                        fontSize: 13,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        color:
                                                            Color(0xffff3131)),
                                                  ),
                                                  TextSpan(
                                                    text:
                                                        'Please Provide a valid mobile number. This number will be registered to send all important communications from eat.',
                                                    style: robotoBold.copyWith(
                                                        fontSize: 13,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        color: Colors.black),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 15,
                                          ),

                                          Row(children: [
                                            Expanded(
                                                flex: 4,
                                                child: Align(
                                                    alignment: Alignment.center,
                                                    child: Stack(children: [
                                                      Padding(
                                                        padding: const EdgeInsets
                                                            .all(Dimensions
                                                                .paddingSizeExtraSmall),
                                                        child: ClipRRect(
                                                          borderRadius: BorderRadius
                                                              .circular(Dimensions
                                                                  .radiusSmall),
                                                          child: authController
                                                                      .pickedLogo !=
                                                                  null
                                                              ? GetPlatform
                                                                      .isWeb
                                                                  ? Image
                                                                      .network(
                                                                      authController
                                                                          .pickedLogo!
                                                                          .path,
                                                                      width:
                                                                          150,
                                                                      height:
                                                                          120,
                                                                      fit: BoxFit
                                                                          .cover,
                                                                    )
                                                                  : Image.file(
                                                                      File(authController
                                                                          .pickedLogo!
                                                                          .path),
                                                                      width:
                                                                          150,
                                                                      height:
                                                                          120,
                                                                      fit: BoxFit
                                                                          .cover,
                                                                    )
                                                              : SizedBox(
                                                                  width: 150,
                                                                  height: 120,
                                                                  child: Column(
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .center,
                                                                      children: [
                                                                        Icon(
                                                                            Icons
                                                                                .camera_alt,
                                                                            size:
                                                                                38,
                                                                            color:
                                                                                Theme.of(context).disabledColor),
                                                                        const SizedBox(
                                                                            height:
                                                                                Dimensions.paddingSizeSmall),
                                                                        Text(
                                                                          'select_restaurant_logo'
                                                                              .tr,
                                                                          style:
                                                                              robotoMedium.copyWith(color: Theme.of(context).disabledColor),
                                                                          textAlign:
                                                                              TextAlign.center,
                                                                        ),
                                                                      ]),
                                                                ),
                                                        ),
                                                      ),
                                                      Positioned(
                                                        bottom: 0,
                                                        right: 0,
                                                        top: 0,
                                                        left: 0,
                                                        child: InkWell(
                                                          onTap: () =>
                                                              authController
                                                                  .pickImageForRegistration(
                                                                      true,
                                                                      false),
                                                          child: DottedBorder(
                                                            // color: Theme.of(
                                                            //         context)
                                                            //     .primaryColor,
                                                            // strokeWidth: 1,
                                                            // strokeCap:
                                                            //     StrokeCap.butt,
                                                            // dashPattern: const [
                                                            //   5,
                                                            //   5
                                                            // ],
                                                            // padding:
                                                            //     const EdgeInsets
                                                            //         .all(0),
                                                            // borderType:
                                                            //     BorderType
                                                            //         .RRect,
                                                            // radius: const Radius
                                                            //     .circular(
                                                            //     Dimensions
                                                            //         .radiusDefault),
                                                            child: Center(
                                                              child: Visibility(
                                                                visible:
                                                                    authController
                                                                            .pickedLogo !=
                                                                        null,
                                                                child:
                                                                    Container(
                                                                  padding:
                                                                      const EdgeInsets
                                                                          .all(
                                                                          25),
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    border: Border.all(
                                                                        width:
                                                                            2,
                                                                        color: Colors
                                                                            .white),
                                                                    shape: BoxShape
                                                                        .circle,
                                                                  ),
                                                                  child: const Icon(
                                                                      Icons
                                                                          .camera_alt,
                                                                      color: Colors
                                                                          .white),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ]))),
                                            const SizedBox(
                                                width: Dimensions
                                                    .paddingSizeSmall),
                                            Expanded(
                                                flex: 6,
                                                child: Stack(children: [
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            5.0),
                                                    child: ClipRRect(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              Dimensions
                                                                  .radiusSmall),
                                                      child: authController
                                                                  .pickedCover !=
                                                              null
                                                          ? GetPlatform.isWeb
                                                              ? Image.network(
                                                                  authController
                                                                      .pickedCover!
                                                                      .path,
                                                                  width: context
                                                                      .width,
                                                                  height: 120,
                                                                  fit: BoxFit
                                                                      .cover,
                                                                )
                                                              : Image.file(
                                                                  File(authController
                                                                      .pickedCover!
                                                                      .path),
                                                                  width: context
                                                                      .width,
                                                                  height: 120,
                                                                  fit: BoxFit
                                                                      .cover,
                                                                )
                                                          : SizedBox(
                                                              width:
                                                                  context.width,
                                                              height: 120,
                                                              child: Column(
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .center,
                                                                  children: [
                                                                    Icon(
                                                                        Icons
                                                                            .camera_alt,
                                                                        size:
                                                                            38,
                                                                        color: Theme.of(context)
                                                                            .disabledColor),
                                                                    const SizedBox(
                                                                        height:
                                                                            Dimensions.paddingSizeSmall),
                                                                    Text(
                                                                      'select_restaurant_cover_photo'
                                                                          .tr,
                                                                      style: robotoMedium.copyWith(
                                                                          color:
                                                                              Theme.of(context).disabledColor),
                                                                      textAlign:
                                                                          TextAlign
                                                                              .center,
                                                                    ),
                                                                  ]),
                                                            ),
                                                    ),
                                                  ),
                                                  Positioned(
                                                    bottom: 0,
                                                    right: 0,
                                                    top: 0,
                                                    left: 0,
                                                    child: InkWell(
                                                      onTap: () => authController
                                                          .pickImageForRegistration(
                                                              false, false),
                                                      child: DottedBorder(
                                                        // color: Theme.of(context)
                                                        //     .primaryColor,
                                                        // strokeWidth: 1,
                                                        // strokeCap:
                                                        //     StrokeCap.butt,
                                                        // dashPattern: const [
                                                        //   5,
                                                        //   5
                                                        // ],
                                                        // padding:
                                                        //     const EdgeInsets
                                                        //         .all(0),
                                                        // borderType:
                                                        //     BorderType.RRect,
                                                        // radius: const Radius
                                                        //     .circular(Dimensions
                                                        //         .radiusDefault),
                                                        child: Center(
                                                          child: Visibility(
                                                            visible: authController
                                                                    .pickedCover !=
                                                                null,
                                                            child: Container(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .all(25),
                                                              decoration:
                                                                  BoxDecoration(
                                                                border: Border.all(
                                                                    width: 3,
                                                                    color: Colors
                                                                        .white),
                                                                shape: BoxShape
                                                                    .circle,
                                                              ),
                                                              child: const Icon(
                                                                  Icons
                                                                      .camera_alt,
                                                                  color: Colors
                                                                      .white,
                                                                  size: 50),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ])),
                                          ]),
                                          const SizedBox(
                                              height: Dimensions
                                                  .paddingSizeExtraLarge),

                                          ListView.builder(
                                            itemCount: _languageList!.length,
                                            shrinkWrap: true,
                                            physics:
                                                const NeverScrollableScrollPhysics(),
                                            itemBuilder: (context, index) {
                                              return Padding(
                                                padding: const EdgeInsets.only(
                                                    bottom: Dimensions
                                                        .paddingSizeExtraLarge),
                                                child: CustomTextFieldWidget(
                                                  hintText:
                                                      '${'restaurant_name'.tr} ',
                                                  controller:
                                                      _nameController[index],
                                                  focusNode: _nameFocus[index],
                                                  nextFocus: index !=
                                                          _languageList.length -
                                                              1
                                                      ? _nameFocus[index + 1]
                                                      : _addressFocus[0],
                                                  inputType: TextInputType.name,
                                                  capitalization:
                                                      TextCapitalization.words,
                                                ),
                                              );
                                            },
                                          ),
                                          locationController.zoneList != null
                                              ? const SelectLocationViewWidget(
                                                  fromView: true)
                                              : const Center(
                                                  child:
                                                      CircularProgressIndicator()),
                                          const SizedBox(
                                              height:
                                                  Dimensions.paddingSizeLarge),
                                          ListView.builder(
                                            itemCount: _languageList.length,
                                            shrinkWrap: true,
                                            physics:
                                                const NeverScrollableScrollPhysics(),
                                            itemBuilder: (context, index) {
                                              return Padding(
                                                padding: const EdgeInsets.only(
                                                    bottom: Dimensions
                                                        .paddingSizeExtraLarge),
                                                child: CustomTextFieldWidget(
                                                  hintText:
                                                      '${'restaurant_address'.tr} ',
                                                  controller:
                                                      _addressController[index],
                                                  focusNode:
                                                      _addressFocus[index],
                                                  nextFocus: index !=
                                                          _languageList.length -
                                                              1
                                                      ? _addressFocus[index + 1]
                                                      : _vatFocus,
                                                  inputType: TextInputType.text,
                                                  capitalization:
                                                      TextCapitalization
                                                          .sentences,
                                                  maxLines: 3,
                                                ),
                                              );
                                            },
                                          ),
                                          CustomTextFieldWidget(
                                            hintText: 'vat_tax'.tr,
                                            controller: _vatController,
                                            focusNode: _vatFocus,
                                            inputAction: TextInputAction.done,
                                            inputType: TextInputType.number,
                                            isAmount: true,
                                          ),
                                          const SizedBox(
                                              height: Dimensions
                                                  .paddingSizeExtraLarge),
                                          // Column(children: [
                                          //   Autocomplete<int>(
                                          //     optionsBuilder:
                                          //         (TextEditingValue value) {
                                          //       if (value.text.isEmpty) {
                                          //         return const Iterable<int>.empty();
                                          //       } else {
                                          //         return cuisines.where((cuisine) =>
                                          //             restaurantController
                                          //                 .cuisineModel!
                                          //                 .cuisines![cuisine]
                                          //                 .name!
                                          //                 .toLowerCase()
                                          //                 .contains(value.text
                                          //                     .toLowerCase()));
                                          //       }
                                          //     },
                                          //     fieldViewBuilder: (context, controller,
                                          //         node, onComplete) {
                                          //       _c = controller;
                                          //       return Container(
                                          //         height: 50,
                                          //         decoration: BoxDecoration(
                                          //           color:
                                          //               Theme.of(context).cardColor,
                                          //           borderRadius:
                                          //               BorderRadius.circular(
                                          //                   Dimensions.radiusSmall),
                                          //         ),
                                          //         child: TextField(
                                          //           controller: controller,
                                          //           focusNode: node,
                                          //           textInputAction:
                                          //               TextInputAction.done,
                                          //           onEditingComplete: () {
                                          //             onComplete();
                                          //             controller.text = '';
                                          //           },
                                          //           decoration: InputDecoration(
                                          //             hintText: 'cuisines'.tr,
                                          //             enabledBorder:
                                          //                 OutlineInputBorder(
                                          //               borderRadius:
                                          //                   BorderRadius.circular(
                                          //                       Dimensions
                                          //                           .radiusDefault),
                                          //               borderSide: BorderSide(
                                          //                   style: BorderStyle.solid,
                                          //                   width: 0.3,
                                          //                   color: Theme.of(context)
                                          //                       .primaryColor),
                                          //             ),
                                          //             focusedBorder:
                                          //                 OutlineInputBorder(
                                          //               borderRadius:
                                          //                   BorderRadius.circular(
                                          //                       Dimensions
                                          //                           .radiusDefault),
                                          //               borderSide: BorderSide(
                                          //                   style: BorderStyle.solid,
                                          //                   width: 1,
                                          //                   color: Theme.of(context)
                                          //                       .primaryColor),
                                          //             ),
                                          //             border: OutlineInputBorder(
                                          //               borderRadius:
                                          //                   BorderRadius.circular(
                                          //                       Dimensions
                                          //                           .radiusDefault),
                                          //               borderSide: BorderSide(
                                          //                   style: BorderStyle.solid,
                                          //                   width: 0.3,
                                          //                   color: Theme.of(context)
                                          //                       .primaryColor),
                                          //             ),
                                          //           ),
                                          //         ),
                                          //       );
                                          //     },
                                          //     optionsViewBuilder: (context,
                                          //         Function(int i) onSelected, data) {
                                          //       return Align(
                                          //         alignment: Alignment.topLeft,
                                          //         child: ConstrainedBox(
                                          //           constraints: BoxConstraints(
                                          //               maxWidth:
                                          //                   context.width * 0.4),
                                          //           child: ListView.builder(
                                          //             itemCount: data.length,
                                          //             padding: EdgeInsets.zero,
                                          //             shrinkWrap: true,
                                          //             itemBuilder: (context, index) =>
                                          //                 Material(
                                          //               child: InkWell(
                                          //                 onTap: () => onSelected(
                                          //                     data.elementAt(index)),
                                          //                 child: Container(
                                          //                   decoration: BoxDecoration(
                                          //                       color:
                                          //                           Theme.of(context)
                                          //                               .cardColor),
                                          //                   padding: const EdgeInsets
                                          //                       .symmetric(
                                          //                       vertical: Dimensions
                                          //                           .paddingSizeSmall,
                                          //                       horizontal: Dimensions
                                          //                           .paddingSizeExtraSmall),
                                          //                   child: Text(
                                          //                       restaurantController
                                          //                               .cuisineModel!
                                          //                               .cuisines![data
                                          //                                   .elementAt(
                                          //                                       index)]
                                          //                               .name ??
                                          //                           ''),
                                          //                 ),
                                          //               ),
                                          //             ),
                                          //           ),
                                          //         ),
                                          //       );
                                          //     },
                                          //     displayStringForOption: (value) =>
                                          //         restaurantController.cuisineModel!
                                          //             .cuisines![value].name!,
                                          //     onSelected: (int value) {
                                          //       _c.text = '';
                                          //       restaurantController
                                          //           .setSelectedCuisineIndex(
                                          //               value, true);
                                          //     },
                                          //   ),
                                          //   SizedBox(
                                          //       height: restaurantController
                                          //               .selectedCuisines!.isNotEmpty
                                          //           ? Dimensions.paddingSizeSmall
                                          //           : 0),
                                          //   SizedBox(
                                          //     height: restaurantController
                                          //             .selectedCuisines!.isNotEmpty
                                          //         ? 40
                                          //         : 0,
                                          //     child: ListView.builder(
                                          //       itemCount: restaurantController
                                          //           .selectedCuisines!.length,
                                          //       scrollDirection: Axis.horizontal,
                                          //       itemBuilder: (context, index) {
                                          //         return Container(
                                          //           padding: const EdgeInsets.only(
                                          //               left: Dimensions
                                          //                   .paddingSizeExtraSmall),
                                          //           margin: const EdgeInsets.only(
                                          //               right: Dimensions
                                          //                   .paddingSizeSmall),
                                          //           decoration: BoxDecoration(
                                          //             color: Theme.of(context)
                                          //                 .primaryColor,
                                          //             borderRadius:
                                          //                 BorderRadius.circular(
                                          //                     Dimensions.radiusSmall),
                                          //           ),
                                          //           child: Row(children: [
                                          //             Text(
                                          //               restaurantController
                                          //                   .cuisineModel!
                                          //                   .cuisines![
                                          //                       restaurantController
                                          //                               .selectedCuisines![
                                          //                           index]]
                                          //                   .name!,
                                          //               style: robotoRegular.copyWith(
                                          //                   color: Theme.of(context)
                                          //                       .cardColor),
                                          //             ),
                                          //             InkWell(
                                          //               onTap: () =>
                                          //                   restaurantController
                                          //                       .removeCuisine(index),
                                          //               child: Padding(
                                          //                 padding: const EdgeInsets
                                          //                     .all(Dimensions
                                          //                         .paddingSizeExtraSmall),
                                          //                 child: Icon(Icons.close,
                                          //                     size: 15,
                                          //                     color: Theme.of(context)
                                          //                         .cardColor),
                                          //               ),
                                          //             ),
                                          //           ]),
                                          //         );
                                          //       },
                                          //     ),
                                          //   ),
                                          // ]),
                                          // const SizedBox(
                                          //     height: Dimensions.paddingSizeLarge),
                                          // InkWell(
                                          //   onTap: () {
                                          //     Get.dialog(
                                          //         const CustomTimePickerWidget());
                                          //   },
                                          //   child: Container(
                                          //     height: 50,
                                          //     decoration: BoxDecoration(
                                          //       color: Theme.of(context).cardColor,
                                          //       borderRadius: BorderRadius.circular(
                                          //           Dimensions.radiusDefault),
                                          //       border: Border.all(
                                          //           color: Theme.of(context)
                                          //               .primaryColor,
                                          //           width: 0.5),
                                          //     ),
                                          //     padding: const EdgeInsets.symmetric(
                                          //         horizontal:
                                          //             Dimensions.paddingSizeLarge),
                                          //     child: Row(children: [
                                          //       Expanded(
                                          //           child: Text(
                                          //         '${authController.storeMinTime} : ${authController.storeMaxTime} ${authController.storeTimeUnit}',
                                          //         style: robotoMedium,
                                          //       )),
                                          //       Icon(Icons.access_time_filled,
                                          //           color: Theme.of(context)
                                          //               .primaryColor),
                                          //     ]),
                                          //   ),
                                          // ),
                                        ]),
                                  ),
                                  Visibility(
                                    visible: authController.storeStatus != 0.4,
                                    child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          SizedBox(
                                            height: 15,
                                          ),
                                          Text(
                                            "Document Details",
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600),
                                          ),
                                          SizedBox(
                                            height: 10,
                                          ),
                                          Container(
                                            padding: EdgeInsets.all(15),
                                            width: double.infinity,
                                            decoration: BoxDecoration(
                                                color: Color(0xfffdede9),
                                                borderRadius:
                                                    BorderRadius.circular(25)),
                                            child: RichText(
                                              text: TextSpan(
                                                children: <TextSpan>[
                                                  TextSpan(
                                                    text: 'NOTE: ',
                                                    style: robotoBold.copyWith(
                                                        fontSize: 13,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        color:
                                                            Color(0xffff3131)),
                                                  ),
                                                  TextSpan(
                                                    text:
                                                        'As per government guidelines, food business cannot operate and receive online orders based on a fSSAi application starting 1 st July 2021. if you have applied for a fSSAi license or registration, please submit your DOCUMENTS',
                                                    style: robotoBold.copyWith(
                                                        fontSize: 13,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        color: Colors.black),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 15,
                                          ),
                                          Row(children: [
                                            Expanded(
                                                child: CustomTextFieldWidget(
                                              hintText: 'first_name'.tr,
                                              controller: _fNameController,
                                              focusNode: _fNameFocus,
                                              nextFocus: _lNameFocus,
                                              inputType: TextInputType.name,
                                              capitalization:
                                                  TextCapitalization.words,
                                            )),
                                            const SizedBox(
                                                width: Dimensions
                                                    .paddingSizeSmall),
                                            Expanded(
                                                child: CustomTextFieldWidget(
                                              hintText: 'last_name'.tr,
                                              controller: _lNameController,
                                              focusNode: _lNameFocus,
                                              nextFocus: _phoneFocus,
                                              inputType: TextInputType.name,
                                              capitalization:
                                                  TextCapitalization.words,
                                            )),
                                          ]),
                                          const SizedBox(
                                              height: Dimensions
                                                  .paddingSizeExtraLarge),
                                          CustomTextFieldWidget(
                                            hintText:
                                                ResponsiveHelper.isDesktop(
                                                        context)
                                                    ? 'phone'.tr
                                                    : 'enter_phone_number'.tr,
                                            controller: _phoneController,
                                            focusNode: _phoneFocus,
                                            nextFocus: _emailFocus,
                                            inputType: TextInputType.phone,
                                            isPhone: true,
                                            showTitle:
                                                ResponsiveHelper.isDesktop(
                                                    context),
                                            onCountryChanged:
                                                (CountryCode countryCode) {
                                              _countryDialCode =
                                                  countryCode.dialCode;
                                            },
                                            countryDialCode: _countryDialCode != null
                                                ? CountryCode.fromCountryCode(
                                                        Get.find<
                                                                SplashController>()
                                                            .configModel!
                                                            .country!)
                                                    .code
                                                : Get.find<
                                                        LocalizationController>()
                                                    .locale
                                                    .countryCode,
                                          ),
                                          const SizedBox(
                                              height: Dimensions
                                                  .paddingSizeExtraLarge),
                                          CustomTextFieldWidget(
                                            hintText: 'email'.tr,
                                            controller: _emailController,
                                            focusNode: _emailFocus,
                                            nextFocus: _aadharFocus,
                                            inputType:
                                                TextInputType.emailAddress,
                                          ),
                                          const SizedBox(
                                              height: Dimensions
                                                  .paddingSizeExtraLarge),
                                          CustomTextFieldWidget(
                                            hintText: 'Enter aadhar number'.tr,
                                            controller: _aadharController,
                                            focusNode: _aadharFocus,
                                            nextFocus: _panFocus,
                                            inputType:
                                                TextInputType.emailAddress,
                                          ),
                                          const SizedBox(
                                              height: Dimensions
                                                  .paddingSizeExtraLarge),
                                          CustomTextFieldWidget(
                                            hintText: 'Enter pan number'.tr,
                                            controller: _pancontroller,
                                            focusNode: _panFocus,
                                            nextFocus: _fSSAiFocus,
                                            inputType:
                                                TextInputType.emailAddress,
                                          ),
                                          const SizedBox(
                                              height: Dimensions
                                                  .paddingSizeExtraLarge),
                                          CustomTextFieldWidget(
                                            hintText: 'Enter fSSAi number'.tr,
                                            controller: _fSSAiController,
                                            focusNode: _fSSAiFocus,
                                            nextFocus: _passwordFocus,
                                            inputType:
                                                TextInputType.emailAddress,
                                          ),
                                          const SizedBox(
                                              height: Dimensions
                                                  .paddingSizeExtraLarge),
                                          CustomTextFieldWidget(
                                            hintText: 'password'.tr,
                                            controller: _passwordController,
                                            focusNode: _passwordFocus,
                                            nextFocus: _confirmPasswordFocus,
                                            inputType:
                                                TextInputType.visiblePassword,
                                            isPassword: true,
                                            onChanged: (value) {
                                              if (value != null &&
                                                  value.isNotEmpty) {
                                                if (!authController
                                                    .showPassView) {
                                                  authController.showHidePass();
                                                }
                                                authController
                                                    .validPassCheck(value);
                                              } else {
                                                if (authController
                                                    .showPassView) {
                                                  authController.showHidePass();
                                                }
                                              }
                                            },
                                          ),
                                          authController.showPassView
                                              ? const PassViewWidget()
                                              : const SizedBox(),
                                          const SizedBox(
                                              height: Dimensions
                                                  .paddingSizeExtraLarge),
                                          CustomTextFieldWidget(
                                            hintText: 'confirm_password'.tr,
                                            controller:
                                                _confirmPasswordController,
                                            focusNode: _confirmPasswordFocus,
                                            inputType:
                                                TextInputType.visiblePassword,
                                            isPassword: true,
                                            // nextFocus: authController.focusList[0],
                                          ),
                                          const SizedBox(
                                              height: Dimensions
                                                  .paddingSizeExtraLarge),
                                          AdditionalDataSectionWidget(
                                              authController: authController,
                                              scrollController:
                                                  _scrollController),
                                        ]),
                                  ),
                                ]),
                              ),
                            ),
                          ),
                          !authController.isLoading
                              ? CustomButtonWidget(
                                  radius: 10,
                                  margin: EdgeInsets.all(
                                      (ResponsiveHelper.isDesktop(context) ||
                                              ResponsiveHelper.isWeb())
                                          ? 0
                                          : Dimensions.paddingSizeSmall),
                                  buttonText: authController.storeStatus ==
                                              0.4 &&
                                          !ResponsiveHelper.isDesktop(context)
                                      ? 'next'.tr
                                      : 'submit'.tr,
                                  onPressed: () {
                                    bool defaultNameNull = false;
                                    bool defaultAddressNull = false;
                                    bool customFieldEmpty = false;

                                    for (int index = 0;
                                        index < _languageList.length;
                                        index++) {
                                      if (_languageList[index].key == 'en') {
                                        if (_nameController[index]
                                            .text
                                            .trim()
                                            .isEmpty) {
                                          defaultNameNull = true;
                                        }
                                        if (_addressController[index]
                                            .text
                                            .trim()
                                            .isEmpty) {
                                          defaultAddressNull = true;
                                        }
                                        break;
                                      }
                                    }

                                    Map<String, dynamic> additionalData = {};
                                    List<FilePickerResult> additionalDocuments =
                                        [];
                                    List<String> additionalDocumentsInputType =
                                        [];

                                    if (authController.storeStatus != 0.4) {
                                      for (Data data
                                          in authController.dataList!) {
                                        bool isTextField =
                                            data.fieldType == 'text' ||
                                                data.fieldType == 'number' ||
                                                data.fieldType == 'email' ||
                                                data.fieldType == 'phone';
                                        bool isDate = data.fieldType == 'date';
                                        bool isCheckBox =
                                            data.fieldType == 'check_box';
                                        bool isFile = data.fieldType == 'file';
                                        int index = authController.dataList!
                                            .indexOf(data);
                                        bool isRequired = data.isRequired == 1;

                                        if (isTextField) {
                                          if (authController
                                                  .additionalList![index]
                                                  .text !=
                                              '') {
                                            additionalData.addAll({
                                              data.inputData!: authController
                                                  .additionalList![index].text
                                            });
                                          } else {
                                            if (isRequired) {
                                              customFieldEmpty = true;
                                              showCustomSnackBar(
                                                  '${data.placeholderData} ${'can_not_be_empty'.tr}');
                                              break;
                                            }
                                          }
                                        } else if (isDate) {
                                          if (authController
                                                  .additionalList![index] !=
                                              null) {
                                            additionalData.addAll({
                                              data.inputData!: authController
                                                  .additionalList![index]
                                            });
                                          } else {
                                            if (isRequired) {
                                              customFieldEmpty = true;
                                              showCustomSnackBar(
                                                  '${data.placeholderData} ${'can_not_be_empty'.tr}');
                                              break;
                                            }
                                          }
                                        } else if (isCheckBox) {
                                          List<String> checkData = [];
                                          bool noNeedToGoElse = false;
                                          for (var e in authController
                                              .additionalList![index]) {
                                            if (e != 0) {
                                              checkData.add(e);
                                              customFieldEmpty = false;
                                              noNeedToGoElse = true;
                                            } else if (!noNeedToGoElse) {
                                              customFieldEmpty = true;
                                            }
                                          }
                                          if (customFieldEmpty && isRequired) {
                                            showCustomSnackBar(
                                                '${'please_set_data_in'.tr} ${authController.dataList![index].inputData!.replaceAll('_', ' ')} ${'field'.tr}');
                                            break;
                                          } else {
                                            additionalData.addAll(
                                                {data.inputData!: checkData});
                                          }
                                        } else if (isFile) {
                                          if (authController
                                                      .additionalList![index]
                                                      .length ==
                                                  0 &&
                                              isRequired) {
                                            customFieldEmpty = true;
                                            showCustomSnackBar(
                                                '${'please_add'.tr} ${authController.dataList![index].inputData!.replaceAll('_', ' ')}');
                                            break;
                                          } else {
                                            authController
                                                .additionalList![index]
                                                .forEach((file) {
                                              additionalDocuments.add(file);
                                              additionalDocumentsInputType.add(
                                                  authController
                                                      .dataList![index]
                                                      .inputData!);
                                            });
                                          }
                                        }
                                      }
                                    }

                                    String vat = _vatController.text.trim();
                                    String minTime =
                                        authController.storeMinTime;
                                    String maxTime =
                                        authController.storeMaxTime;
                                    String fName = _fNameController.text.trim();
                                    String lName = _lNameController.text.trim();
                                    String phone = _phoneController.text.trim();
                                    String pan = _pancontroller.text.trim();
                                    String aadhar =
                                        _aadharController.text.trim();
                                    String fSSAi = _fSSAiController.text.trim();
                                    String email = _emailController.text.trim();
                                    String password =
                                        _passwordController.text.trim();
                                    String confirmPassword =
                                        _confirmPasswordController.text.trim();
                                    String phoneWithCountryCode =
                                        _countryDialCode != null
                                            ? _countryDialCode! + phone
                                            : phone;

                                    try {
                                      double.parse(maxTime);
                                      double.parse(minTime);
                                    } on FormatException {
                                      // Ignore format exception
                                    }
                                    if (authController.storeStatus == 0.4) {
                                      if (authController.pickedLogo == null) {
                                        showCustomSnackBar(
                                            'select_restaurant_logo'.tr);
                                      } else if (authController.pickedCover ==
                                          null) {
                                        showCustomSnackBar(
                                            'select_restaurant_cover_photo'.tr);
                                      } else if (defaultNameNull) {
                                        showCustomSnackBar(
                                            'enter_restaurant_name'.tr);
                                      } else if (defaultAddressNull) {
                                        showCustomSnackBar(
                                            'enter_restaurant_address'.tr);
                                      }

                                      // else if (vat.isEmpty) {
                                      //   showCustomSnackBar('enter_vat_amount'.tr);
                                      // }
                                      // else if (minTime.isEmpty) {
                                      //   showCustomSnackBar(
                                      //       'enter_minimum_delivery_time'.tr);
                                      // } else if (maxTime.isEmpty) {
                                      //   showCustomSnackBar(
                                      //       'enter_maximum_delivery_time'.tr);
                                      // } else if (!valid) {
                                      //   showCustomSnackBar(
                                      //       'please_enter_the_max_min_delivery_time'
                                      //           .tr);
                                      // } else if (valid &&
                                      //     double.parse(minTime) >
                                      //         double.parse(maxTime)) {
                                      //   showCustomSnackBar(
                                      //       'maximum_delivery_time_can_not_be_smaller_then_minimum_delivery_time'
                                      //           .tr);
                                      // }
                                      else if (locationController
                                              .restaurantLocation ==
                                          null) {
                                        showCustomSnackBar(
                                            'set_restaurant_location'.tr);
                                      } else {
                                        authController.storeStatusChange(0.8);
                                        firstTime = true;
                                      }
                                    } else {
                                      if (fName.isEmpty) {
                                        showCustomSnackBar(
                                            'enter_your_first_name'.tr);
                                      } else if (lName.isEmpty) {
                                        showCustomSnackBar(
                                            'enter_your_last_name'.tr);
                                      } else if (phone.isEmpty) {
                                        showCustomSnackBar(
                                            'enter_your_phone_number'.tr);
                                      } else if (email.isEmpty) {
                                        showCustomSnackBar(
                                            'enter_your_email_address'.tr);
                                      } else if (!GetUtils.isEmail(email)) {
                                        showCustomSnackBar(
                                            'enter_a_valid_email_address'.tr);
                                      } else if (pan.isEmpty) {
                                        showCustomSnackBar(
                                            'Enter pan Number'.tr);
                                      } else if (!RegExp(
                                              r'^[A-Z]{5}[0-9]{4}[A-Z]$')
                                          .hasMatch(pan)) {
                                        showCustomSnackBar(
                                            'Invalid pan Number'.tr);
                                      } else if (aadhar.isEmpty) {
                                        showCustomSnackBar(
                                            'Enter Aadhaar Number'.tr);
                                      } else if (!RegExp(r'^\d{12}$')
                                          .hasMatch(aadhar)) {
                                        showCustomSnackBar(
                                            'Invalid Aadhaar Number'.tr);
                                      } else if (fSSAi.isEmpty) {
                                        showCustomSnackBar(
                                            'Enter fSSAi Number'.tr);
                                      } else if (!RegExp(r'^\d{14}$')
                                          .hasMatch(fSSAi)) {
                                        showCustomSnackBar(
                                            'Invalid fSSAi Number'.tr);
                                      } else if (password.isEmpty) {
                                        showCustomSnackBar('enter_password'.tr);
                                      } else if (password.length < 6) {
                                        showCustomSnackBar(
                                            'password_should_be'.tr);
                                      } else if (password != confirmPassword) {
                                        showCustomSnackBar(
                                            'confirm_password_does_not_matched'
                                                .tr);
                                      } else if (customFieldEmpty) {
                                        if (kDebugMode) {
                                          print('not provide addition data');
                                        }
                                      } else {
                                        List<Translation> translation = [];
                                        for (int index = 0;
                                            index < _languageList.length;
                                            index++) {
                                          translation.add(Translation(
                                            locale: _languageList[index].key,
                                            key: 'name',
                                            value: _nameController[index]
                                                    .text
                                                    .trim()
                                                    .isNotEmpty
                                                ? _nameController[index]
                                                    .text
                                                    .trim()
                                                : _nameController[0]
                                                    .text
                                                    .trim(),
                                          ));
                                          translation.add(Translation(
                                            locale: _languageList[index].key,
                                            key: 'address',
                                            value: _addressController[index]
                                                    .text
                                                    .trim()
                                                    .isNotEmpty
                                                ? _addressController[index]
                                                    .text
                                                    .trim()
                                                : _addressController[0]
                                                    .text
                                                    .trim(),
                                          ));
                                        }

                                        List<String> cuisines = [];
                                        for (var index in restaurantController
                                            .selectedCuisines!) {
                                          cuisines.add(restaurantController
                                              .cuisineModel!.cuisines![index].id
                                              .toString());
                                        }

                                        Map<String, String> data = {};

                                        data.addAll(RestaurantBodyModel(
                                          deliveryTimeType:
                                              authController.storeTimeUnit,
                                          translation: jsonEncode(translation),
                                          vat: vat,
                                          minDeliveryTime: minTime,
                                          maxDeliveryTime: maxTime,
                                          lat: locationController
                                              .restaurantLocation!.latitude
                                              .toString(),
                                          email: email,
                                          pan: pan,
                                          fssai: fSSAi,
                                          aadhar: aadhar,
                                          lng: locationController
                                              .restaurantLocation!.longitude
                                              .toString(),
                                          fName: fName,
                                          lName: lName,
                                          phone: phoneWithCountryCode,
                                          password: password,
                                          zoneId: locationController
                                              .zoneList![locationController
                                                  .selectedZoneIndex!]
                                              .id
                                              .toString(),
                                          cuisineId: cuisines,
                                        ).toJson());

                                        data.addAll({
                                          'additional_data':
                                              jsonEncode(additionalData),
                                        });

                                        // Get.find<AuthController>().clearPickedImages();

                                        authController.registerRestaurant(
                                            data,
                                            additionalDocuments,
                                            additionalDocumentsInputType);
                                      }
                                    }
                                  },
                                )
                              : const Center(
                                  child: CircularProgressIndicator()),
                        ]),
                  ),
                  Positioned(
                    child: Container(
                      height: 85,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          bottomRight: Radius.circular(25.0),
                          bottomLeft: Radius.circular(25.0),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Color(0xfff0f0f0),
                            offset: Offset(0, 3),
                            blurRadius: 1.0,
                            spreadRadius: 0.0,
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(
                            left: 15.0, right: 15, top: 25),
                        child: Container(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              InkWell(
                                  onTap: () => _showBackPressedDialogue(
                                      'your_registration_not_setup_yet'.tr),
                                  child: Image.asset(
                                    "assets/image/11.png",
                                    width: 20,
                                    height: 20,
                                  )),
                              SizedBox(
                                width: 10,
                              ),
                              Text(
                                'Registration'.tr,
                                style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black,
                                    fontSize: 16),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          );
        });
      });
    });
  }

  void _showBackPressedDialogue(String title) {
    Get.dialog(
        ConfirmationDialogWidget(
          icon: Images.support,
          title: title,
          description: 'are_you_sure_to_go_back'.tr,
          isLogOut: true,
          onYesPressed: () => Get.offAllNamed(RouteHelper.getSignInRoute()),
        ),
        useSafeArea: false);
  }
}
