// ignore_for_file: deprecated_member_use

import 'dart:collection';
import 'package:eat_kitchen/common/widgets/custom_app_bar_widget.dart';
import 'package:eat_kitchen/common/widgets/custom_button_widget.dart';
import 'package:eat_kitchen/common/widgets/custom_dropdown_widget.dart';
import 'package:eat_kitchen/common/widgets/custom_snackbar_widget.dart';
import 'package:eat_kitchen/features/auth/controllers/location_controller.dart';
import 'package:eat_kitchen/features/auth/widgets/location_search_dialog_widget.dart';
import 'package:eat_kitchen/features/auth/widgets/zone_selection_view_widget.dart';
import 'package:eat_kitchen/util/dimensions.dart';
import 'package:eat_kitchen/util/images.dart';
import 'package:eat_kitchen/util/styles.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class SelectLocationViewWidget extends StatefulWidget {
  final bool fromView;
  final GoogleMapController? mapController;
  const SelectLocationViewWidget({
    super.key,
    required this.fromView,
    this.mapController,
  });

  @override
  State<SelectLocationViewWidget> createState() =>
      _SelectLocationViewWidgetState();
}

class _SelectLocationViewWidgetState extends State<SelectLocationViewWidget> {
  CameraPosition? _cameraPosition; // Made nullable for safe initialization
  final Set<Polygon> _polygons = HashSet<Polygon>();
  GoogleMapController? _mapController;
  GoogleMapController? _screenMapController;

  @override
  void initState() {
    super.initState();

    // Fetch and initialize zones
    if (Get.find<LocationController>().zoneList != null) {
      Get.find<LocationController>().getZoneList();
    }

    // Fetch and set the initial location
    _setInitialLocation();
  }

