import 'dart:async';

import 'package:connexistechnologies/models/basic_asset_list_model.dart';
import 'package:connexistechnologies/models/movement_history_model.dart';
import 'package:connexistechnologies/models/tracker_history_model.dart';
import 'package:connexistechnologies/partials/background_partial.dart';
import 'package:connexistechnologies/partials/footer_partial.dart';
import 'package:connexistechnologies/partials/header_partial.dart';
import 'package:connexistechnologies/screens/history/history_methods.dart';
import 'package:connexistechnologies/screens/home/widgets/asset_status_container.dart';
import 'package:connexistechnologies/screens/map/map_methods.dart';
import 'package:connexistechnologies/services/basic_listing_service.dart';
import 'package:connexistechnologies/services/history_service.dart';
import 'package:connexistechnologies/utilities/core/user_helper.dart';
import 'package:connexistechnologies/values/colors.dart';
import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:connexistechnologies/widgets/date_picker_widget.dart';
import 'package:connexistechnologies/widgets/white_container.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';

import '../home/home_screen_methods.dart';

class HistoryScreen extends StatefulWidget {
  static const id = '/history_screen';
  final BasicAssetListModel selectedAsset;

  HistoryScreen({required this.selectedAsset});

  @override
  _HistoryScreenState createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  BasicListingService _basicListingService = BasicListingService();
  HistoryService _historyService = HistoryService();
  Completer<GoogleMapController> _mapController = Completer();
  List<BasicAssetListModel> _basicAssetList =
      HistoryScreenMethods.initAssetDropDown();
  List<Map<String, dynamic>> _durationList =
      HistoryScreenMethods.initDurationDropDown();
  List<Marker> _markers = [];
  late BasicAssetListModel _selectedBasicAsset;
  late Map<String, dynamic> _selectedDuration;
  DateTime? _selectedFromDate;
  DateTime? _selectedToDate;
  TrackerHistoryModel? _trackerHistoryModel;
  List<MovementHistoryModel> _movementHistoryModel = [];
  final Set<Polyline> _polyline = {};
  List<LatLng> polyLineLatLng = [];
  bool _isPlaying = false;
  double _zoom = 12;
  int _currentIndex = 0;
  bool showAppBar = true;
  ScrollController scrollController = ScrollController();
  Color _statusColor = AppColors.primary;
  String _status = "Stop";
  int milliSecond = 1000;

  // MapMethod method;

