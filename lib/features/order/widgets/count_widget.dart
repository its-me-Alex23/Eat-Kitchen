import 'package:eat_kitchen/util/dimensions.dart';
import 'package:eat_kitchen/util/styles.dart';
import 'package:flutter/material.dart';

class CountWidget extends StatelessWidget {
  final String title;
  final int? count;
  const CountWidget({super.key, required this.title, required this.count});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding:
            const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeSmall),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
            children: [
          Text(title,
              style: robotoRegular.copyWith(
                fontWeight: FontWeight.w500,
                  fontSize: 13,
                  color:Colors.black)),
          const SizedBox(height: Dimensions.paddingSizeExtraSmall),
          Row(mainAxisAlignment: MainAxisAlignment.start, children: [
            // Image.asset(Images.order,
            //     color: Theme.of(context).cardColor, height: 12, width: 12),
            // const SizedBox(width: Dimensions.paddingSizeExtraSmall),
            Text(count.toString(),
                style: robotoMedium.copyWith(
                  fontSize: Dimensions.fontSizeExtraLarge,
                  color: Colors.black,
                )),
          ]),
        ]),
      ),
    );
  }
}
