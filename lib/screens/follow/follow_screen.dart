import 'dart:async';
import 'package:connexistechnologies/models/basic_asset_list_model.dart';
import 'package:connexistechnologies/models/current_asset_status_model.dart';
import 'package:connexistechnologies/models/latest.location.model.dart';
import 'package:connexistechnologies/partials/background_partial.dart';
import 'package:connexistechnologies/partials/footer_partial.dart';
import 'package:connexistechnologies/partials/header_partial.dart';
import 'package:connexistechnologies/screens/asset/asset_list_screen_method.dart';
import 'package:connexistechnologies/screens/history/history_screen.dart';
import 'package:connexistechnologies/screens/map/map_methods.dart';
import 'package:connexistechnologies/services/map_service.dart';
import 'package:connexistechnologies/services/socketio_service.dart';
import 'package:connexistechnologies/utilities/core/user_helper.dart';
import 'package:connexistechnologies/values/colors.dart';
import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';

import '../../utilities/core/global_variable.dart';

class FollowScreen extends StatefulWidget {
  static const id = '/follow_screen';
  CurrentAssetStatusModel currentAssetStatusModel;

  FollowScreen({required this.currentAssetStatusModel});

  @override
  _FollowScreenState createState() => _FollowScreenState();
}

class _FollowScreenState extends State<FollowScreen> {
  final Completer<GoogleMapController> _mapController = Completer();
  final MapService _mapService = MapService();
  final SocketIoService _socketIoService = SocketIoService();
  final Set<Polyline> _mapPolyline = {};
  String numberPlate = "";
  List<Marker> _markers = [];
  String username = '';
  List<LatLng> points = [];
  int _currentIndex = 0;
  bool _isAnimating = false;
  double _zoom = 14.0;

  @override
  void initState() {
    super.initState();
    _fetchData();
    numberPlate =
        widget.currentAssetStatusModel.latestLocationModel?.asset?.plateNo ??
            "N/A";
  }

  @override
  void dispose() {
    super.dispose();
    _socketIoService.cancelEchoSubscription(
        screen: "follow screen cancelEchoSubscription");
  }

  void _connectSocket() async {
    print("Attempting to connect to socket...");
    await _socketIoService.connectSync();
    _socketIoService.listenToEvent(event: GlobalVariable.socketChannelReceiver);
    _socketIoService.socket.on(GlobalVariable.socketChannelReceiver, (data) {
      print("Data received: $data");
      _socketListener(data);
    });
  }

  void _socketListener(List<dynamic> data) {
    print("follow screen");
    if (!mounted) return;
    CurrentAssetStatusModel? socketLocation =
        CurrentAssetStatusModel.fromDynamicDataList(data).list?.first;

    LatestLocationModel? location = socketLocation?.latestLocationModel;
    if (widget.currentAssetStatusModel.latestLocationModel?.asset?.assetId ==
            location?.asset?.assetId &&
        location!.latitude! > 0 &&
        location.longitude! > 0) {
      // LatLng _currentLatLng = LatLng(
      //   widget.currentAssetStatusModel.latestLocationModel.latitude,
      //   widget.currentAssetStatusModel.latestLocationModel.longitude,
      // );
      LatLng _newLatLng = LatLng(
        location.latitude!,
        location.longitude!,
      );
      setState(() {
        points.add(_newLatLng); // Add the new point to the list
        _mapPolyline.add(Polyline(
          polylineId: PolylineId('follow'),
          visible: true,
          points: points,
          color: Colors.blue,
        ));
      });
      // points.add(_newLatLng);
      // _mapPolyline.add(
      //   Polyline(
      //       polylineId: PolylineId('follow'),
      //       visible: true,
      //       points: points,
      //       color: Colors.blue),
      // );
      // for (double i = 0.0; i < 1.0; i += 0.1) {
      //   LatLng point = MapMethods.calculateIntermediatePoint(_currentLatLng, _newLatLng, i);
      //   points.add(point);
      // }
      widget.currentAssetStatusModel.latestLocationModel?.latitude =
          location.latitude;
      widget.currentAssetStatusModel.latestLocationModel?.longitude =
          location.longitude;
      widget.currentAssetStatusModel.latestLocationModel?.formattedAddress =
          location.formattedAddress;
      widget.currentAssetStatusModel.latestLocationModel?.speed =
          location.speed;
      widget.currentAssetStatusModel.latestLocationModel?.receivingDateTime =
          location.receivingDateTime != null
              ? DateTime.parse(location.receivingDateTime!).toLocal().toString()
              : DateTime.now().toLocal().toString();
      widget.currentAssetStatusModel.latestLocationModel?.trackerIO =
          location.trackerIO;
      if (!_isAnimating) {
        _animateMap(points[_currentIndex]);
      }
    }
  }

