import 'dart:async';

import 'package:connexistechnologies/models/tracker_history_model.dart';
import 'package:connexistechnologies/services/history_service.dart';
import 'package:connexistechnologies/utilities/storage/secure_storage.dart';
import 'package:connexistechnologies/values/asset_values.dart';
import 'package:connexistechnologies/values/colors.dart';
import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class FullMapScreen extends StatefulWidget {
  static const id = '/full-map-screen';
  final dynamic data;

  FullMapScreen({this.data});

  @override
  _FullMapScreenState createState() => _FullMapScreenState();
}

class _FullMapScreenState extends State<FullMapScreen> {
  final Completer<GoogleMapController> _mapController = Completer();
  final SecureStorage _secureStorage = SecureStorage();
  HistoryService _historyService = HistoryService();
  double _zoom = 14.0;
  List<Marker> _markers = [];
  late TrackerHistoryModel _trackerHistoryModel;
  final Set<Polyline> _polyline = {};
  List<LatLng> polyLineLatLng = [];

  @override
  void initState() {
    _getData();
    super.initState();
  }

  void _getData() async {
    if (!widget.data['isHistory']) {
      Timer(const Duration(seconds: 1), () async {
        LatLng latLng = LatLng(
          widget.data['lat'],
          widget.data['lng'],
        );
        CameraPosition newPosition = CameraPosition(
          target: latLng,
          tilt: 59.440717697143555,
          zoom: _zoom,
        );

        Marker marker = Marker(
          markerId: MarkerId('latlng'),
          position: latLng,
        );

        setState(() {
          _markers = [marker];
        });
        final GoogleMapController controller = await _mapController.future;
        controller.animateCamera(CameraUpdate.newCameraPosition(newPosition));
      });
    }
    if (widget.data['isHistory']) {
      await _secureStorage.readStore('clientId');
      _historyService
          .getTrackerHistory(
        widget.data['assetId'],
        5, // custom duration
        fromDate: DateTime.parse(widget.data['startTime']),
        toDate: DateTime.parse(widget.data['endTime']),
        activeTime: true,
      )
          .then((response) {
        _trackerHistoryModel = response['tracker_history'];
        _initData();
      });
    }
  }

  _initData() async {
    polyLineLatLng = [];
    for (var pool in _trackerHistoryModel.pools) {
      polyLineLatLng.add(LatLng(
        pool['latitude'],
        pool['longitude'],
      ));
    }
    _polyline.add(Polyline(
      polylineId: PolylineId('history'),
      visible: true,
      points: polyLineLatLng,
      color: Colors.blue,
    ));
    LatLng latLng1 = LatLng(
      _trackerHistoryModel.pools[0]['latitude'],
      _trackerHistoryModel.pools[0]['longitude'],
    );
    LatLng latLng2 = LatLng(
      _trackerHistoryModel.pools[_trackerHistoryModel.pools.length - 1]
          ['latitude'],
      _trackerHistoryModel.pools[_trackerHistoryModel.pools.length - 1]
          ['longitude'],
    );
    CameraPosition newPosition = CameraPosition(
      target: latLng1,
      tilt: 59.440717697143555,
      zoom: _zoom,
    );

    BitmapDescriptor startingIcon = await BitmapDescriptor.fromAssetImage(
        ImageConfiguration(devicePixelRatio: 4.0), AssetValues.greenPin);
    BitmapDescriptor endingIcon = await BitmapDescriptor.fromAssetImage(
        ImageConfiguration(devicePixelRatio: 4.0), AssetValues.redPin);

    Marker marker1 = Marker(
      markerId: MarkerId('latlng1'),
      position: latLng1,
      icon: startingIcon,
    );

    Marker marker2 = Marker(
      markerId: MarkerId('latlng2'),
      position: latLng2,
      icon: endingIcon,
    );

    final GoogleMapController controller = await _mapController.future;
    controller.animateCamera(
      CameraUpdate.newCameraPosition(
        newPosition,
      ),
    );

    setState(() {
      _trackerHistoryModel = _trackerHistoryModel;
      _markers = [marker1, marker2];
    });
  }

  @override
  Widget build(BuildContext context) {
    _historyService.context = context;
    return BaseWidget(builder: (context, SizingInformation sizingInformation) {
      return Scaffold(
        backgroundColor: AppColors.primary,
        appBar: AppBar(
          backgroundColor: AppColors.primary,
          title: Text(
            'Tracking Map',
          ),
        ),
        body: SafeArea(
          child: Container(
            height: sizingInformation.safeBlockVertical * 100,
            width: sizingInformation.safeBlockHorizontal * 100,
            child: GoogleMap(
                polylines: _polyline,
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
                  ..add(Factory<PanGestureRecognizer>(
                      () => PanGestureRecognizer())),
                onCameraMove: (CameraPosition cameraPosition) {
                  _zoom = cameraPosition.zoom;
                }),
          ),
        ),
      );
    });
  }
}
