import 'package:eat_kitchen/common/controllers/theme_controller.dart';
import 'package:eat_kitchen/util/dimensions.dart';
import 'package:eat_kitchen/util/styles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SwitchButtonWidget extends StatefulWidget {
  final IconData icon;
  final String title;
  final bool? isButtonActive;
  final Function onTap;
  const SwitchButtonWidget(
      {super.key,
      required this.icon,
      required this.title,
      required this.onTap,
      this.isButtonActive});

  @override
  State<SwitchButtonWidget> createState() => _SwitchButtonWidgetState();
}

class _SwitchButtonWidgetState extends State<SwitchButtonWidget> {
  bool? _buttonActive;

  @override
  void initState() {
    super.initState();

    _buttonActive = widget.isButtonActive;
  }

  final WidgetStateProperty<Icon?> thumbIcon =
      WidgetStateProperty.resolveWith<Icon?>(
    (Set<WidgetState> states) {
      if (states.contains(WidgetState.selected)) {
        return Icon(Icons.circle,
            color: Get.find<ThemeController>().darkTheme
                ? Colors.black
                : Colors.white);
      }
      return Icon(Icons.circle,
          color: Get.find<ThemeController>().darkTheme
              ? Colors.white
              : Colors.black);
    },
  );

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (_buttonActive != null) {
          setState(() {
            _buttonActive = !_buttonActive!;
          });
        }
        widget.onTap();
      },
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: Dimensions.paddingSizeSmall,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            width: 1,
            color: Color(0xffe5e5e5)
          )
        ),
        child: Row(children: [
          Icon(widget.icon, size: 25),
          const SizedBox(width: Dimensions.paddingSizeSmall),
          Expanded(child: Text(widget.title, style: robotoRegular)),
          _buttonActive != null
              ? SizedBox(
            width: 40,
            height: 30,
                child: FittedBox(
                  fit: BoxFit.fill,
                  child: Switch(
                      thumbIcon: thumbIcon,
                      value: _buttonActive!,
                      onChanged: (bool isActive) {
                        if (_buttonActive != null) {
                          setState(() {
                            _buttonActive = !_buttonActive!;
                          });
                        }
                        widget.onTap();
                      },
                    ),
                ),
              )
              : const SizedBox(),
        ]),
      ),
    );
  }
}