  Future<void> _setInitialLocation() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied || permission == LocationPermission.deniedForever) {
      // Request location permission
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        showCustomSnackBar(
          'Location permission is denied. Please enable it to use this feature.'.tr,
          isError: true,
        );
        return;
      } else if (permission == LocationPermission.deniedForever) {
        showCustomSnackBar(
          'Location permission is permanently denied. Please enable it in app settings.'.tr,
          isError: true,
        );
        return;
      }
    }

    if (permission == LocationPermission.whileInUse || permission == LocationPermission.always) {
      try {
        Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high,
        );
        setState(() {
          _cameraPosition = CameraPosition(
            target: LatLng(position.latitude, position.longitude),
            zoom: 16,
          );
        });
        Get.find<LocationController>().setLocation(
          LatLng(position.latitude, position.longitude),
        );
      } catch (e) {
        showCustomSnackBar(
          'Failed to fetch current location. Please try again.'.tr,
          isError: true,
        );
      }
    }
  }


  @override
  Widget build(BuildContext context) {
    return GetBuilder<LocationController>(builder: (locationController) {
      List<int> zoneIndexList = [];
      List<DropdownItem<int>> zoneList = [];
      if (locationController.zoneList != null &&
          locationController.zoneIds != null) {
        for (int index = 0; index < locationController.zoneList!.length; index++) {
          if (locationController.zoneIds!
              .contains(locationController.zoneList![index].id)) {
            zoneIndexList.add(index);
            zoneList.add(DropdownItem<int>(
              value: index,
              child: SizedBox(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text('${locationController.zoneList![index].name}'),
                ),
              ),
            ));
          }
        }
      }

      return SizedBox(
        child: Padding(
          padding:
          EdgeInsets.all(widget.fromView ? 0 : Dimensions.paddingSizeSmall),
          child: SingleChildScrollView(
            child:
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const SizedBox(height: Dimensions.paddingSizeExtraSmall),
              Row(children: [
                Expanded(
                  child: ZoneSelectionWidget(
                    locationController: locationController,
                    zoneList: zoneList,
                  ),
                ),
              ]),
              const SizedBox(height: Dimensions.paddingSizeExtraLarge),
              _cameraPosition != null
                  ? mapView(locationController)
                  : const Center(child: CircularProgressIndicator()), // Show loader until location is set
              SizedBox(
                  height: !widget.fromView ? Dimensions.paddingSizeSmall : 0),
              !widget.fromView
                  ? CustomButtonWidget(
                buttonText: 'set_location'.tr,
                onPressed: () {
                  try {
                    if (_cameraPosition != null) {
                      widget.mapController!.moveCamera(
                        CameraUpdate.newCameraPosition(_cameraPosition!),
                      );
                      Get.back();
                    }
                  } catch (e) {
                    showCustomSnackBar(
                        'please_setup_the_marker_in_your_required_location'
                            .tr);
                  }
                },
              )
                  : const SizedBox()
            ]),
          ),
        ),
      );
    });
  }

  Widget mapView(LocationController locationController) {
    return locationController.zoneList!.isNotEmpty
        ? Container(
      height: widget.fromView ? 125 : (context.height * 0.55),
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(width: 1, color: const Color(0xffe2e2e2)),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
        child: Stack(clipBehavior: Clip.none, children: [
          GoogleMap(
            initialCameraPosition: _cameraPosition!,
            minMaxZoomPreference: const MinMaxZoomPreference(0, 16),
            zoomControlsEnabled: false,
            compassEnabled: false,
            indoorViewEnabled: true,
            mapToolbarEnabled: false,
            myLocationEnabled: true,
            zoomGesturesEnabled: true,
            polygons: _polygons,
            onCameraIdle: () {
              if (_cameraPosition != null) {
                locationController.setLocation(_cameraPosition!.target);
                if (!widget.fromView) {
                  widget.mapController!.moveCamera(
                      CameraUpdate.newCameraPosition(_cameraPosition!));
                }
              }
            },
            onCameraMove: ((position) => _cameraPosition = position),
            onMapCreated: (GoogleMapController controller) {
              if (widget.fromView) {
                _mapController = controller;
              } else {
                _screenMapController = controller;
              }
            },
          ),
          Center(
              child: Image.asset(Images.pickMarker,
                  height: 50, width: 50)),
          widget.fromView
              ? Positioned(
            top: 10,
            left: 10,
            child: InkWell(
              onTap: () async {
                var p = await Get.dialog(
                  LocationSearchDialogWidget(
                    mapController: widget.fromView
                        ? _mapController
                        : _screenMapController,
                  ),
                );
                Position? position = p;
                if (position != null) {
                  _cameraPosition = CameraPosition(
                    target: LatLng(
                        position.latitude, position.longitude),
                    zoom: 16,
                  );
                  if (!widget.fromView) {
                    widget.mapController!.moveCamera(
                      CameraUpdate.newCameraPosition(
                          _cameraPosition!),
                    );
                    locationController
                        .setLocation(_cameraPosition!.target);
                  }
                }
              },
              child: Container(
                height: 30,
                width: 200,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(
                      Dimensions.radiusSmall),
                  color: Theme.of(context).cardColor,

                  
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 2)
                  ],
                ),
                padding: const EdgeInsets.only(left: 10),
                alignment: Alignment.centerLeft,
                child: Text('search'.tr,
                    style: robotoRegular.copyWith(
                        color: Theme.of(context).hintColor)),
              ),
            ),
          )
              : const SizedBox(),
          widget.fromView
              ? Positioned(
            top: 10,
            right: 0,
            child: InkWell(
              onTap: () {
                Get.to(Scaffold(
                  appBar: CustomAppBarWidget(
                      title: 'Set Your Kitchen Location'.tr),
                  body: SelectLocationViewWidget(
                      fromView: false,
                      mapController: _mapController),
                ));
              },
              child: Container(
                width: 30,
                height: 30,
                margin: const EdgeInsets.only(
                    right: Dimensions.paddingSizeLarge),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(
                        Dimensions.radiusSmall),
                    color: Colors.white),
                child: Icon(Icons.fullscreen,
                    color: Theme.of(context).primaryColor,
                    size: 20),
              ),
            ),
          )
              : const SizedBox(),
        ]),
      ),
    )
        : const SizedBox();
  }
}








