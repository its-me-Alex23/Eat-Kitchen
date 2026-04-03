// ignore_for_file: avoid_print, sized_box_for_whitespace, avoid_unnecessary_containers

import 'dart:io';
import 'package:eat_kitchen/common/widgets/custom_button_widget.dart';
import 'package:eat_kitchen/common/widgets/custom_image_widget.dart';
import 'package:eat_kitchen/common/widgets/custom_snackbar_widget.dart';
import 'package:eat_kitchen/common/widgets/custom_text_form_field_widget.dart';
import 'package:eat_kitchen/features/splash/controllers/splash_controller.dart';
import 'package:eat_kitchen/features/profile/controllers/profile_controller.dart';
import 'package:eat_kitchen/features/profile/domain/models/profile_model.dart';
import 'package:eat_kitchen/features/profile/widgets/profile_bg_widget.dart';
import 'package:eat_kitchen/util/dimensions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class UpdateProfileScreen extends StatefulWidget {
  const UpdateProfileScreen({super.key});

  @override
  State<UpdateProfileScreen> createState() => _UpdateProfileScreenState();
}

class _UpdateProfileScreenState extends State<UpdateProfileScreen> {
  final FocusNode _firstNameFocus = FocusNode();

  final FocusNode _lastNameFocus = FocusNode();

  final FocusNode _emailFocus = FocusNode();

  final FocusNode _phoneFocus = FocusNode();

  final FocusNode _adharFocus = FocusNode();

  final FocusNode _panFocus = FocusNode();

  final FocusNode _fassiFocus = FocusNode();

  final TextEditingController _firstNameController = TextEditingController();

  final TextEditingController _lastNameController = TextEditingController();

  final TextEditingController _emailController = TextEditingController();

  final TextEditingController _phoneController = TextEditingController();

  final TextEditingController _adharController = TextEditingController();

  final TextEditingController _adharNController = TextEditingController();

  final TextEditingController _panController = TextEditingController();

  final TextEditingController _panNController = TextEditingController();

  final TextEditingController _fassiController = TextEditingController();

  final TextEditingController _fassiNController = TextEditingController();

  XFile? adhar;

  XFile? pan;

  XFile? fassi;

  Future<void> handleAdhar() async {
    adhar = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (adhar != null) {
      // Fetch the file name from the path
      String fileName = adhar!.path.split('/').last;
      print('File Name: $fileName');
      // Set state to trigger UI update if necessary
      setState(() {
        _adharNController.text = fileName;
      });
    }
  }