  void _animateMap(LatLng latLng) async {
    _isAnimating = true;
    CameraPosition newPosition = CameraPosition(
      target: latLng,
      tilt: 59.440717697143555,
      zoom: _zoom,
    );
    final GoogleMapController controller = await _mapController.future;
    final marker = _markers.firstWhere((element) =>
        element.markerId ==
        MarkerId(
          widget.currentAssetStatusModel.latestLocationModel?.asset?.assetId ??
              'default_marker_id',
        ));
    BitmapDescriptor icon =
        await MapMethods.generateImageMarker(widget.currentAssetStatusModel);

    Marker _marker = Marker(
      markerId: marker.markerId,
      position: latLng,
      infoWindow: InfoWindow(title: marker.infoWindow.title),
      icon: icon,
    );
    int index = _markers.indexWhere((element) =>
        element.markerId ==
        MarkerId(
          widget.currentAssetStatusModel.latestLocationModel?.asset?.assetId ??
              'default_marker_id',
        ));
    setState(() {
      _markers[index] = _marker;
    });
    controller.animateCamera(CameraUpdate.newCameraPosition(newPosition));
    _currentIndex++;
    if (_currentIndex < points.length) {
      Future.delayed(Duration(milliseconds: 300), () {
        _animateMap(points[_currentIndex]);
      });
    } else {
      _isAnimating = false;
    }
  }