  @override
  void initState() {
    scrollController.addListener(() {
      if (scrollController.offset > 65) {
        setState(() {
          showAppBar = false;
        });
      } else {
        setState(() {
          showAppBar = true;
        });
      }
    });
    _selectedBasicAsset = _basicAssetList[0];
    _selectedDuration = _durationList[0];
    super.initState();
    _fetchData();
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> _fetchData() async {
    await UserHelper.username();
    _basicAssetList.addAll(await _basicListingService.assets());

    setState(() {
      _basicAssetList = _basicAssetList;
    });
    setState(() {
      _selectedBasicAsset = _basicAssetList.firstWhere(
          (element) => element.assetId == widget.selectedAsset.assetId);
    });
  }

  _resetValues() {
    setState(() {
      _markers = [];
      _isPlaying = false;
      _currentIndex = 0;
      polyLineLatLng = [];
      _trackerHistoryModel = null;
      _movementHistoryModel = [];
      _polyline.clear();
    });
  }

  Future<void> _getHistory() async {
    _resetValues();
    _historyService
        .getTrackerHistory(
          _selectedBasicAsset.assetId,
          _selectedDuration['id'],
          fromDate: _selectedFromDate,
          toDate: _selectedToDate,
        )
        .then((response) => {
              _trackerHistoryModel = response['tracker_history'],
              _movementHistoryModel = response['movement_history'],
              _initData(),
            });

    // _markers.add(await MapMethods.addMarker(
    //     markerId: _selectedBasicAsset.assetId,
    //     trackerData: _trackerHistoryModel.pools[_currentIndex],
    //     plateNo: _selectedBasicAsset.plateNo));
  }

  _initData() async {
    setState(() {
      _status = _trackerHistoryModel != null &&
              (_trackerHistoryModel?.pools.length ?? 0) > 0
          ? MapMethods.assetStatusInterpreter(
              _trackerHistoryModel?.pools[_currentIndex]['speed'],
              _trackerHistoryModel?.pools[_currentIndex]['tracker_io'])
          : 'Status';
      _statusColor = MapMethods.getColorByAssetState(_status);
    });
    LatLng latLng = LatLng(
      _trackerHistoryModel?.pools[_currentIndex]['latitude'],
      _trackerHistoryModel?.pools[_currentIndex]['longitude'],
    );
    BitmapDescriptor icon = await MapMethods.generateImageMarker(
        _trackerHistoryModel?.pools[_currentIndex]);
    Marker marker = Marker(
      markerId: MarkerId(_selectedBasicAsset.assetId),
      position: latLng,
      infoWindow: InfoWindow(title: _selectedBasicAsset.plateNo),
      icon: icon,
    );
    _markers.add(marker);
    final GoogleMapController controller = await _mapController.future;
    controller.animateCamera(
      CameraUpdate.newCameraPosition(
        MapMethods.newCameraPosition(
          latitude: _trackerHistoryModel?.pools[_currentIndex]['latitude'],
          longitude: _trackerHistoryModel?.pools[_currentIndex]['longitude'],
          zoom: _zoom,
        ),
      ),
    );

    polyLineLatLng = [];
    for (var pool in _trackerHistoryModel!.pools) {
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

    setState(() {
      _trackerHistoryModel = _trackerHistoryModel;
      _markers = _markers;
    });
  }

  @override
  Widget build(BuildContext context) {
    _basicListingService.context = context;
    _historyService.context = context;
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
                    showAppBar: showAppBar,
                  ),
                  _bodyContainer(sizingInformation),
                ],
              )
            ],
          ),
        ),
      );
    });
  }

  Widget _bodyContainer(SizingInformation sizingInformation) {
    return Expanded(
        child: SingleChildScrollView(
      controller: scrollController,
      child: Column(
        children: [
          _assetDropDown(sizingInformation),
          _bodyContent(sizingInformation),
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

  Widget _bodyContent(SizingInformation sizingInformation) {
    return Container(
      color: AppColors.dullWhite,
      padding: EdgeInsets.symmetric(
        horizontal: sizingInformation.safeBlockHorizontal * 7,
      ),
      child: Column(
        children: [
          _durationDropDown(sizingInformation),
          _trackerContainer(sizingInformation),
          _metersContainer(sizingInformation),
          _tripHistoryContainer(sizingInformation),
        ],
      ),
    );
  }

  Widget _assetDropDown(SizingInformation sizingInformation) {
    return WhiteContainerWidget(
      sizingInformation: sizingInformation,
      verticalMargin: 3,
      child: Container(
        height: sizingInformation.safeBlockHorizontal * 11,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Theme(
            data: Theme.of(context).copyWith(
              primaryColor: AppColors.dullBlack,
              focusColor: AppColors.dullBlack,
            ),
            child: DropdownSearch<BasicAssetListModel>(
              items: _basicAssetList,
              itemAsString: (BasicAssetListModel? search) => search.toString(),
              compareFn: (item1, item2) => item1.assetId == item2.assetId,
              popupProps: PopupProps.menu(
                showSelectedItems: true,
                showSearchBox: true,
                searchFieldProps: TextFieldProps(
                  decoration: InputDecoration(
                    labelText: 'Search Vehicle',
                    hintText: 'Type to search...',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
                itemBuilder:
                    (context, BasicAssetListModel item, bool isSelected) {
                  return ListTile(
                    title: Text(
                      item.plateNo!,
                      style: TextStyle(
                        color: AppColors.black,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'CeraPro Regular',
                        fontSize: sizingInformation.safeBlockHorizontal * 3.7,
                      ),
                    ),
                  );
                },
              ),
              dropdownDecoratorProps: DropDownDecoratorProps(
                dropdownSearchDecoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: "${_selectedBasicAsset}",
                    hintStyle: TextStyle(
                      fontSize: sizingInformation.safeBlockHorizontal * 4,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'CeraPro Regular',
                    ),
                    contentPadding: EdgeInsets.symmetric(vertical: 12),
                    prefixIcon: Padding(
                      padding: const EdgeInsets.only(right: 20.0),
                      child: Icon(
                        Icons.search,
                        color: AppColors.primary,
                        size: sizingInformation.fonts.fourteen,
                      ),
                    )),
              ),
              onChanged: (BasicAssetListModel? newValue) {
                setState(() {
                  _selectedBasicAsset = newValue!;
                });
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _durationDropDown(SizingInformation sizingInformation) {
    return Column(
      children: [
        WhiteContainerWidget(
          sizingInformation: sizingInformation,
          verticalMargin: 0,
          horizontalMargin: 0,
          child: Container(
            height: sizingInformation.safeBlockHorizontal * 11,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: DropdownButtonHideUnderline(
                child: DropdownButton(
                  isExpanded: true,
                  elevation: 16,
                  value: _selectedDuration,
                  icon: Icon(
                    Icons.keyboard_arrow_down,
                    color: AppColors.dullBlack,
                  ),
                  iconSize: sizingInformation.safeBlockHorizontal * 6,
                  style: TextStyle(
                    fontSize: sizingInformation.safeBlockHorizontal * 4,
                    fontWeight: FontWeight.bold,
                    color: AppColors.dullBlack,
                    fontFamily: 'CeraPro Regular',
                  ),
                  onChanged: (Map<String, dynamic>? newValue) {
                    print("Yahan Aya");
                    setState(() {
                      _selectedDuration = newValue ?? {};
                      _selectedFromDate = null;
                      _selectedToDate = null;
                    });
                  },
                  items: _durationList
                      .map<DropdownMenuItem<Map<String, dynamic>>>(
                          (Map<String, dynamic> duration) {
                    return DropdownMenuItem<Map<String, dynamic>>(
                      value: duration,
                      child: Text(duration['title']),
                    );
                  }).toList(),
                ),
              ),
            ),
          ),
        ),
        if (_selectedDuration['id'] == HistoryScreenMethods.CustomDuration)
          SizedBox(
            height: sizingInformation.safeBlockHorizontal * 5,
          ),
        if (_selectedDuration['id'] == HistoryScreenMethods.CustomDuration)
          CustomDatePicker(
            sizingInformation: sizingInformation,
            labelText: "From Date",
            initialDate: DateTime.now(),
            firstDate: DateTime(2000, 1, 1),
            lastDate: DateTime.now().add(Duration(hours: 1)),
            onDateChanged: (selectedDate) async {
              setState(() {
                _selectedFromDate = null;
                _selectedToDate = null;
              });
              await Future.delayed(Duration(milliseconds: 100));
              setState(() {
                _selectedFromDate = selectedDate;
                _selectedToDate = selectedDate;
              });
            },
          ),
        if (_selectedFromDate != null)
          SizedBox(
            height: sizingInformation.safeBlockHorizontal * 5,
          ),
        if (_selectedFromDate != null)
          CustomDatePicker(
            sizingInformation: sizingInformation,
            labelText: "To Date",
            initialDate: _selectedToDate ?? DateTime.now(),
            firstDate: _selectedFromDate ?? DateTime.now(),
            lastDate: _selectedFromDate!
                        .add(Duration(days: 7))
                        .compareTo(DateTime.now()) >
                    0
                ? DateTime.now().add(Duration(seconds: 5))
                : _selectedFromDate!.add(Duration(days: 6)),
            onDateChanged: (selectedDate) {
              setState(() => _selectedToDate = selectedDate);
            },
          ),
        SizedBox(
          height: sizingInformation.safeBlockHorizontal * 5,
        ),
        GestureDetector(
          onTap: () {
            if (_selectedDuration["title"] != "Select Duration") {
              if (_selectedDuration["title"] == "Custom") {
                if (_selectedFromDate != null && _selectedToDate != null) {
                  _getHistory();
                } else {
                  HomeScreenMethods.showNoDateSelectError(context);
                }
              } else {
                _getHistory();
              }
            } else {
              HomeScreenMethods.showDurationSelectError(context);
            }
          },
          child: Container(
            height: sizingInformation.safeBlockVertical * 6,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(6)),
              color: AppColors.primary,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 50),
              child: Center(
                child: Text(
                  ' Submit',
                  style: TextStyle(
                      fontSize: sizingInformation.safeBlockHorizontal * 4,
                      fontFamily: 'CeraPro Regular',
                      color: AppColors.white),
                ),
              ),
            ),
          ),
        ),
        SizedBox(
          height: sizingInformation.safeBlockHorizontal * 5,
        ),
      ],
    );
  }

  Widget _trackerContainer(SizingInformation sizingInformation) {
    Future<void> _playTrack(bool isPlay) async {
      setState(() {
        _status = _trackerHistoryModel != null &&
                (_trackerHistoryModel?.pools.length ?? 0) > 0
            ? MapMethods.assetStatusInterpreter(
                _trackerHistoryModel?.pools[_currentIndex]['speed'],
                _trackerHistoryModel?.pools[_currentIndex]['tracker_io'])
            : 'Status';
        _statusColor = MapMethods.getColorByAssetState(_status);
      });

      if (_trackerHistoryModel!.pools.length < 1) {
        return;
      }

      if (_currentIndex + 1 == _trackerHistoryModel?.pools.length) {
        _currentIndex = 0;
      }

      LatLng latLng = LatLng(
          _trackerHistoryModel?.pools[_currentIndex]['latitude'],
          _trackerHistoryModel?.pools[_currentIndex]['longitude']);
      CameraPosition newPosition = MapMethods.newCameraPosition(
        latLng: latLng,
        zoom: _zoom,
      );
      // Marker marker = await MapMethods.addMarker(
      //     markerId: _selectedBasicAsset.assetId,
      //     latLng: latLng,
      //     trackerData: _trackerHistoryModel.pools[_currentIndex],
      //     plateNo: _selectedBasicAsset.plateNo);
      BitmapDescriptor icon = await MapMethods.generateImageMarker(
          _trackerHistoryModel?.pools[_currentIndex]);
      Marker marker = Marker(
        markerId: MarkerId(_selectedBasicAsset.assetId),
        position: latLng,
        infoWindow: InfoWindow(title: _selectedBasicAsset.plateNo),
        icon: icon,
      );
      int index = _markers.indexWhere((element) =>
          element.markerId == MarkerId(_selectedBasicAsset.assetId));
      setState(() {
        _markers[index] = marker;
      });
      final GoogleMapController controller = await _mapController.future;
      controller.animateCamera(CameraUpdate.newCameraPosition(newPosition));
      _currentIndex++;
      if (_currentIndex < _trackerHistoryModel!.pools.length - 1 &&
          _isPlaying) {
        Future.delayed(
            Duration(milliseconds: milliSecond), () => _playTrack(_isPlaying));
      }
    }

    void _forwardTrack() {
      int index = _currentIndex + 10;
      if (index > _trackerHistoryModel!.pools.length) {
        index = (_trackerHistoryModel!.pools.length - 1);
      }
      setState(() {
        _currentIndex = index;
      });
    }

    void _rewindTrack() {
      int index = _currentIndex - 10;
      if (index < 0) {
        index = 0;
      }
      setState(() {
        _currentIndex = index;
      });
    }

    return Column(
      children: [
        Column(
          children: [
            _trackerHistoryModel != null &&
                    (_trackerHistoryModel?.pools.length ?? 0) > 0
                ? WhiteContainerWidget(
                    verticalMargin: 0,
                    horizontalMargin: 0,
                    horizontalPadding: 4,
                    verticalPadding: 4,
                    sizingInformation: sizingInformation,
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.trip_origin_outlined,
                              color: _statusColor,
                              size: sizingInformation.safeBlockHorizontal * 3.7,
                            ),
                            SizedBox(
                              width: sizingInformation.safeBlockHorizontal * 2,
                            ),
                            Text(
                              _status,
                              style: TextStyle(
                                fontSize:
                                    sizingInformation.safeBlockHorizontal * 4,
                                color: _statusColor,
                                fontFamily: 'CeraPro Bold',
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _trackerHistoryModel != null &&
                                          (_trackerHistoryModel?.pools.length ??
                                                  0) >
                                              0
                                      ? DateFormat('dd-MMMM-yyyy').format(
                                          DateTime.parse(_trackerHistoryModel
                                                  ?.pools[_currentIndex]
                                              ['receiving_date_time']),
                                        )
                                      : '',
                                  style: TextStyle(
                                    fontSize:
                                        sizingInformation.safeBlockHorizontal *
                                            3.6,
                                    fontFamily: 'CeraPro Light',
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.info,
                                  ),
                                ),
                                SizedBox(
                                  height:
                                      sizingInformation.safeBlockHorizontal * 1,
                                ),
                                Text(
                                  _trackerHistoryModel != null &&
                                          (_trackerHistoryModel?.pools.length ??
                                                  0) >
                                              0
                                      ? DateFormat('hh:mm a').format(
                                          DateTime.parse(_trackerHistoryModel
                                                  ?.pools[_currentIndex]
                                              ['receiving_date_time']),
                                        )
                                      : '',
                                  style: TextStyle(
                                    fontSize:
                                        sizingInformation.safeBlockHorizontal *
                                            3.6,
                                    fontFamily: 'CeraPro Light',
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.primary,
                                  ),
                                ),
                                SizedBox(
                                  height:
                                      sizingInformation.safeBlockHorizontal * 1,
                                ),
                              ],
                            ),
                            Column(
                              children: [
                                Icon(
                                  Icons.speed,
                                  size: sizingInformation.safeBlockHorizontal *
                                      16,
                                  color: AppColors.primary,
                                ),
                                Text(
                                  _trackerHistoryModel != null &&
                                          (_trackerHistoryModel?.pools.length ??
                                                  0) >
                                              0
                                      ? _trackerHistoryModel!
                                              .pools[_currentIndex]['speed']
                                              .toString() +
                                          'km/h'
                                      : '0km/h',
                                  style: TextStyle(
                                    fontSize:
                                        sizingInformation.safeBlockHorizontal *
                                            3.4,
                                    fontFamily: 'CeraPro Light',
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(
                                  height:
                                      sizingInformation.safeBlockHorizontal * 4,
                                ),
                              ],
                            )
                          ],
                        ),
                        Row(
                          children: [
                            Text(
                              "Address: ",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 12),
                            ),
                            Expanded(
                              child: Text(
                                _trackerHistoryModel != null &&
                                        (_trackerHistoryModel?.pools.length ??
                                                0) >
                                            0
                                    ? _trackerHistoryModel?.pools[_currentIndex]
                                        ['formatted_address']
                                    : '',
                                style: TextStyle(
                                  color: AppColors.info,
                                  fontSize:
                                      sizingInformation.safeBlockHorizontal *
                                          3.7,
                                  fontFamily: 'CeraPro Light',
                                  fontWeight: FontWeight.bold,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  )
                : Container(),
            SizedBox(
              height: sizingInformation.safeBlockHorizontal * 3,
            ),
            Container(
              height: sizingInformation.safeBlockHorizontal * 55,
              // width: sizingInformation.safeBlockHorizontal * 70,
              child: GoogleMap(
                polylines: _polyline,
                mapType: MapType.normal,
                initialCameraPosition: MapMethods.mapInitialPosition(),
                onMapCreated: (GoogleMapController googleMapController) =>
                    setState(
                  () => _mapController.complete(googleMapController),
                ),
                markers: Set.of(_markers),
                gestureRecognizers: Set()
                  ..add(Factory<PanGestureRecognizer>(
                      () => PanGestureRecognizer())),
                rotateGesturesEnabled: true,
                compassEnabled: true,
                zoomGesturesEnabled: true,
                onCameraMove: (CameraPosition cameraPosition) {
                  print(
                      "===============================================================${cameraPosition.zoom}=======================================================");
                  print(
                      "==========================++++++++++++++++++++++++++++====================${_zoom}======================++++++++++++++++=================");
                  _zoom = cameraPosition.zoom;
                },
              ),
            ),
          ],
        ),
        SizedBox(
          height: sizingInformation.safeBlockHorizontal * 3,
        ),
        _trackerHistoryModel != null &&
                (_trackerHistoryModel?.pools.length ?? 0) > 0
            ? Column(
                children: [
                  WhiteContainerWidget(
                    sizingInformation: sizingInformation,
                    horizontalMargin: 0,
                    horizontalPadding: 0,
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: () => _rewindTrack(),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: AppColors.primary,
                                    borderRadius: BorderRadius.circular(
                                      sizingInformation.safeBlockHorizontal * 1,
                                    ),
                                  ),
                                  margin: EdgeInsets.all(
                                    sizingInformation.safeBlockHorizontal * 0.5,
                                  ),
                                  padding: EdgeInsets.symmetric(
                                      vertical: sizingInformation
                                              .safeBlockHorizontal *
                                          2,
                                      horizontal: sizingInformation
                                              .safeBlockHorizontal *
                                          1),
                                  child: Icon(
                                    Icons.fast_rewind,
                                    size:
                                        sizingInformation.safeBlockHorizontal *
                                            5,
                                    color: AppColors.white,
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              child: GestureDetector(
                                onTap: () =>
                                    _playTrack(_isPlaying = !_isPlaying),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: AppColors.green,
                                    borderRadius: BorderRadius.circular(
                                        sizingInformation.safeBlockHorizontal *
                                            1),
                                  ),
                                  margin: EdgeInsets.all(
                                    sizingInformation.safeBlockHorizontal * 0.5,
                                  ),
                                  padding: EdgeInsets.symmetric(
                                      vertical: sizingInformation
                                              .safeBlockHorizontal *
                                          1,
                                      horizontal: sizingInformation
                                              .safeBlockHorizontal *
                                          1.5),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(
                                          sizingInformation
                                                  .safeBlockHorizontal *
                                              1),
                                      color: AppColors.darkGreen,
                                    ),
                                    padding: EdgeInsets.symmetric(
                                        vertical: sizingInformation
                                                .safeBlockHorizontal *
                                            1),
                                    child: Icon(
                                      _isPlaying
                                          ? Icons.pause_outlined
                                          : Icons.play_arrow,
                                      size: sizingInformation
                                              .safeBlockHorizontal *
                                          5,
                                      color: AppColors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              child: GestureDetector(
                                onTap: () => _forwardTrack(),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: AppColors.darkYellow,
                                    borderRadius: BorderRadius.circular(
                                        sizingInformation.safeBlockHorizontal *
                                            1),
                                  ),
                                  margin: EdgeInsets.all(
                                    sizingInformation.safeBlockHorizontal * 0.5,
                                  ),
                                  padding: EdgeInsets.symmetric(
                                      vertical: sizingInformation
                                              .safeBlockHorizontal *
                                          2,
                                      horizontal: sizingInformation
                                              .safeBlockHorizontal *
                                          1),
                                  child: Icon(
                                    Icons.fast_forward,
                                    size:
                                        sizingInformation.safeBlockHorizontal *
                                            5,
                                    color: AppColors.white,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        _isPlaying
                            ? SizedBox(
                                height: 10,
                              )
                            : Container(),
                        _isPlaying
                            ? Row(
                                children: [
                                  Expanded(
                                    child: GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          milliSecond = 1000;
                                        });
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: milliSecond == 1000
                                              ? AppColors.primary
                                              : Colors.grey[400],
                                          borderRadius: BorderRadius.circular(
                                            sizingInformation
                                                    .safeBlockHorizontal *
                                                1,
                                          ),
                                        ),
                                        margin: EdgeInsets.all(
                                          sizingInformation
                                                  .safeBlockHorizontal *
                                              0.5,
                                        ),
                                        padding: EdgeInsets.symmetric(
                                            vertical: sizingInformation
                                                    .safeBlockHorizontal *
                                                2,
                                            horizontal: sizingInformation
                                                    .safeBlockHorizontal *
                                                1),
                                        child: Center(
                                            child: Text(
                                          "1x",
                                          style: TextStyle(
                                              color: AppColors.white,
                                              fontWeight: FontWeight.bold),
                                        )),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          milliSecond = 600;
                                        });
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: milliSecond == 600
                                              ? AppColors.primary
                                              : Colors.grey[400],
                                          borderRadius: BorderRadius.circular(
                                              sizingInformation
                                                      .safeBlockHorizontal *
                                                  1),
                                        ),
                                        margin: EdgeInsets.all(
                                          sizingInformation
                                                  .safeBlockHorizontal *
                                              0.5,
                                        ),
                                        padding: EdgeInsets.symmetric(
                                            vertical: sizingInformation
                                                    .safeBlockHorizontal *
                                                2,
                                            horizontal: sizingInformation
                                                    .safeBlockHorizontal *
                                                1.5),
                                        child: Center(
                                            child: Text(
                                          "2x",
                                          style: TextStyle(
                                              color: AppColors.white,
                                              fontWeight: FontWeight.bold),
                                        )),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          milliSecond = 200;
                                          _zoom = 20;
                                        });
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: milliSecond == 200
                                              ? AppColors.primary
                                              : Colors.grey[400],
                                          borderRadius: BorderRadius.circular(
                                              sizingInformation
                                                      .safeBlockHorizontal *
                                                  1),
                                        ),
                                        margin: EdgeInsets.all(
                                          sizingInformation
                                                  .safeBlockHorizontal *
                                              0.5,
                                        ),
                                        padding: EdgeInsets.symmetric(
                                            vertical: sizingInformation
                                                    .safeBlockHorizontal *
                                                2,
                                            horizontal: sizingInformation
                                                    .safeBlockHorizontal *
                                                1),
                                        child: Center(
                                            child: Text(
                                          "4x",
                                          style: TextStyle(
                                              color: AppColors.white,
                                              fontWeight: FontWeight.bold),
                                        )),
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            : Container(),
                      ],
                    ),
                  ),
                ],
              )
            : SizedBox(),
      ],
    );
  }

  Widget _metersContainer(SizingInformation sizingInformation) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: sizingInformation.safeBlockHorizontal * 5,
        ),
        Row(
          // mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            AssetStatusWidget(
              sizingInformation: sizingInformation,
              isPrimary: false,
              isFirst: true,
              isLast: false,
              icon: FontAwesomeIcons.road,
              iconColor: AppColors.primary,
              iconSize: 6.7,
              label: 'Total Distance',
              value: '${_trackerHistoryModel?.distance.toString() ?? '--'} km',
            ),
            AssetStatusWidget(
              sizingInformation: sizingInformation,
              isPrimary: false,
              isFirst: false,
              isLast: false,
              icon: FontAwesomeIcons.gasPump,
              iconColor: AppColors.brightGreen,
              iconSize: 5.6,
              label: 'Fuel Consumed',
              value:
                  '${_trackerHistoryModel?.consumption.toString() ?? '--'} ltr',
            ),
            AssetStatusWidget(
              sizingInformation: sizingInformation,
              isPrimary: false,
              isFirst: false,
              isLast: true,
              icon: Icons.speed,
              iconColor: AppColors.info,
              iconSize: 6.7,
              label: 'AVG Speed',
              value:
                  '${_trackerHistoryModel?.avgSpeed.toString() ?? '--'} km/h',
            ),
          ],
        ),
        Row(
          // mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            AssetStatusWidget(
              sizingInformation: sizingInformation,
              isPrimary: false,
              isFirst: true,
              isLast: false,
              icon: Icons.network_check,
              iconColor: AppColors.seaGreen,
              iconSize: 6.7,
              label: 'Max Speed',
              value:
                  '${_trackerHistoryModel?.maxSpeed.toString() ?? '--'} km/h',
            ),
            AssetStatusWidget(
              sizingInformation: sizingInformation,
              isPrimary: false,
              isFirst: false,
              isLast: false,
              icon: FontAwesomeIcons.radiationAlt,
              iconColor: AppColors.darkYellow,
              iconSize: 6.7,
              label: 'Driving Score',
              value: '--',
            ),
            AssetStatusWidget(
              sizingInformation: sizingInformation,
              isPrimary: false,
              isFirst: false,
              isLast: true,
              icon: Icons.insert_invitation,
              iconColor: AppColors.brightPurple,
              iconSize: 6.7,
              label: 'No. of Events',
              value: _trackerHistoryModel?.alertCounts.toString() ?? '--',
            ),
          ],
        ),
        SizedBox(
          height: sizingInformation.safeBlockHorizontal * 5,
        ),
      ],
    );
  }

  Widget _tripHistoryContainer(SizingInformation sizingInformation) {
    return WhiteContainerWidget(
      sizingInformation: sizingInformation,
      horizontalMargin: 0,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Trip History',
            style: TextStyle(
              fontSize: sizingInformation.safeBlockHorizontal * 4,
              fontFamily: 'CeraPro Bold',
              fontWeight: FontWeight.bold,
            ),
          ),
          if (_movementHistoryModel.length > 0)
            Container(
              height: sizingInformation.safeBlockHorizontal * 50,
              padding: EdgeInsets.only(
                top: sizingInformation.safeBlockHorizontal * 2,
              ),
              child: Scrollbar(
                child: ListView.builder(
                    itemCount: _movementHistoryModel.length,
                    itemBuilder: (BuildContext ctxt, int index) {
                      return Padding(
                        padding: EdgeInsets.symmetric(
                            vertical:
                                sizingInformation.safeBlockHorizontal * 2),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.lens,
                              color: MapMethods.getColorByAssetState(
                                _movementHistoryModel[index].state ?? '',
                              ),
                              size: sizingInformation.safeBlockHorizontal * 3.5,
                            ),
                            SizedBox(
                              width: sizingInformation.safeBlockHorizontal * 2,
                            ),
                            Expanded(
                              child: Text(
                                _movementHistoryModel[index].startAddress! +
                                    ' on ' +
                                    DateFormat('dd MMMM yyyy').format(
                                        DateTime.parse(
                                            _movementHistoryModel[index]
                                                    .startDateTime ??
                                                '2000-01-01')) +
                                    ' at ' +
                                    DateFormat('hh:mm a').format(DateTime.parse(
                                        _movementHistoryModel[index]
                                                .startDateTime ??
                                            '2000-01-01')),
                                style: TextStyle(
                                  fontSize:
                                      sizingInformation.safeBlockHorizontal *
                                          3.5,
                                  fontFamily: 'CeraPro Light',
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.info,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
              ),
            )
        ],
      ),
    );
  }
}
