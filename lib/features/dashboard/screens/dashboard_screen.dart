import 'dart:async';
import 'dart:io';
import 'package:eat_kitchen/features/dashboard/screens/reels.dart';
import 'package:flutter/services.dart';
import 'package:eat_kitchen/features/dashboard/widgets/bottom_nav_item_widget.dart';
import 'package:eat_kitchen/features/disbursement/helper/disbursement_helper.dart';
import 'package:eat_kitchen/features/home/screens/home_screen.dart';
import 'package:eat_kitchen/features/order/screens/order_history_screen.dart';
import 'package:eat_kitchen/features/restaurant/screens/restaurant_screen.dart';
import 'package:eat_kitchen/util/dimensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';

import '../../profile/screens/profile_screen.dart';

class DashboardScreen extends StatefulWidget {
  final int pageIndex;
  const DashboardScreen({super.key, required this.pageIndex});

  @override
  DashboardScreenState createState() => DashboardScreenState();
}

class DashboardScreenState extends State<DashboardScreen> {
  PageController? _pageController;
  int _pageIndex = 0;
  late List<Widget> _screens;
  FlutterLocalNotificationsPlugin? flutterLocalNotificationsPlugin;
  DisbursementHelper disbursementHelper = DisbursementHelper();
  bool _canExit = false;

  @override
  void initState() {
    super.initState();

    _pageIndex = widget.pageIndex;

    _pageController = PageController(initialPage: widget.pageIndex);

    _screens = [
      const HomeScreen(),
      const RestaurantScreen(),
      const Reels(),
      const OrderHistoryScreen(),
      const ProfileScreen(),
      // const WalletScreen(),
      // Container(),
    ];

    Future.delayed(const Duration(seconds: 1), () {
      setState(() {});
    });

    showDisbursementWarningMessage();
  }

  Future<void> showDisbursementWarningMessage() async {
    disbursementHelper.enableDisbursementWarningMessage(true);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (_pageIndex != 0) {
          _setPage(0);
        } else {
          if (_canExit) {
            if (GetPlatform.isAndroid) {
              SystemNavigator.pop();
            } else if (GetPlatform.isIOS) {
              exit(0);
            }
          }
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text('back_press_again_to_exit'.tr,
                style: const TextStyle(color: Colors.white)),
            behavior: SnackBarBehavior.floating,
            backgroundColor: Colors.green,
            duration: const Duration(seconds: 2),
            margin: const EdgeInsets.all(Dimensions.paddingSizeSmall),
          ));
          _canExit = true;

          Timer(const Duration(seconds: 2), () {
            _canExit = false;
          });
        }
      },
      child: Scaffold(
        // floatingActionButton: !GetPlatform.isMobile
        //     ? null
        //     : FloatingActionButton(
        //         elevation: 5,
        //         backgroundColor: _pageIndex == 2
        //             ? Theme.of(context).primaryColor
        //             : Theme.of(context).cardColor,
        //         onPressed: () => _setPage(2),
        //         child: Image.asset(
        //           Images.restaurant,
        //           height: 20,
        //           width: 20,
        //           color: _pageIndex == 2
        //               ? Theme.of(context).cardColor
        //               : Theme.of(context).disabledColor,
        //         ),
        //       ),
        // floatingActionButtonLocation: !GetPlatform.isMobile
        //     ? null
        //     : FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: !GetPlatform.isMobile
            ? const SizedBox()
            : BottomAppBar(
                elevation: 0,
                notchMargin: 5,
                height: 80,
                shape: const CircularNotchedRectangle(),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Color(0xffeeeeee),
                        offset: Offset(0, -2),
                        blurRadius: 2.0,
                        spreadRadius: 2.0,
                      ),
                    ],
                  ),
                  child: Padding(
                    padding:
                        const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                    child: Row(children: [
                      BottomNavItemWidget(
                          imagePath: 'assets/image/13.png',
                          title: 'Home',
                          isSelected: _pageIndex == 0,
                          onTap: () => _setPage(0)),
                      BottomNavItemWidget(
                          imagePath: 'assets/image/14.png',
                          title: 'Menu',
                          isSelected: _pageIndex == 1,
                          onTap: () => _setPage(1)),
                      BottomNavItemWidget(
                          imagePath: 'assets/image/16.png',
                          title: 'Reels',
                          isSelected: _pageIndex == 2,
                          onTap: () => _setPage(2)),
                      // const Expanded(child: SizedBox()),
                      BottomNavItemWidget(
                          imagePath: 'assets/image/18.png',
                          title: 'Report',
                          isSelected: _pageIndex == 3,
                          onTap: () => _setPage(3)),
                      BottomNavItemWidget(
                          imagePath: 'assets/image/20.png',
                          title: 'Profile',
                          isSelected: _pageIndex == 4,
                          onTap: () => _setPage(4)),

                    ]),
                  ),
                ),
              ),
        body: PageView.builder(
          controller: _pageController,
          itemCount: _screens.length,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return _screens[index];
          },
        ),
      ),
    );
  }

  void _setPage(int pageIndex) {
    setState(() {
      _pageController!.jumpToPage(pageIndex);
      _pageIndex = pageIndex;
    });
  }
}