  _fetchData() async {
    username = await UserHelper.username();
    setState(() {
      username = username;
    });

    _mapService
        .followAsset(
            assetId: widget
                .currentAssetStatusModel.latestLocationModel!.asset!.assetId,
            plateNo: widget
                .currentAssetStatusModel.latestLocationModel!.asset!.plateNo)
        .then((value) async {
      if (value != null) {
        setState(() {
          widget.currentAssetStatusModel =
              CurrentAssetStatusModel.fromDynamicData(value);
        });
        var addAndRemoveMarker = await MapMethods.addAndRemoveMarker(
          _markers,
          widget.currentAssetStatusModel,
          widget.currentAssetStatusModel.latestLocationModel?.asset?.plateNo ??
              "N/A",
          zoom: _zoom,
        );
        _markers = addAndRemoveMarker['markers'];
        final GoogleMapController controller = await _mapController.future;
        controller.animateCamera(
            CameraUpdate.newCameraPosition(addAndRemoveMarker['newPosition']));
        _connectSocket();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    _mapService.context = context;
    return BaseWidget(
        builder: (BuildContext context, SizingInformation sizingInformation) {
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
                  HeaderPartial(
                    sizingInformation: sizingInformation,
                    activeHomeButton: true,
                  ),
                  _bodyContainer(sizingInformation: sizingInformation),
                ],
              )
            ],
          ),
        ),
      );
    });
  }

  Widget _bodyContainer({required SizingInformation sizingInformation}) {
    return Expanded(
      child: Container(
        color: AppColors.dullWhite,
        margin: EdgeInsets.only(top: sizingInformation.safeBlockHorizontal * 4),
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.only(
              top: sizingInformation.safeBlockHorizontal * 5,
            ),
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: sizingInformation.safeBlockHorizontal * 7),
                  child: Column(
                    children: [
                      _titleContainer(sizingInformation: sizingInformation),
                      _statusContainer(sizingInformation: sizingInformation),
                      _mapContainer(sizingInformation: sizingInformation),
                      SizedBox(
                        height: sizingInformation.safeBlockHorizontal * 3,
                      ),
                      _buttonContainer(sizingInformation: sizingInformation)
                    ],
                  ),
                ),
                SizedBox(
                  height: sizingInformation.safeBlockHorizontal * 3,
                ),
                FooterPartial(
                  sizingInformation: sizingInformation,
                  homeActive: true,
                  profileActive: false,
                  supportActive: false,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _titleContainer({required SizingInformation sizingInformation}) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.dark,
        borderRadius: BorderRadius.circular(
            sizingInformation.safeBlockHorizontal * 100.0),
      ),
      padding: EdgeInsets.symmetric(
        vertical: sizingInformation.safeBlockHorizontal * 4,
        horizontal: sizingInformation.safeBlockHorizontal * 6,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(
                Icons.arrow_back_ios_rounded,
                color: Colors.white,
              )),
          Flexible(
            child: Text(
              'Hi $username',
              style: TextStyle(
                color: AppColors.white,
              ),
            ),
          ),
          SizedBox(
            width: sizingInformation.safeBlockHorizontal * 4,
          ),
          Flexible(
            child: Text(
              numberPlate ?? 'Not Available',
              style: TextStyle(
                color: AppColors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _statusContainer({required SizingInformation sizingInformation}) {
    return Container(
      margin: EdgeInsets.symmetric(
        vertical: sizingInformation.safeBlockHorizontal * 5,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                flex: 2,
                child: Container(
                  color: AppColors.white,
                  padding: EdgeInsets.only(
                    top: sizingInformation.safeBlockHorizontal * 5,
                    left: sizingInformation.safeBlockHorizontal * 3,
                    bottom: sizingInformation.safeBlockHorizontal * 5,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.trip_origin_outlined,
                            color: AssetListMethod.assetStatusColor(widget
                                    .currentAssetStatusModel
                                    .latestLocationModel
                                    ?.status ??
                                "N/A"),
                            size: sizingInformation.safeBlockHorizontal * 3.7,
                          ),
                          SizedBox(
                            width: sizingInformation.safeBlockHorizontal * 2,
                          ),
                          Text(
                            widget.currentAssetStatusModel.latestLocationModel
                                    ?.status ??
                                'Status',
                            style: TextStyle(
                              fontSize:
                                  sizingInformation.safeBlockHorizontal * 4,
                              color: AssetListMethod.assetStatusColor(widget
                                      .currentAssetStatusModel
                                      .latestLocationModel
                                      ?.status ??
                                  "N/A"),
                              fontFamily: 'CeraPro Bold',
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: sizingInformation.safeBlockHorizontal * 4,
                      ),
                      Text(
                        widget.currentAssetStatusModel.latestLocationModel
                                    ?.receivingDateTime !=
                                null
                            ? DateFormat('dd MMM, yyyy').format(DateTime.parse(
                                widget
                                        .currentAssetStatusModel
                                        .latestLocationModel
                                        ?.receivingDateTime ??
                                    "N/A"))
                            : '',
                        style: TextStyle(
                          color: AppColors.grey,
                          fontSize: sizingInformation.safeBlockHorizontal * 3.7,
                          fontFamily: 'CeraPro Regular',
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(
                        height: sizingInformation.safeBlockHorizontal * 1,
                      ),
                      Text(
                        widget.currentAssetStatusModel.latestLocationModel
                                    ?.receivingDateTime !=
                                null
                            ? DateFormat('hh:mm:ss a').format(DateTime.parse(
                                widget
                                        .currentAssetStatusModel
                                        .latestLocationModel
                                        ?.receivingDateTime ??
                                    "N/A"))
                            : '',
                        style: TextStyle(
                          color: AppColors.grey,
                          fontSize: sizingInformation.safeBlockHorizontal * 3.7,
                          fontFamily: 'CeraPro Regular',
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(
                        height: sizingInformation.safeBlockHorizontal * 1,
                      ),
                      Text(
                        'Speed: ${widget.currentAssetStatusModel.latestLocationModel?.speed != null ? widget.currentAssetStatusModel.latestLocationModel!.speed.toString() + 'km' : ''}',
                        style: TextStyle(
                          color: AppColors.grey,
                          fontSize: sizingInformation.safeBlockHorizontal * 3.7,
                          fontFamily: 'CeraPro Regular',
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                flex: 3,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    vertical: sizingInformation.safeBlockHorizontal * 4,
                    horizontal: sizingInformation.safeBlockHorizontal * 4,
                  ),
                  color: AppColors.opaqueDullWhite,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Est. Fuel Consumed',
                        style: TextStyle(
                          fontSize: sizingInformation.safeBlockHorizontal * 4,
                          color: AppColors.grey,
                          fontFamily: 'CeraPro Regular',
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(
                        height: sizingInformation.safeBlockHorizontal * 1,
                      ),
                      Text(
                        widget.currentAssetStatusModel.consumption != null
                            ? '${widget.currentAssetStatusModel.consumption} Liters'
                            : '--',
                        style: TextStyle(
                          fontSize: sizingInformation.safeBlockHorizontal * 3.7,
                          color: AppColors.black,
                          fontFamily: 'CeraPro Regular',
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(
                        height: sizingInformation.safeBlockHorizontal * 1.5,
                      ),
                      Text(
                        'Distance Travelled',
                        style: TextStyle(
                          fontSize: sizingInformation.safeBlockHorizontal * 4,
                          color: AppColors.grey,
                          fontFamily: 'CeraPro Regular',
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(
                        height: sizingInformation.safeBlockHorizontal * 1,
                      ),
                      Text(
                        widget.currentAssetStatusModel.distance != null
                            ? '${widget.currentAssetStatusModel.distance} km'
                            : '--',
                        style: TextStyle(
                          fontSize: sizingInformation.safeBlockHorizontal * 3.7,
                          color: AppColors.black,
                          fontFamily: 'CeraPro Regular',
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          if (widget.currentAssetStatusModel.latestLocationModel
                  ?.formattedAddress !=
              null)
            SizedBox(
              height: 25,
            ),
          if (widget.currentAssetStatusModel.latestLocationModel
                  ?.formattedAddress !=
              null)
            Container(
              alignment: Alignment.center,
              color: AppColors.silver,
              width: sizingInformation.safeBlockHorizontal * 100,
              padding: EdgeInsets.symmetric(
                vertical: sizingInformation.safeBlockHorizontal * 4,
                horizontal: sizingInformation.safeBlockHorizontal * 4,
              ),
              child: Text(
                widget.currentAssetStatusModel.latestLocationModel
                        ?.formattedAddress ??
                    '',
                style: TextStyle(
                  color: AppColors.grey,
                  fontSize: sizingInformation.safeBlockHorizontal * 4,
                  fontFamily: 'CeraPro Regular',
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _mapContainer({required SizingInformation sizingInformation}) {
    return Container(
      height: sizingInformation.safeBlockHorizontal * 50,
      width: sizingInformation.safeBlockHorizontal * 100,
      margin: EdgeInsets.symmetric(
          vertical: sizingInformation.safeBlockHorizontal * 1),
      child: GoogleMap(
          polylines: _mapPolyline,
          mapType: MapType.normal,
          initialCameraPosition: CameraPosition(
            target: LatLng(31.456475, 74.283199),
            zoom: _zoom,
          ),
          onMapCreated: (GoogleMapController googleMapController) => {
                setState(() {
                  _mapController.complete(googleMapController);
                })
              },
          markers: Set.of(_markers),
          gestureRecognizers: Set()
            ..add(Factory<PanGestureRecognizer>(() => PanGestureRecognizer())),
          onCameraMove: (CameraPosition cameraPosition) {
            _zoom = cameraPosition.zoom;
          }),
    );
  }

  Widget _buttonContainer({required SizingInformation sizingInformation}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          height: sizingInformation.safeBlockVertical * 6,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(6)),
            color: AppColors.silver,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 50),
            child: Center(
              child: Text(
                ' Follow',
                style: TextStyle(
                    fontSize: sizingInformation.safeBlockHorizontal * 4,
                    fontFamily: 'CeraPro Regular',
                    color: AppColors.primary),
              ),
            ),
          ),
        ),
        Container(
          height: sizingInformation.safeBlockVertical * 6,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(6)),
            color: AppColors.silver,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 50),
            child: Center(
              child: GestureDetector(
                onTap: () => Navigator.pushNamed(
                  context,
                  HistoryScreen.id,
                  arguments: BasicAssetListModel(
                    assetId: widget.currentAssetStatusModel.latestLocationModel
                            ?.asset!.assetId ??
                        "N/A",
                    plateNo: widget.currentAssetStatusModel.latestLocationModel
                        ?.asset?.plateNo,
                  ),
                ),
                child: Text(
                  'History',
                  style: TextStyle(
                    fontSize: sizingInformation.safeBlockHorizontal * 4,
                    fontFamily: 'CeraPro Regular',
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
