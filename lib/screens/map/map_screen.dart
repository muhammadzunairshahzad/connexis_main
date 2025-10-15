import 'dart:async';
import 'dart:io';
import 'package:connexistechnologies/models/basic_asset_list_model.dart';
import 'package:connexistechnologies/models/basic_group_model.dart';
import 'package:connexistechnologies/models/current_asset_status_model.dart';
import 'package:connexistechnologies/models/latest.location.model.dart';
import 'package:connexistechnologies/partials/background_partial.dart';
import 'package:connexistechnologies/partials/footer_partial.dart';
import 'package:connexistechnologies/partials/header_partial.dart';
import 'package:connexistechnologies/screens/asset/asset_list_screen_method.dart';
import 'package:connexistechnologies/screens/home/home_screen.dart';
import 'package:connexistechnologies/screens/map/map_methods.dart';
import 'package:connexistechnologies/services/basic_listing_service.dart';
import 'package:connexistechnologies/services/map_service.dart';
import 'package:connexistechnologies/services/socketio_service.dart';
import 'package:connexistechnologies/utilities/storage/secure_storage.dart';
import 'package:connexistechnologies/values/colors.dart';
import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:connexistechnologies/widgets/white_container.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../models/current_asset_status_group_model.dart';
import '../../services/basic_list_group_service.dart';

class MapScreen extends StatefulWidget {
  static const id = '/map_screen';

  @override
  _MapScreenState createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  SocketIoService _socketIoService = SocketIoService();
  Completer<GoogleMapController> _mapController = Completer();
  final SecureStorage _secureStorage = SecureStorage();
  final BasicListingService _basicListingService = BasicListingService();
  final BasicListGroupService _basicListGroupService = BasicListGroupService();
  CurrentAssetStatusGroupModel _currentAssetStatusGroupModel =
      CurrentAssetStatusGroupModel();
  final MapService _mapService = MapService();
  List<Marker> _markers = [];
  List<BasicAssetListModel> _basicAssetList = [
    BasicAssetListModel(assetId: '', plateNo: 'Selection of Vehicle')
  ];
  List<BasicGroupListModel> _basicGroupList = [
    BasicGroupListModel(groupId: '', groupName: 'Select Group')
  ];
  bool showAppBar = true;
  GlobalKey<State> key = GlobalKey<State>();
  ScrollController scrollController = ScrollController();
  late BasicAssetListModel _selectedBasicAsset;
  late BasicGroupListModel _selectedGroup;
  CurrentAssetStatusModel? _currentAssetStatusModel = CurrentAssetStatusModel();
  late Multimarker multimarker;
  late GoogleMapController controller;
  bool showNavigateButton = false;
  @override
  void initState() {
    _selectedBasicAsset = _basicAssetList[0];
    _selectedGroup = _basicGroupList[0];
    // _fetchData();
    _fetchGroup();
    scrollController.addListener(() {
      print(scrollController.offset);
      if (scrollController.offset > 80) {
        setState(() {
          showAppBar = false;
        });
      } else {
        setState(() {
          showAppBar = true;
        });
      }
    });
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    _socketIoService.cancelEchoSubscription(
        screen: "map screen cancelEchoSubscription");
  }

  void _connectSocket() async {
    await _socketIoService.instance();
    _socketIoService.emitAssets([], clientId: '');
    _socketIoService.listenToEvent().listen((data) {
      _setMarkerState(data);
    });
  }

  void _socketStatus() async {
    List<BasicAssetListModel> selectedAsset = [_selectedBasicAsset];
    _socketIoService.emitAssets(selectedAsset);
  }

  void _setMarkerState(List<dynamic> data) async {
    if (!mounted) return;
    CurrentAssetStatusModel? socketLocation =
        CurrentAssetStatusModel.fromDynamicDataList(data).list?.first;
    LatestLocationModel? location = socketLocation?.latestLocationModel;
    if (_currentAssetStatusModel?.latestLocationModel?.asset?.assetId ==
        location?.asset?.assetId) {
      var updateMarkers =
          await MapMethods.updateMarkerPosition(location!, _markers);

      final GoogleMapController controller = await _mapController.future;
      controller.animateCamera(
          CameraUpdate.newCameraPosition(updateMarkers['position']));
      var dateTime = DateTime.parse(location.receivingDateTime ?? "");
      var localDateTime = dateTime.toLocal();
      var date = DateFormat('d MMM, yyyy').format(localDateTime);
      var time = DateFormat('hh:mm a').format(localDateTime);

      setState(() {
        _markers = updateMarkers['markers'];
        _currentAssetStatusModel?.latestLocationModel?.latitude =
            location.latitude;
        _currentAssetStatusModel?.latestLocationModel?.longitude =
            location.longitude;
        _currentAssetStatusModel?.latestLocationModel?.formattedAddress =
            location.formattedAddress;
        _currentAssetStatusModel?.latestLocationModel?.speed = location.speed;
        _currentAssetStatusModel?.date = date;
        _currentAssetStatusModel?.time = time;
        _currentAssetStatusModel?.latestLocationModel?.receivingDateTime =
            localDateTime.toString();
        _currentAssetStatusModel?.latestLocationModel?.trackerIO =
            location.trackerIO;
      });
    }
  }

