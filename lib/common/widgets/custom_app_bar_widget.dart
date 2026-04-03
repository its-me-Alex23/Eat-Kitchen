
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomAppBarWidget extends StatelessWidget
    implements PreferredSizeWidget {
  final String? title;
  final bool isBackButtonExist;
  final Function? onBackPressed;
  final Widget? menuWidget;
  const CustomAppBarWidget(
      {super.key,
      required this.title,
      this.onBackPressed,
      this.isBackButtonExist = true,
      this.menuWidget});

  @override
  Widget build(BuildContext context) {
    return AppBar(

      foregroundColor :Colors.white,
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      shadowColor: Color(0xfff0f0f0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          bottomLeft:
          Radius.circular(30.0),
          bottomRight:
          Radius.circular(30.0),
        ),
      ),
      title: Text(title!,
        style: TextStyle(
            fontWeight: FontWeight.w600, color: Colors.black, fontSize: 15),),
      centerTitle: false,
      leading: isBackButtonExist
          ? IconButton(
        padding :EdgeInsets.zero,
              icon: Image.asset(
                "assets/image/11.png",
                height: 25,
                width: 22,
              ),
              color: Theme.of(context).textTheme.bodyLarge!.color,
              onPressed: () => onBackPressed != null
                  ? onBackPressed!()
                  : Navigator.pop(context),
            )
          : const SizedBox(),
      elevation: 2,
      actions: menuWidget != null ? [menuWidget!] : null,
    );
  }

  @override
  Size get preferredSize => Size(1170, GetPlatform.isDesktop ? 70 : 55);
}
