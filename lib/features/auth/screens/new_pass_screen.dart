import 'package:eat_kitchen/common/widgets/custom_app_bar_widget.dart';
import 'package:eat_kitchen/common/widgets/custom_button_widget.dart';
import 'package:eat_kitchen/common/widgets/custom_snackbar_widget.dart';
import 'package:eat_kitchen/common/widgets/custom_text_field_widget.dart';
import 'package:eat_kitchen/features/auth/controllers/auth_controller.dart';
import 'package:eat_kitchen/features/auth/controllers/forgot_password_controller.dart';
import 'package:eat_kitchen/features/profile/controllers/profile_controller.dart';
import 'package:eat_kitchen/features/profile/domain/models/profile_model.dart';
import 'package:eat_kitchen/helper/route_helper.dart';
import 'package:eat_kitchen/util/images.dart';
import 'package:eat_kitchen/util/styles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NewPassScreen extends StatefulWidget {
  final String? resetToken;
  final String? email;
  final bool fromPasswordChange;
  const NewPassScreen(
      {super.key,
      required this.resetToken,
      required this.email,
      required this.fromPasswordChange});

  @override
  State<NewPassScreen> createState() => _NewPassScreenState();
}

class _NewPassScreenState extends State<NewPassScreen> {
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  final FocusNode _newPasswordFocus = FocusNode();
  final FocusNode _confirmPasswordFocus = FocusNode();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBarWidget(
          title: widget.fromPasswordChange
              ? 'change_password'.tr
              : 'reset_password'.tr),
      body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        child: Column(children: [
                Image.asset(
                  "assets/image/42.png",
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 15,right: 15),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Password',
                        style: robotoRegular.copyWith(
                            fontSize: 13, fontWeight: FontWeight.w500)),
                    const SizedBox(height: 10),
                    CustomTextFieldWidget(
                      hintText: 'new_password'.tr,
                      controller: _newPasswordController,
                      focusNode: _newPasswordFocus,
                      nextFocus: _confirmPasswordFocus,
                      inputType: TextInputType.visiblePassword,
                      prefixImage: Images.lock,
                      isPassword: true,
                      divider: true,
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Text('Confirm Password',
                        style: robotoRegular.copyWith(
                            fontSize: 13, fontWeight: FontWeight.w500)),
                    const SizedBox(height: 10),
                    CustomTextFieldWidget(
                      hintText: 'confirm_password'.tr,
                      controller: _confirmPasswordController,
                      focusNode: _confirmPasswordFocus,
                      inputAction: TextInputAction.done,
                      inputType: TextInputType.visiblePassword,
                      prefixImage: Images.lock,
                      isPassword: true,
                      onSubmit: (text) => GetPlatform.isWeb ? _resetPassword() : null,
                    ),
                  ]),
                ),
                const SizedBox(height: 30),

                        ]),
                      ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15,right: 15,bottom: 15),
                child: GetBuilder<ForgotPasswordController>(
                    builder: (forgotPasswordController) {
                      return !forgotPasswordController.isLoading
                          ? CustomButtonWidget(
                        radius: 10,
                        buttonText: 'Save'.tr,
                        onPressed: () => _resetPassword(),
                      )
                          : const Center(child: CircularProgressIndicator());
                    }),
              ),
            ],
          )),
    );
  }

  void _resetPassword() {
    String password = _newPasswordController.text.trim();
    String confirmPassword = _confirmPasswordController.text.trim();
    if (password.isEmpty) {
      showCustomSnackBar('enter_password'.tr);
    } else if (password.length < 6) {
      showCustomSnackBar('password_should_be'.tr);
    } else if (password != confirmPassword) {
      showCustomSnackBar('password_does_not_matched'.tr);
    } else {
      if (widget.fromPasswordChange) {
        ProfileModel user = Get.find<ProfileController>().profileModel!;
        Get.find<ForgotPasswordController>().changePassword(user, password);
      } else {
        Get.find<ForgotPasswordController>()
            .resetPassword(
                widget.resetToken, widget.email, password, confirmPassword)
            .then((value) {
          if (value.isSuccess) {
            Get.find<AuthController>()
                .login(widget.email, password)
                .then((value) async {
              Get.offAllNamed(RouteHelper.getInitialRoute());
            });
          } else {
            showCustomSnackBar(value.message);
          }
        });
      }
    }
  }
}