  Future<void> handlePan() async {
    pan = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pan != null) {
      // Fetch the file name from the path
      String fileName = pan!.path.split('/').last;
      print('File Name: $fileName');
      // Set state to trigger UI update if necessary
      setState(() {
        _panNController.text = fileName;
      });
    }
  }

  bool _validatePAN(String pan) {
    // RegExp panRegex = RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]$');
    // return panRegex.hasMatch(pan);
    String pattern = r'[A-Z]{5}[0-9]{4}[A-Z]{1}';
    RegExp regExp = RegExp(pattern);
    if (pan.length == 10 && regExp.hasMatch(pan)) {
      return false;
    }else {
      return true;
    }
  }

  Future<void> handleFassi() async {
    fassi = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (fassi != null) {
      // Fetch the file name from the path
      String fileName = fassi!.path.split('/').last;
      print('File Name: $fileName');
      // Set state to trigger UI update if necessary
      setState(() {
        _fassiNController.text = fileName;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (Get.find<ProfileController>().profileModel == null) {
      Get.find<ProfileController>().getProfile();
    }
    Get.find<ProfileController>().initData();

    return Scaffold(
      backgroundColor: Theme.of(context).cardColor,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(50.0),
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
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            InkWell(
                              onTap: () {
                                Navigator.pop(context);
                              },
                              child: Image.asset(
                                "assets/image/11.png",
                                height: 25,
                                width: 22,
                              ),
                            ),
                            const SizedBox(width: 15,),
                            const Text(
                              'My Account',
                              style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black,
                                  fontSize: 15),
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
        if (profileController.profileModel != null &&
            _emailController.text.isEmpty) {
          _firstNameController.text =
              profileController.profileModel!.fName ?? '';
          _lastNameController.text =
              profileController.profileModel!.lName ?? '';
          _phoneController.text = profileController.profileModel!.phone ?? '';
          _emailController.text = profileController.profileModel!.email ?? '';
          if(profileController.profileModel!.restaurants!.isNotEmpty){
            _adharController.text = profileController.profileModel!.restaurants?[0].aadhar ?? '';
            _panController.text = profileController.profileModel!.restaurants?[0].pan ?? '';
            _fassiController.text = profileController.profileModel!.restaurants?[0].fassi ?? '';
           }

        }

        return profileController.profileModel != null
            ? ProfileBgWidget(
                backButton: true,
                circularImage: Container(
                  padding: EdgeInsets.all(30),
                  width: double.infinity,
                  decoration:const BoxDecoration(
                    color: Color(0xfffafae8),
                    borderRadius: BorderRadius.only(
                      bottomRight: Radius.circular(30.0),
                    ),
                  ),
                  child: Container(
                    width: 100,height: 100,
                                    child: Center(
                                      child: Stack(
                                        children: [
                                          ClipOval(
                                            child: profileController.pickedFile != null
                                                ? GetPlatform.isWeb
                                                    ? Image.network(profileController.pickedFile!.path,
                                                        width: 100, height: 100, fit: BoxFit.cover)
                                                    : Image.file(
                                                        File(profileController.pickedFile!.path),
                                                        width: 100,
                                                        height: 100,
                                                        fit: BoxFit.cover)
                                                : CustomImageWidget(
                                                    image:
                                                        '${Get.find<SplashController>().configModel!.baseUrls!.vendorImageUrl}/${profileController.profileModel!.image}',
                                                    height: 100,
                                                    width: 100,
                                                    fit: BoxFit.cover,
                                                  ),
                                          ),
                                          Positioned(
                                            bottom: 0,
                                            right: 0,
                                            child: InkWell(
                                              onTap: () => profileController.pickImage(),
                                              child: Row(
                                                children: [
                                                  Container(
                                                    width: 30,
                                                    height: 30,
                                                    decoration: const BoxDecoration(
                                                      boxShadow: [
                                                        BoxShadow(
                                                          color: Color(0xfff0f0f0),
                                                          offset: Offset(0, 2),
                                                          blurRadius: 2.0,
                                                          spreadRadius: 2.0,
                                                        ),
                                                      ],
                                                      color: Colors.white,
                                                      shape: BoxShape.circle,
                                                    ),
                                                    child: Center(child: Image.asset("assets/image/41.png",width: 20,height: 20,fit: BoxFit.cover,)),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                  ),
                ),
                mainWidget: Column(children: [
                  Expanded(
                      child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                    child: Center(
                        child: SizedBox(
                            width: 1170,
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomTextFormFieldWidget(
                                    hintText: 'first_name'.tr,
                                    controller: _firstNameController,
                                    focusNode: _firstNameFocus,
                                    nextFocus: _lastNameFocus,
                                    inputType: TextInputType.name,
                                    capitalization: TextCapitalization.words,
                                  ),
                                  const SizedBox(
                                      height: Dimensions.paddingSizeLarge),
                                  CustomTextFormFieldWidget(
                                    hintText: 'last_name'.tr,
                                    controller: _lastNameController,
                                    focusNode: _lastNameFocus,
                                    nextFocus: _phoneFocus,
                                    inputType: TextInputType.name,
                                    capitalization: TextCapitalization.words,
                                  ),
                                  const SizedBox(
                                      height: Dimensions.paddingSizeLarge),
                                  CustomTextFormFieldWidget(
                                    hintText: 'phone'.tr,
                                    controller: _phoneController,
                                    focusNode: _phoneFocus,
                                    inputType: TextInputType.phone,
                                    inputAction: TextInputAction.done,
                                  ),
                                  const SizedBox(
                                      height: Dimensions.paddingSizeLarge),
                                  CustomTextFormFieldWidget(
                                    hintText: 'email'.tr,
                                    controller: _emailController,
                                    focusNode: _emailFocus,
                                    inputAction: TextInputAction.done,
                                    inputType: TextInputType.emailAddress,
                                    isEnabled: false,
                                  ),
                                  const SizedBox(
                                      height: Dimensions.paddingSizeLarge),
                                  CustomTextFormFieldWidget(
                                    hintText: 'Aadhaar Number'.tr,
                                    controller: _adharController,
                                    focusNode: _adharFocus,
                                    inputAction: TextInputAction.done,
                                    inputType: TextInputType.number,
                                    maxLenth:12,
                                  ),
                                  const SizedBox(
                                      height: Dimensions.paddingSizeLarge),
                                  // CustomTextFormFieldWidget(
                                  //   hintText: 'Aadhar Document'.tr,
                                  //   controller: _adharNController,
                                  //   // focusNode: _fassiFocus,
                                  //   inputAction: TextInputAction.done,
                                  //   inputType: TextInputType.number,
                                  //   readOnly: true,
                                  //   onTap: () {
                                  //     handleAdhar();
                                  //   },
                                  // ),
                                  const Text("Aadhaar Document",
                                    style: TextStyle(
                                      color: Color(0xff2E2E2E),
                                      fontWeight: FontWeight.w500,
                                      fontSize: 12,
                                    ),
                                  ),
                                  const SizedBox(height: 10,),
                                  Container(
                                    width: double.infinity,
                                    padding: EdgeInsets.only(left: 15,right: 6,top: 6,bottom: 6),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                            color: Color(0xffE1E1E1),
                                            width: 1
                                        )
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                          width:220,
                                          child: Text( _adharNController.text.isNotEmpty ? _adharNController.text :  "Aadhaar Document",style: const TextStyle(
                                            color: Color(0xffC7C7C7),
                                            fontSize: 13,
                                            fontWeight: FontWeight.w400,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                            maxLines: 1,),
                                        ),
                                        InkWell(
                                          onTap: ()=> handleAdhar(),
                                          child: Container(
                                              padding: EdgeInsets.only(left: 5,top: 6,bottom: 6,right: 10),
                                              decoration: BoxDecoration(
                                                  color: Color(0xffECECEC),
                                                  borderRadius: BorderRadius.circular(10)
                                              ),
                                              child: Row(
                                                children: [
                                                  Image.asset("assets/image/7.png",width: 23,height: 23,),
                                                  SizedBox(width: 3,),
                                                  const Text("Upload",style: TextStyle(
                                                    color: Colors.green,
                                                    fontSize: 11,
                                                    fontWeight: FontWeight.w500,
                                                  ),),
                                                ],
                                              )),
                                        ),
                                      ],
                                    ),
                                  ),

                                  const SizedBox(
                                      height: Dimensions.paddingSizeLarge),
                                  CustomTextFormFieldWidget(
                                    hintText: 'PAN Number'.tr,
                                    controller: _panController,
                                    focusNode: _panFocus,
                                    inputAction: TextInputAction.done,
                                    inputType: TextInputType.emailAddress,
                                    maxLenth: 10,
                                  ),
                                  const SizedBox(
                                      height: Dimensions.paddingSizeLarge),
                                  // CustomTextFormFieldWidget(
                                  //   hintText: 'Pan Document'.tr,
                                  //   controller: _panNController,
                                  //   // focusNode: _fassiFocus,
                                  //   inputAction: TextInputAction.done,
                                  //   inputType: TextInputType.number,
                                  //   readOnly: true,
                                  //   onTap: () {
                                  //     handlePan();
                                  //   },
                                  // ),

                                  const Text("PAN Document",
                                    style: TextStyle(
                                      color: Color(0xff2E2E2E),
                                      fontWeight: FontWeight.w500,
                                      fontSize: 12,
                                    ),
                                  ),
                                  const SizedBox(height: 10,),
                                  Container(
                                    width: double.infinity,
                                    padding: EdgeInsets.only(left: 15,right: 6,top: 6,bottom: 6),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                            color: Color(0xffE1E1E1),
                                            width: 1
                                        )
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                          width:220,
                                          child: Text( _panNController.text.isNotEmpty ? _panNController.text :  "PAN Document",style: const TextStyle(
                                            color: Color(0xffC7C7C7),
                                            fontSize: 13,
                                            fontWeight: FontWeight.w400,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                            maxLines: 1,),
                                        ),
                                        InkWell(
                                          onTap: ()=> handlePan(),
                                          child: Container(
                                              padding: EdgeInsets.only(left: 5,top: 6,bottom: 6,right: 10),
                                              decoration: BoxDecoration(
                                                  color: Color(0xffECECEC),
                                                  borderRadius: BorderRadius.circular(10)
                                              ),
                                              child: Row(
                                                children: [
                                                  Image.asset("assets/image/7.png",width: 23,height: 23,),
                                                  SizedBox(width: 3,),
                                                  const Text("Upload",style: TextStyle(
                                                    color: Colors.green,
                                                    fontSize: 11,
                                                    fontWeight: FontWeight.w500,
                                                  ),),
                                                ],
                                              )),
                                        ),
                                      ],
                                    ),
                                  ),

                                  const SizedBox(
                                      height: Dimensions.paddingSizeLarge),
                                  CustomTextFormFieldWidget(
                                    hintText: 'FASSI Number'.tr,
                                    controller: _fassiController,
                                    focusNode: _fassiFocus,
                                    inputAction: TextInputAction.done,
                                    inputType: TextInputType.number,
                                    maxLenth: 14,
                                  ),
                                  const SizedBox(
                                      height: Dimensions.paddingSizeLarge),

                                  // CustomTextFormFieldWidget(
                                  //   hintText: 'FASSI Document'.tr,
                                  //   controller: _fassiNController,
                                  //   // focusNode: _fassiFocus,
                                  //   inputAction: TextInputAction.done,
                                  //   inputType: TextInputType.number,
                                  //   readOnly: true,
                                  //   isBorder: true,
                                  //   onTap: () {
                                  //     handleFassi();
                                  //   },
                                  // ),

                                  const Text("FASSI Document",
                                    style: TextStyle(
                                      color: Color(0xff2E2E2E),
                                      fontWeight: FontWeight.w500,
                                      fontSize: 12,
                                    ),
                                  ),
                                  const SizedBox(height: 10,),
                                  Container(
                                    width: double.infinity,
                                    padding: EdgeInsets.only(left: 15,right: 6,top: 6,bottom: 6),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                            color: Color(0xffE1E1E1),
                                            width: 1
                                        )
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                          width:220,
                                          child: Text( _fassiNController.text.isNotEmpty ? _fassiNController.text :  "FASSI Document",style: const TextStyle(
                                            color: Color(0xffC7C7C7),
                                            fontSize: 13,
                                            fontWeight: FontWeight.w400,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          maxLines: 1,),
                                        ),
                                        InkWell(
                                          onTap: ()=> handleFassi(),
                                          child: Container(
                                              padding: EdgeInsets.only(left: 5,top: 6,bottom: 6,right: 10),
                                              decoration: BoxDecoration(
                                                  color: Color(0xffECECEC),
                                                  borderRadius: BorderRadius.circular(10)
                                              ),
                                              child: Row(
                                                children: [
                                                  Image.asset("assets/image/7.png",width: 23,height: 23,),
                                                  SizedBox(width: 3,),
                                                  const Text("Upload",style: TextStyle(
                                                    color: Colors.green,
                                                    fontSize: 11,
                                                    fontWeight: FontWeight.w500,
                                                  ),),
                                                ],
                                              )),
                                        ),
                                      ],
                                    ),
                                  ),
                                ]))),
                  )),
                  !profileController.isLoading
                      ? CustomButtonWidget(
                    radius: 10,
                          fontSize: 13,
                          onPressed: () => _updateProfile(profileController),
                          margin:
                              const EdgeInsets.all(Dimensions.paddingSizeSmall),
                          buttonText: 'update'.tr,
                        )
                      : const Center(child: CircularProgressIndicator()),
                ]),
              )
            : const Center(child: CircularProgressIndicator());
      }),
    );
  }

  void _updateProfile(ProfileController profileController) async {
    String firstName = _firstNameController.text.trim();
    String lastName = _lastNameController.text.trim();
    String email = _emailController.text.trim();
    String aadharN = _adharController.text.trim();
    String panN = _panController.text.trim();
    String fassiN = _fassiController.text.trim();
    String phoneNumber = _phoneController.text.trim();
    // if (profileController.profileModel!.fName == firstName &&
    //     profileController.profileModel!.lName == lastName &&
    //     profileController.profileModel!.phone == phoneNumber &&
    //     profileController.profileModel!.email == _emailController.text &&
    //     profileController.pickedFile == null) {
    //   showCustomSnackBar('change_something_to_update'.tr);
    // } else
      if (firstName.isEmpty) {
      showCustomSnackBar('enter_your_first_name'.tr);
    } else if (lastName.isEmpty) {
      showCustomSnackBar('enter_your_last_name'.tr);
    } else if (email.isEmpty) {
      showCustomSnackBar('enter_email_address'.tr);
    } else if (!GetUtils.isEmail(email)) {
      showCustomSnackBar('enter_a_valid_email_address'.tr);
    } else if (phoneNumber.isEmpty) {
      showCustomSnackBar('enter_phone_number'.tr);
    } else if (phoneNumber.length < 6) {
      showCustomSnackBar('enter_a_valid_phone_number'.tr);
    } else if(aadharN.length < 12) {
        showCustomSnackBar('Enter Valid Aadhaar Number!');
      } else if(_validatePAN(panN)){
        showCustomSnackBar('Enter Valid PAN Number!');
      }  else if(fassiN.length < 14) {
        showCustomSnackBar('Enter Valid FASSI Number!');
      }
      else {
      ProfileModel updatedUser = ProfileModel(
          fName: firstName, lName: lastName, email: email, phone: phoneNumber, aadhar: aadharN, pan: panN, fassi: fassiN);
      bool isSuccess = await profileController.updateUserInfo(
          updatedUser, profileController.getUserToken(),adhar,pan,fassi);
      if (isSuccess) {
        profileController.getProfile();
      }
    }
  }
}
