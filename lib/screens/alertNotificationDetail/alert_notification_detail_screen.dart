import 'dart:async';

import 'package:connexistechnologies/models/alert_notification_detail_model.dart';
import 'package:connexistechnologies/partials/background_partial.dart';
import 'package:connexistechnologies/partials/footer_partial.dart';
import 'package:connexistechnologies/partials/header_partial.dart';
import 'package:connexistechnologies/screens/map/map_methods.dart';
import 'package:connexistechnologies/services/notification_service.dart';
import 'package:connexistechnologies/utilities/storage/secure_storage.dart';
import 'package:connexistechnologies/values/asset_values.dart';
import 'package:connexistechnologies/values/colors.dart';
import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:connexistechnologies/widgets/white_container.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../services/base_service.dart';

class AlertNotificationDetailScreen extends StatefulWidget {
  static const id = '/alert_detail_screen';
  final int alertId;

  AlertNotificationDetailScreen({required this.alertId});

  @override
  _AlertNotificationDetailScreenState createState() =>
      _AlertNotificationDetailScreenState();
}

class _AlertNotificationDetailScreenState
    extends State<AlertNotificationDetailScreen> {
  final SecureStorage secureStorage = SecureStorage();
  Completer<GoogleMapController> _mapController = Completer();
  final NotificationService _notificationService = NotificationService();
  AlertNotificationDetailModel _alertNotificationDetailModel =
      AlertNotificationDetailModel();
  List<Marker> allMarkers = [];

  @override
  void initState() {
    super.initState();
    _notificationService.seen(id: widget.alertId);
    _fetchData();
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> _fetchData() async {
    await secureStorage.readStore('username');
    this._notificationService.alertDetail(widget.alertId).then((response) {
      if (response != null) {
        setState(() {
          _alertNotificationDetailModel =
              AlertNotificationDetailModel.fromDynamicData(response);
          _addAndRemoveMarker();
        });
      }
    });
  }

  Future<void> _addAndRemoveMarker() async {
    LatLng latLng = LatLng(
      _alertNotificationDetailModel.latestLocationModel!.latitude!,
      _alertNotificationDetailModel.latestLocationModel!.longitude!,
    );
    CameraPosition newPosition = CameraPosition(
      target: latLng,
      tilt: 59.440717697143555,
      zoom: 18.0,
    );
    BitmapDescriptor icon = await BitmapDescriptor.fromAssetImage(
        ImageConfiguration(devicePixelRatio: 4.0), AssetValues.redPin);
    Marker _marker = Marker(
      markerId: MarkerId(_alertNotificationDetailModel.assetModel!.assetId),
      position: latLng,
      infoWindow:
          InfoWindow(title: _alertNotificationDetailModel.assetModel!.plateNo),
      // icon: BitmapDescriptor.defaultMarker,
      // icon: icon,
    );
    allMarkers.add(_marker);
    final GoogleMapController controller = await _mapController.future;
    controller.animateCamera(CameraUpdate.newCameraPosition(newPosition));
  }

  @override
  Widget build(BuildContext context) {
    // _baseService.context = context;
    _notificationService.context = context;
    return BaseWidget(builder: (context, SizingInformation sizingInformation) {
      return Scaffold(
        backgroundColor: AppColors.primary,
        body: SafeArea(
          child: Stack(
            children: [
              BackgroundPartial(
                sizingInformation: sizingInformation,
              ),
              Column(
                children: [
                  HeaderPartial(sizingInformation: sizingInformation),
                  _bodyContainer(sizingInformation),
                ],
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget _bodyContainer(SizingInformation sizingInformation) {
    return Expanded(
        child: SingleChildScrollView(
      child: Column(
        children: [
          if (_alertNotificationDetailModel.notificationModel?.message != null)
            _messageContainer(sizingInformation),
          _bodyContent(sizingInformation),
          SizedBox(
            height: 120,
          ),
          FooterPartial(
            sizingInformation: sizingInformation,
            homeActive: true,
            profileActive: false,
            supportActive: false,
          ),
        ],
      ),
    ));
  }

  Widget _messageContainer(SizingInformation sizingInformation) {
    return WhiteContainerWidget(
      sizingInformation: sizingInformation,
      child: Column(
        // crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: sizingInformation.safeBlockHorizontal * 2,
          ),
          Text(
            _alertNotificationDetailModel.notificationModel!.message,
            style: TextStyle(
              fontSize: sizingInformation.safeBlockHorizontal * 3.6,
              fontFamily: 'CeraPro Regular',
              color: AppColors.dullBlack,
            ),
          ),
          SizedBox(
            height: sizingInformation.safeBlockHorizontal * 5,
          ),
        ],
      ),
    );
  }

  Widget _bodyContent(SizingInformation sizingInformation) {
    return Container(
      color: AppColors.dullWhite,
      padding: EdgeInsets.symmetric(
        horizontal: sizingInformation.safeBlockHorizontal * 7,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _mapContainer(sizingInformation),
        ],
      ),
    );
  }

  Widget _mapContainer(SizingInformation sizingInformation) {
    return Container(
      height: sizingInformation.safeBlockHorizontal * 100,
      width: sizingInformation.safeBlockHorizontal * 100,
      margin: EdgeInsets.symmetric(
          vertical: sizingInformation.safeBlockHorizontal * 2),
      child: GoogleMap(
          mapType: MapType.normal,
          initialCameraPosition: MapMethods.mapInitialPosition(),
          onMapCreated: (GoogleMapController googleMapController) => {
                setState(() {
                  _mapController.complete(googleMapController);
                })
              },
          markers: Set.of(allMarkers),
          gestureRecognizers: Set()
            ..add(Factory<PanGestureRecognizer>(() => PanGestureRecognizer()))),
    );
  }
}
