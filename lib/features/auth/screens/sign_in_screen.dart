import 'package:eat_kitchen/common/widgets/custom_button_widget.dart';
import 'package:eat_kitchen/common/widgets/custom_snackbar_widget.dart';
import 'package:eat_kitchen/common/widgets/custom_text_field_widget.dart';
import 'package:eat_kitchen/features/auth/controllers/auth_controller.dart';
import 'package:eat_kitchen/features/splash/controllers/splash_controller.dart';
import 'package:eat_kitchen/features/profile/controllers/profile_controller.dart';
import 'package:eat_kitchen/helper/route_helper.dart';
import 'package:eat_kitchen/util/dimensions.dart';
import 'package:eat_kitchen/util/images.dart';
import 'package:eat_kitchen/util/styles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../home/screens/partnerwithus.dart';

class SignInScreen extends StatelessWidget {
  SignInScreen({super.key});

  final FocusNode _emailFocus = FocusNode();
  final FocusNode _passwordFocus = FocusNode();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    _emailController.text = Get.find<AuthController>().getUserNumber();
    _passwordController.text = Get.find<AuthController>().getUserPassword();

    return Scaffold(
      body: SafeArea(
          child: Scrollbar(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: GetBuilder<AuthController>(builder: (authController) {
                return Column(children: [
                  Image.asset("assets/image/1.png", width: double.infinity,fit: BoxFit.cover,),
                  Image.asset(Images.logo, width: 290,height: 150,fit: BoxFit.cover,),
                  const SizedBox(height: 30),
                  Text('Login With Email Address'.tr,
                      style: const TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w600,
                fontSize: 19,
                ),),
                  const SizedBox(height: 30),

                  Padding(
                    padding: const EdgeInsets.only(left: 15,right: 15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Text("Email Address", style:
                                        robotoRegular.copyWith(fontSize: 12,color: const Color(0xff2e2e2e),fontWeight: FontWeight.w500)),
                      ),
                      CustomTextFieldWidget(
                        hintText: 'email'.tr,
                        controller: _emailController,
                        focusNode: _emailFocus,
                        nextFocus: _passwordFocus,
                        inputType: TextInputType.emailAddress,
                        prefixIcon: Icons.mail_outline_rounded,
                        divider: true,
                        showBorder: false,
                      ),
                          const SizedBox(height: 20),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Text("Password", style:
                            robotoRegular.copyWith(fontSize: 12,color: const Color(0xff2e2e2e),fontWeight: FontWeight.w500)),
                          ),
                      CustomTextFieldWidget(
                        hintText: 'password'.tr,
                        controller: _passwordController,
                        focusNode: _passwordFocus,
                        inputAction: TextInputAction.done,
                        inputType: TextInputType.visiblePassword,
                        prefixIcon: Icons.lock,
                        isPassword: true,
                        showBorder: false,
                        onSubmit: (text) =>
                            GetPlatform.isWeb ? _login(authController) : null,
                      ),
                    ]),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                    // Expanded(
                    //   child: ListTile(
                    //     onTap: () => authController.toggleRememberMe(),
                    //     leading: Checkbox(
                    //       activeColor: Theme.of(context).primaryColor,
                    //       value: authController.isActiveRememberMe,
                    //       onChanged: (bool? isChecked) =>
                    //           authController.toggleRememberMe(),
                    //     ),
                    //     title: Text('remember_me'.tr),
                    //     contentPadding: EdgeInsets.zero,
                    //     dense: true,
                    //     horizontalTitleGap: 0,
                    //   ),
                    // ),
                    TextButton(
                      onPressed: () =>
                          Get.toNamed(RouteHelper.getForgotPassRoute()),
                      child: Text('${'forgot_password'.tr}?',style: const TextStyle(color: Color(0xff888888),fontSize: 13),),
                    ),
                  ]),
                  const SizedBox(height: 50),
                  !authController.isLoading
                      ? Padding(
                        padding: const EdgeInsets.only(left: 15,right: 15),
                        child: CustomButtonWidget(
                            radius: 13,
                            buttonText: 'Login'.tr,
                            onPressed: () => _login(authController),
                          ),
                      )
                      : const Center(child: CircularProgressIndicator()),
                  SizedBox(
                      height: Get.find<SplashController>()
                              .configModel!
                              .toggleRestaurantRegistration!
                          ? Dimensions.paddingSizeSmall
                          : 0),
                  Get.find<SplashController>()
                          .configModel!
                          .toggleRestaurantRegistration!
                      ? TextButton(
                          style: TextButton.styleFrom(
                            minimumSize: const Size(1, 40),
                          ),
                           onPressed: (){
                             Navigator.push(
                                 context, MaterialPageRoute(builder: (context) => PartnerWithUs()));
                           },
                          // onPressed: () async {
                          //   Get.toNamed(
                          //       RouteHelper.getRestaurantRegistrationRoute());
                          // },
                          child: RichText(
                              text: TextSpan(children: [
                            TextSpan(
                                text: '${"Don't have an account".tr} ',
                                style: robotoRegular.copyWith(
                                  fontSize: 12,
                                    color: Theme.of(context).disabledColor)),
                            TextSpan(
                                text: 'Register Here'.tr,
                                style: robotoMedium.copyWith(
                                    fontSize: 12,
                                    color: Theme.of(context).primaryColor)),
                          ])),
                        )
                      : const SizedBox(),
                ]);
              }),
            ),
          )),
    );
  }

  void _login(AuthController authController) async {
    String email = _emailController.text.trim();
    String password = _passwordController.text.trim();

    if (email.isEmpty) {
      showCustomSnackBar('enter_email_address'.tr);
    } else if (!GetUtils.isEmail(email)) {
      showCustomSnackBar('enter_a_valid_email_address'.tr);
    } else if (password.isEmpty) {
      showCustomSnackBar('enter_password'.tr);
    } else if (password.length < 6) {
      showCustomSnackBar('password_should_be'.tr);
    } else {
      authController.login(email, password).then((status) async {
        if (status != null) {
          if (status.isSuccess) {
            if (authController.isActiveRememberMe) {
              authController.saveUserCredentials(email, password);
            } else {
              authController.clearUserCredentials();
            }
            await Get.find<ProfileController>().getProfile();
            Get.offAllNamed(RouteHelper.getInitialRoute());
          } else {
            if (status.message != 'no') {
              showCustomSnackBar(status.message);
            }
          }
        }
      });
    }
  }
}