  Future<void> _getAssetCurrentLocation(String assetId) async {
    _mapService.currentLocation(assetId).then((response) {
      if (response != null) {
        setState(() {
          _currentAssetStatusModel =
              CurrentAssetStatusModel.fromDynamicData(response);
          _addAndRemoveMarker();
        });
        this._socketStatus();
      }
    });
  }

  Future<void> _addAndRemoveMarker() async {
    var addAndRemoveMarker = await MapMethods.addAndRemoveMarker(
        [], _currentAssetStatusModel!, _selectedBasicAsset.plateNo ?? "N/A");
    _markers = addAndRemoveMarker['markers'];
    final GoogleMapController controller = await _mapController.future;
    controller.animateCamera(
        CameraUpdate.newCameraPosition(addAndRemoveMarker['newPosition']));
  }

  Future<void> _fetchData(String groupId) async {
    _basicAssetList
        .addAll(await _basicListGroupService.assetsByGroups(groupId));
    setState(() {
      _basicAssetList = _basicAssetList;
      Future.delayed(Duration.zero, () {
        _drawMultiplePin(_selectedGroup.groupId);
      });
    });

    _connectSocket();
  }

  Future<void> _fetchGroup() async {
    await _secureStorage.readStore('username');
    _basicGroupList.addAll(await _basicListGroupService.groups());
    setState(() {
      _basicGroupList = _basicGroupList;
      print(
          "==============================API LENGTH====================${_basicGroupList.length}");
    });
  }

  _drawMultiplePin(String groupId) async {
    CameraPosition newPosition;
    LatLng latLng;
    _markers.clear();
    _mapService.currentLocationAssetByGroupId(groupId).then((value) {
      setState(() {
        _currentAssetStatusGroupModel = value;
      });
      _currentAssetStatusGroupModel.list
          ?.forEach((currentAssetGroupModel) async {
        LatLng latLng = LatLng(
          currentAssetGroupModel.latestLocationModel!.latitude!,
          currentAssetGroupModel.latestLocationModel!.longitude!,
        );
        CameraPosition newPosition = CameraPosition(
          // bearing: 192.8334901395799,
          target: latLng,
          tilt: 59.440717697143555,
          zoom: 10,
        );
        BitmapDescriptor icon =
            await MapMethods.generateImageMarker(currentAssetGroupModel);
        _markers.add(
          Marker(
            markerId: MarkerId(
                currentAssetGroupModel.latestLocationModel!.asset!.assetId),
            position: latLng,
            infoWindow: InfoWindow(
                title:
                    currentAssetGroupModel.latestLocationModel!.asset!.plateNo),
            // icon: BitmapDescriptor.defaultMarker,
            icon: icon,
          ),
        );
        final GoogleMapController controller = await _mapController.future;
        controller.animateCamera(
            CameraUpdate.newLatLngBounds(boundMap(_markers, latLng), 100));
      });
    });
  }

  LatLngBounds boundMap(List<Marker> markers, LatLng initLatLng) {
    LatLngBounds latLngBounds =
        LatLngBounds(southwest: initLatLng, northeast: initLatLng);
    LatLng currentLatLng = initLatLng;
    for (final marker in markers) {
      if (currentLatLng.latitude > marker.position.latitude &&
          currentLatLng.longitude > marker.position.longitude) {
        latLngBounds =
            LatLngBounds(southwest: marker.position, northeast: currentLatLng);
      } else if (currentLatLng.longitude > marker.position.longitude) {
        latLngBounds = LatLngBounds(
            southwest:
                LatLng(currentLatLng.latitude, marker.position.longitude),
            northeast:
                LatLng(marker.position.latitude, currentLatLng.longitude));
      } else if (currentLatLng.latitude > marker.position.latitude) {
        latLngBounds = LatLngBounds(
            southwest:
                LatLng(marker.position.latitude, currentLatLng.longitude),
            northeast:
                LatLng(currentLatLng.latitude, marker.position.longitude));
      } else {
        currentLatLng = marker.position;
        latLngBounds =
            LatLngBounds(southwest: currentLatLng, northeast: marker.position);
      }
    }

    return latLngBounds;
  }

