// ignore_for_file: deprecated_member_use

import 'dart:async';
import 'package:eat_kitchen/common/widgets/custom_app_bar_widget.dart';
import 'package:eat_kitchen/common/widgets/custom_button_widget.dart';
import 'package:eat_kitchen/common/widgets/custom_snackbar_widget.dart';
import 'package:eat_kitchen/features/auth/controllers/forgot_password_controller.dart';
import 'package:eat_kitchen/features/splash/controllers/splash_controller.dart';
import 'package:eat_kitchen/helper/route_helper.dart';
import 'package:eat_kitchen/util/dimensions.dart';
import 'package:eat_kitchen/util/styles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class VerificationScreen extends StatefulWidget {
  final String? email;
  const VerificationScreen({super.key, required this.email});

  @override
  VerificationScreenState createState() => VerificationScreenState();
}

class VerificationScreenState extends State<VerificationScreen> {
  Timer? _timer;
  int _seconds = 0;

  @override
  void initState() {
    super.initState();

    _startTimer();
  }

  void _startTimer() {
    _seconds = 60;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _seconds = _seconds - 1;
      if (_seconds == 0) {
        timer.cancel();
        _timer?.cancel();
      }
      setState(() {});
    });
  }

  @override
  void dispose() {
    super.dispose();

    _timer?.cancel();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBarWidget(title: 'otp_verification'.tr),
      body: SafeArea(
          child: Center(
              child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
        child: Center(
            child: SizedBox(
                width: 1170,
                child: GetBuilder<ForgotPasswordController>(
                    builder: (forgotPasswordController) {
                  return Column(children: [
                    Get.find<SplashController>().configModel!.demo!
                        ? Text(
                            'for_demo_purpose'.tr,
                            style: robotoRegular,
                          )
                        : SizedBox(
                            width: 190,
                            child: Wrap(
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  RichText(
                                      text: TextSpan(children: [
                                    TextSpan(
                                        text:
                                            'enter_the_verification_sent_to'.tr,
                                        style: robotoRegular.copyWith(
                                            color: Theme.of(context)
                                                .disabledColor)),
                                    TextSpan(
                                        text: ' ${widget.email}',
                                        style: robotoMedium.copyWith(
                                            color: Theme.of(context)
                                                .textTheme
                                                .bodyLarge!
                                                .color)),
                                  ])),
                                ]),
                          ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 39, vertical: 35),
                      child: MaterialPinField(
                        length: 4,
                        keyboardType: TextInputType.number,
                        theme: MaterialPinTheme(
                          shape: MaterialPinShape.outlined,
                          cellSize: const Size(60, 60),
                          borderRadius:
                              BorderRadius.circular(Dimensions.radiusSmall),
                          focusedBorderColor: Theme.of(context)
                              .primaryColor
                              .withOpacity(0.2),
                          focusedFillColor: Colors.white,
                          borderColor: Theme.of(context)
                              .primaryColor
                              .withOpacity(0.2),
                          fillColor: Theme.of(context)
                              .disabledColor
                              .withOpacity(0.2),
                          completeBorderColor: Theme.of(context)
                              .primaryColor
                              .withOpacity(0.4),
                          completeFillColor: Theme.of(context)
                              .disabledColor
                              .withOpacity(0.2),
                        ),
                        onChanged:
                            forgotPasswordController.updateVerificationCode,
                      ),
                    ),
                    forgotPasswordController.verificationCode.length == 4
                        ? !forgotPasswordController.isLoading
                            ? Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 39),
                                child: CustomButtonWidget(
                                  buttonText: 'verify'.tr,
                                  onPressed: () {
                                    forgotPasswordController
                                        .verifyToken(widget.email)
                                        .then((value) {
                                      if (value.isSuccess) {
                                        Get.toNamed(
                                            RouteHelper.getResetPasswordRoute(
                                                widget.email,
                                                forgotPasswordController
                                                    .verificationCode,
                                                'reset-password'));
                                      } else {
                                        showCustomSnackBar(value.message);
                                      }
                                    });
                                  },
                                ),
                              )
                            : const Center(child: CircularProgressIndicator())
                        : const SizedBox.shrink(),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 39),
                      child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'did_not_receive_the_code'.tr,
                              style: robotoRegular.copyWith(
                                  color: Theme.of(context).disabledColor),
                            ),
                            TextButton(
                              onPressed: _seconds < 1
                                  ? () {
                                      forgotPasswordController
                                          .forgotPassword(widget.email)
                                          .then((value) {
                                        if (value.isSuccess) {
                                          _startTimer();
                                          showCustomSnackBar(
                                              'resend_code_successful'.tr,
                                              isError: false);
                                        } else {
                                          showCustomSnackBar(value.message);
                                        }
                                      });
                                    }
                                  : null,
                              child: Text(
                                '${'resend_it'.tr}${_seconds > 0 ? ' (${_seconds}s)' : ''}',
                                style: TextStyle(
                                    color: Theme.of(context).primaryColor),
                              ),
                            ),
                          ]),
                    ),
                  ]);
                }))),
      ))),
    );
  }
}
