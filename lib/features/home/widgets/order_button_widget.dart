import 'package:eat_kitchen/features/order/controllers/order_controller.dart';
import 'package:eat_kitchen/util/dimensions.dart';
import 'package:eat_kitchen/util/styles.dart';
import 'package:flutter/material.dart';

class OrderButtonWidget extends StatelessWidget {
  final String title;
  final int index;
  final OrderController orderController;
  final bool fromHistory;
  const OrderButtonWidget(
      {super.key,
      required this.title,
      required this.index,
      required this.orderController,
      required this.fromHistory});

  @override
  Widget build(BuildContext context) {
    int selectedIndex;
    int length = 0;

    if (fromHistory) {
      selectedIndex = orderController.historyIndex;
      length = 0;
    } else {
      selectedIndex = orderController.orderIndex;
      length = orderController.runningOrders![index].orderList.length;
    }

    bool isSelected = selectedIndex == index;

    return InkWell(
      onTap: () => fromHistory
          ? orderController.setHistoryIndex(index)
          : orderController.setOrderIndex(index),
      child: Row(children: [
        Container(
          margin: EdgeInsets.only(right: 10),
          padding: const EdgeInsets.symmetric(
              horizontal: Dimensions.paddingSizeDefault),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              width: 1,
              color: isSelected
                  ? Theme.of(context).primaryColor
                  : Color(0xffdbdbdb),
            ),
            color: isSelected
                ? Theme.of(context).primaryColor
                : Theme.of(context).cardColor,
          ),
          alignment: Alignment.center,
          child: Text(
            '$title${fromHistory ? '' : ' ($length)'}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: robotoMedium.copyWith(
              fontSize: Dimensions.fontSizeExtraSmall,
              color:
                  isSelected ? Theme.of(context).cardColor : Color(0xffb7b7b7),
            ),
          ),
        ),
        // (index != titleLength - 1 &&
        //         index != selectedIndex &&
        //         index != selectedIndex - 1)
        //     ? Container(
        //         height: 15,
        //         width: 1,
        //         color: Theme.of(context).disabledColor,
        //       )
        //     : const SizedBox(),
      ]),
    );
  }
}
