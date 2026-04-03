import 'package:eat_kitchen/common/widgets/custom_dropdown_widget.dart';
import 'package:eat_kitchen/features/auth/controllers/location_controller.dart';
import 'package:eat_kitchen/util/dimensions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ZoneSelectionWidget extends StatelessWidget {
  final LocationController locationController;
  final List<DropdownItem<int>> zoneList;
  const ZoneSelectionWidget(
      {super.key, required this.locationController, required this.zoneList});

  @override
  Widget build(BuildContext context) {
    return zoneList.isNotEmpty
        ? Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
              color: Theme.of(context).cardColor,
              border:
                  Border.all(color: Color(0xffe2e2e2), width: 1),
            ),
            child: CustomDropdownWidget<int>(
              onChange: (int? value, int index) {
                locationController.setZoneIndex(value);
              },
              dropdownButtonStyle: DropdownButtonStyle(
                height: 45,
                padding: const EdgeInsets.symmetric(
                  vertical: Dimensions.paddingSizeExtraSmall,
                  horizontal: Dimensions.paddingSizeExtraSmall,
                ),
                primaryColor: Theme.of(context).textTheme.bodyLarge!.color,
              ),
              dropdownStyle: DropdownStyle(
                elevation: 10,
                borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
              ),
              items: zoneList,
              child: Padding(
                padding: const EdgeInsets.only(left: 8),
                child: Text(
                    '${locationController.zoneList![locationController.selectedZoneIndex!].name}',style: TextStyle(fontSize: 12,color: Colors.grey),),
              ),
            ),
          )
        : Center(child: Text('service_not_available_in_this_area'.tr));
  }
}