  void check(CameraUpdate u, GoogleMapController c) async {
    c.animateCamera(u);
    controller.animateCamera(u);
    LatLngBounds l1 = await c.getVisibleRegion();
    LatLngBounds l2 = await c.getVisibleRegion();
    if (l1.southwest.latitude == -90 || l2.southwest.latitude == -90)
      check(u, c);
  }

  MapType _currentMapType = MapType.normal;
  @override
  Widget build(BuildContext context) {
    _basicListingService.context = context;
    _basicListGroupService.context = context;
    _mapService.context = context;
    return BaseWidget(builder: (context, SizingInformation sizingInformation) {
      return WillPopScope(
        onWillPop: () async {
          Navigator.pushReplacementNamed(context, HomeScreen.id);
          return false;
        },
        child: Scaffold(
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
                      activeMapButton: true,
                      showAppBar: showAppBar,
                    ),
                    _bodyContainer(sizingInformation),
                  ],
                ),
              ],
            ),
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
          _assetGroupListDropDown(sizingInformation),
          if (_basicAssetList.length > 1)
            _assetVehicleListDropDown(sizingInformation),
          SizedBox(
            height: 10,
          ),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (_currentAssetStatusModel?.latestLocationModel?.status != null)
            _assetStatusContainer(sizingInformation),
          SizedBox(
            height: 10,
          ),
          _mapContainer(sizingInformation),
          if (showAppBar == false)
            SizedBox(
              height: 60,
            ),
        ],
      ),
    );
  }

  Widget _assetVehicleListDropDown(SizingInformation sizingInformation) {
    return WhiteContainerWidget(
      sizingInformation: sizingInformation,
      verticalMargin: 0,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          // crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              height: sizingInformation.safeBlockHorizontal * 11,
              child: Theme(
                data: Theme.of(context).copyWith(
                  primaryColor: AppColors.dullBlack,
                  focusColor: AppColors.dullBlack,
                ),
                child: DropdownSearch<BasicAssetListModel>(
                  items: _basicAssetList,
                  itemAsString: (BasicAssetListModel? search) =>
                      search.toString(),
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
                            fontSize:
                                sizingInformation.safeBlockHorizontal * 3.7,
                          ),
                        ),
                      );
                    },
                  ),
                  dropdownDecoratorProps: DropDownDecoratorProps(
                    dropdownSearchDecoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: "Selection of Vehicle",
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
                    if (newValue == null ||
                        newValue.plateNo == "Selection of Vehicle") {
                      showNavigateButton = false;
                      return;
                    } else {
                      if (newValue != null && newValue != _selectedBasicAsset) {
                        setState(() {
                          _selectedBasicAsset = newValue;
                        });
                        _getAssetCurrentLocation(_selectedBasicAsset.assetId);
                        this._socketStatus();
                        showNavigateButton = true;
                      }
                    }
                  },
                ),
              ),
            ),
            SizedBox(
              height: sizingInformation.safeBlockHorizontal * 1,
            ),
          ],
        ),
      ),
    );
  }

  Widget _assetGroupListDropDown(SizingInformation sizingInformation) {
    return WhiteContainerWidget(
      sizingInformation: sizingInformation,
      verticalMargin: 3,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            Container(
              height: sizingInformation.safeBlockHorizontal * 11,
              child: Theme(
                data: Theme.of(context).copyWith(
                  primaryColor: AppColors.dullBlack,
                  focusColor: AppColors.dullBlack,
                ),
                child: DropdownSearch<BasicGroupListModel>(
                  items: _basicGroupList,
                  itemAsString: (BasicGroupListModel? search) =>
                      search.toString(),
                  compareFn: (item1, item2) => item1.groupId == item2.groupId,
                  popupProps: PopupProps.menu(
                    showSelectedItems: true,
                    showSearchBox: true,
                    searchFieldProps: TextFieldProps(
                      decoration: InputDecoration(
                        labelText: 'Search Group',
                        hintText: 'Type to search...',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                    itemBuilder:
                        (context, BasicGroupListModel item, bool isSelected) {
                      return ListTile(
                        title: Text(
                          item.groupName,
                          style: TextStyle(
                            color: AppColors.black,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'CeraPro Regular',
                            fontSize:
                                sizingInformation.safeBlockHorizontal * 3.7,
                          ),
                        ),
                      );
                    },
                  ),
                  dropdownDecoratorProps: DropDownDecoratorProps(
                    dropdownSearchDecoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: "Selection of Group",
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
                  onChanged: (BasicGroupListModel? newValue) {
                    showNavigateButton = false;
                    print("This is the new value $newValue");
                    if (newValue == null ||
                        newValue.groupName == "Select Group") {
                      setState(() {
                        _basicAssetList = [
                          BasicAssetListModel(
                              assetId: '', plateNo: 'Selection of Vehicle')
                        ];
                      });
                      return;
                    } else {
                      setState(() {
                        _selectedGroup = newValue;
                        _basicAssetList = [
                          BasicAssetListModel(
                              assetId: '', plateNo: 'Selection of Vehicle')
                        ];
                        _currentAssetStatusModel = null;
                      });
                      _fetchData(_selectedGroup.groupId);
                      //_fetchCurrentLocationByGroup(_selectedGroup.groupId);
                      // _getAssetCurrentLocation(_selectedBasicAsset.assetId);
                    }
                  },
                ),
              ),
            ),
            SizedBox(
              height: sizingInformation.safeBlockHorizontal * 1,
            ),
          ],
        ),
      ),
    );
  }

  Widget _assetStatusContainer(SizingInformation sizingInformation) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Expanded(
              flex: 2,
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                ),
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
                          color: AssetListMethod.assetStatusColor(
                              _currentAssetStatusModel
                                      ?.latestLocationModel!.status ??
                                  ""),
                          size: sizingInformation.safeBlockHorizontal * 3.7,
                        ),
                        SizedBox(
                          width: sizingInformation.safeBlockHorizontal * 2,
                        ),
                        Text(
                          _currentAssetStatusModel
                                  ?.latestLocationModel?.status ??
                              'Status',
                          style: TextStyle(
                            fontSize: sizingInformation.safeBlockHorizontal * 4,
                            color: AssetListMethod.assetStatusColor(
                                _currentAssetStatusModel
                                        ?.latestLocationModel!.status ??
                                    ""),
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
                      _currentAssetStatusModel?.date ?? 'No vehicle selected',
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
                      _currentAssetStatusModel?.time ?? '',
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
                      _currentAssetStatusModel?.consumption != null
                          ? '${_currentAssetStatusModel?.consumption} Liters'
                          : 'No vehicle selected',
                      style: TextStyle(
                        fontSize: sizingInformation.safeBlockHorizontal * 3.7,
                        color: _currentAssetStatusModel?.consumption != null
                            ? AppColors.black
                            : AppColors.lightGrey,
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
                      _currentAssetStatusModel?.distance != null
                          ? '${_currentAssetStatusModel?.distance} km'
                          : 'No vehicle selected',
                      style: TextStyle(
                        fontSize: sizingInformation.safeBlockHorizontal * 3.7,
                        color: _currentAssetStatusModel?.distance != null
                            ? AppColors.black
                            : AppColors.lightGrey,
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
        if (_currentAssetStatusModel?.latestLocationModel?.formattedAddress !=
            null)
          SizedBox(
            height: 10,
          ),
        if (_currentAssetStatusModel?.latestLocationModel?.formattedAddress !=
            null)
          Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.silver,
              borderRadius: BorderRadius.all(Radius.circular(8)),
            ),
            width: sizingInformation.safeBlockHorizontal * 100,
            padding: EdgeInsets.symmetric(
              vertical: sizingInformation.safeBlockHorizontal * 4,
              horizontal: sizingInformation.safeBlockHorizontal * 4,
            ),
            child: Text(
              _currentAssetStatusModel?.latestLocationModel?.formattedAddress ??
                  '',
              style: TextStyle(
                fontSize: sizingInformation.safeBlockHorizontal * 3.7,
                color: AppColors.black,
                fontFamily: 'CeraPro Regular',
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
      ],
    );
  }

  Widget _mapContainer(SizingInformation sizingInformation) {
    return Container(
      height: sizingInformation.safeBlockHorizontal * 100,
      width: sizingInformation.safeBlockHorizontal * 100,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.all(Radius.circular(5)),
            child: GoogleMap(
                mapType: _currentMapType,
                initialCameraPosition: MapMethods.mapInitialPosition(),
                onMapCreated: (GoogleMapController googleMapController) => {
                      setState(() {
                        _mapController.complete(googleMapController);
                      })
                    },
                markers: Set.of(_markers),
                zoomGesturesEnabled: true,
                gestureRecognizers: Set()
                  ..add(Factory<PanGestureRecognizer>(
                      () => PanGestureRecognizer()))),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 8.0, right: 8, top: 8),
            child: Container(
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.only(
                  left: 8.0,
                  right: 8,
                ),
                child: DropdownButton<MapType>(
                  value: _currentMapType,
                  onChanged: (MapType? newMapType) {
                    if (newMapType != null) {
                      setState(() {
                        _currentMapType = newMapType; // Update map type
                      });
                    }
                  },
                  items: [
                    DropdownMenuItem(
                      value: MapType.normal,
                      child: Text('Normal'),
                    ),
                    DropdownMenuItem(
                      value: MapType.satellite,
                      child: Text('Satellite'),
                    ),
                    DropdownMenuItem(
                      value: MapType.terrain,
                      child: Text('Terrain'),
                    ),
                    DropdownMenuItem(
                      value: MapType.hybrid,
                      child: Text('Hybrid'),
                    ),
                  ],
                  isExpanded: false, // Make dropdown take full width
                  dropdownColor: Colors.white, // Background color of dropdown
                  style: TextStyle(color: Colors.black, fontSize: 16),
                ),
              ),
            ),
          ),
          if (showNavigateButton && Platform.isIOS)
            Positioned(
                bottom: 10.0,
                right: 100.0,
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        navigateToVehicle();
                      },
                      child: Container(
                        height: 45,
                        width: 45,
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(color: Colors.black, width: 0.2),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey
                                  .withOpacity(0.5), // Grey color with opacity
                              blurRadius: 8, // Softens the shadow
                              spreadRadius: 2, // Makes the shadow bigger
                              offset: Offset(0,
                                  4), // Position of the shadow, you can adjust (0, 4) for all sides shadow
                            ),
                          ],
                        ),
                        child: Image.asset(
                          "assets/images/navigation.png",
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        openMapAtLocation();
                      },
                      child: Container(
                        height: 45,
                        width: 45,
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(color: Colors.black, width: 0.2),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey
                                  .withOpacity(0.5), // Grey color with opacity
                              blurRadius: 8, // Softens the shadow
                              spreadRadius: 2, // Makes the shadow bigger
                              offset: Offset(0,
                                  4), // Position of the shadow, you can adjust (0, 4) for all sides shadow
                            ),
                          ],
                        ),
                        child: Image.asset(
                          "assets/images/maps.png",
                        ),
                      ),
                    ),
                  ],
                )
                // ElevatedButton(
                //   onPressed: () {
                //     navigateToVehicle();
                //   },
                //   child: Text("Navigate to ${_selectedBasicAsset.plateNo}"),
                // ),
                ),
        ],
      ),
    );
  }

  void navigateToVehicle() async {
    final url =
        'comgooglemaps://?daddr=${_currentAssetStatusModel?.latestLocationModel?.latitude},${_currentAssetStatusModel?.latestLocationModel?.longitude}&directionsmode=driving';
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    } else {
      final fallbackUrl =
          'https://maps.google.com/?daddr=${_currentAssetStatusModel?.latestLocationModel?.latitude},${_currentAssetStatusModel?.latestLocationModel?.longitude}&directionsmode=driving';
      if (await canLaunchUrl(Uri.parse(fallbackUrl))) {
        await launchUrl(Uri.parse(fallbackUrl));
      } else {
        print("Could not launch Google Maps");
      }
    }
  }

  void openMapAtLocation() async {
    final latitude = _currentAssetStatusModel?.latestLocationModel?.latitude;
    final longitude = _currentAssetStatusModel?.latestLocationModel?.longitude;

    if (latitude != null && longitude != null) {
      final url = 'comgooglemaps://?q=$latitude,$longitude';

      // Check if the URL can be launched
      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(Uri.parse(url));
      } else {
        final fallbackUrl = 'https://maps.google.com/?q=$latitude,$longitude';

        // Fallback if the comgooglemaps scheme is not supported
        if (await canLaunchUrl(Uri.parse(fallbackUrl))) {
          await launchUrl(Uri.parse(fallbackUrl));
        } else {
          print("Could not open Google Maps");
        }
      }
    } else {
      print("Invalid location data");
    }
  }
}
