import 'dart:async';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:connexistechnologies/firebase/push_nofitications.dart';
import 'package:connexistechnologies/models/basic_asset_list_model.dart';
import 'package:connexistechnologies/models/current_asset_status_model.dart';
import 'package:connexistechnologies/models/latest.location.model.dart';
import 'package:connexistechnologies/models/promotion_model.dart';
import 'package:connexistechnologies/models/week_driving_score_model.dart';
import 'package:connexistechnologies/models/week_mileage_fuel_model.dart';
import 'package:connexistechnologies/partials/background_partial.dart';
import 'package:connexistechnologies/partials/footer_partial.dart';
import 'package:connexistechnologies/partials/header_partial.dart';
import 'package:connexistechnologies/screens/asset/asset_list_screen_method.dart';
import 'package:connexistechnologies/screens/follow/follow_screen.dart';
import 'package:connexistechnologies/screens/history/history_screen.dart';
import 'package:connexistechnologies/screens/home/home_screen_methods.dart';
import 'package:connexistechnologies/screens/home/widgets/HomeBarContainerWidget.dart';
import 'package:connexistechnologies/screens/home/widgets/asset_status_container.dart';
import 'package:connexistechnologies/screens/home/widgets/frequent_tile_widget.dart';
import 'package:connexistechnologies/screens/home/widgets/fuel_status_item_widget.dart';
import 'package:connexistechnologies/screens/home/widgets/home_bar_2_widget.dart';
import 'package:connexistechnologies/screens/home/widgets/home_mileage_container.dart';
import 'package:connexistechnologies/screens/home/widgets/tab_button_widget.dart';
import 'package:connexistechnologies/screens/map/map_methods.dart';
import 'package:connexistechnologies/screens/report/report_main_screen.dart';
import 'package:connexistechnologies/services/basic_listing_service.dart';
import 'package:connexistechnologies/services/dashboard_service.dart';
import 'package:connexistechnologies/services/map_service.dart';
import 'package:connexistechnologies/services/prmotion_service.dart';
import 'package:connexistechnologies/services/socketio_service.dart';
import 'package:connexistechnologies/utilities/storage/secure_storage.dart';
import 'package:connexistechnologies/values/colors.dart';
import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:connexistechnologies/widgets/white_container.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

import '../../models/basic_group_model.dart';
import '../../services/auth_service.dart';
import '../../services/base_service.dart';
import '../../services/basic_list_group_service.dart';
import '../../values/styles.dart';

class HomeScreen extends StatefulWidget {
  static const String id = '/home';

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final SecureStorage _secureStorage = SecureStorage();
  final BasicListingService _basicListingService = BasicListingService();
  final DashboardService _dashboardService = DashboardService();
  final DashboardService _dashboardService2 = DashboardService();
  final MapService _mapService = MapService();
  final PromotionService _promotionService = PromotionService();
  final BasicListGroupService _basicListGroupService = BasicListGroupService();
  final PushNotificationsManager _pushNotificationsManager =
      PushNotificationsManager();
  bool showAppBar = true;
  ScrollController scrollController = ScrollController();
  String username = '';
  List<BasicAssetListModel> _basicAssetList = [
    BasicAssetListModel(assetId: '', plateNo: 'Selection of Vehicle')
  ];
  List<BasicGroupListModel> _basicGroupList = [
    BasicGroupListModel(groupId: '', groupName: 'Select Group')
  ];
  late BasicAssetListModel _selectedBasicAsset;
  late BasicGroupListModel _selectedGroup;
  LatestLocationModel _latestLocationModel = new LatestLocationModel();
  CurrentAssetStatusModel? _currentAssetStatusModel = CurrentAssetStatusModel();

  WeekDrivingScoreModel _week1DrivingScoreModel = WeekDrivingScoreModel();
  WeekDrivingScoreModel _week2DrivingScoreModel = WeekDrivingScoreModel();
  WeekDrivingScoreModel _week3DrivingScoreModel = WeekDrivingScoreModel();
  WeekDrivingScoreModel _week4DrivingScoreModel = WeekDrivingScoreModel();
  WeekDrivingScoreModel _totalDrivingScoreModel = WeekDrivingScoreModel();

  WeekMileageFuelModel _week1MileageModel = WeekMileageFuelModel();
  WeekMileageFuelModel _week2MileageModel = WeekMileageFuelModel();
  WeekMileageFuelModel _week3MileageModel = WeekMileageFuelModel();
  WeekMileageFuelModel _week4MileageModel = WeekMileageFuelModel();

  WeekMileageFuelModel _week1FuelModel = WeekMileageFuelModel();
  WeekMileageFuelModel _week2FuelModel = WeekMileageFuelModel();
  WeekMileageFuelModel _week3FuelModel = WeekMileageFuelModel();
  WeekMileageFuelModel _week4FuelModel = WeekMileageFuelModel();

  List<PromotionModel> _promotionModel = [];
  int _currentSliderImageIndex = 0;
  String _activeActivity = 'driving-score';
  bool _mileageDataFetched = false;
  bool _fuelDataFetched = false;
  SocketIoService _socketIoService = SocketIoService();
  TextEditingController searchController = TextEditingController();
  late String filter;
  var formattedDate = "";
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
    super.initState();
    _pushNotificationsManager.init();
    _selectedBasicAsset = _basicAssetList[0];
    // this._fetchAssets();
    _fetchGroup();
    this._getPromotions();
    searchController.addListener(() {
      setState(() {
        filter = searchController.text;
      });
    });
  }

  @override
  void dispose() {
    super.dispose();

    _socketIoService.cancelEchoSubscription(
        screen: "home screen cancelEchoSubscription");
    searchController.dispose();
  }
  //
  // Future<void> _fetchAssets() async {
  //   await _secureStorage.readStore('username');
  //   _basicAssetList.addAll(await _basicListingService.assets());
  //   setState(() {
  //     _basicAssetList = _basicAssetList;
  //   });
  //   _connectSocket();
  // }

  void _socketListener(List<dynamic> data) {
    print("home screen");
    if (!mounted) return;
    CurrentAssetStatusModel? socketLocation =
        CurrentAssetStatusModel.fromDynamicDataList(data).list?.first;
    if (_selectedBasicAsset.assetId ==
        socketLocation?.latestLocationModel?.asset?.assetId) {
      _dashboardService.assetStatus(_selectedBasicAsset.assetId).then((value) {
        setState(() {
          _currentAssetStatusModel =
              CurrentAssetStatusModel.fromDynamicData(value);
        });
      });
      _updateAssetData(socketLocation!);
    }
  }

  void _updateAssetData(CurrentAssetStatusModel socketData) {
    print("Latest Location Model: ${_latestLocationModel.fuel}");
    LatestLocationModel? location = socketData.latestLocationModel;
    var dateTime = DateTime.parse(location?.receivingDateTime ?? "");
    var localDateTime = dateTime.toLocal();
    formattedDate = DateFormat('EEEE dd MMMM yyyy').format(localDateTime) +
        ' at ' +
        DateFormat('hh:mm a').format(localDateTime);
    setState(() {
      _latestLocationModel.speedFormat = (location!.speed.toString() + 'km/h');
      _latestLocationModel.status =
          MapMethods.extractStatus(location.trackerIO, location.speed);

      _latestLocationModel.odoReading =
          MapMethods.odoReading(location.trackerIO);
      _latestLocationModel.fuel = MapMethods.fuelLevel(location.trackerIO);
    });
  }

  Future<void> _connectSocket() async {
    await _socketIoService.instance();
    _socketIoService.emitAssets([]);
    _socketIoService.listenToEvent().listen((data) {
      _socketListener(data);
    });
  }

  void _socketStatus() async {
    List<BasicAssetListModel> selectedAsset = [_selectedBasicAsset];
    _socketIoService.emitAssets(selectedAsset);
  }

  void _resetObjects() {
    _mileageDataFetched = false;
    _fuelDataFetched = false;
    _activeActivity = 'driving-score';
    _week1DrivingScoreModel = WeekDrivingScoreModel();
    _week2DrivingScoreModel = WeekDrivingScoreModel();
    _week3DrivingScoreModel = WeekDrivingScoreModel();
    _week4DrivingScoreModel = WeekDrivingScoreModel();

    _week1MileageModel = WeekMileageFuelModel();
    _week2MileageModel = WeekMileageFuelModel();
    _week3MileageModel = WeekMileageFuelModel();
    _week4MileageModel = WeekMileageFuelModel();

    _week1FuelModel = WeekMileageFuelModel();
    _week2FuelModel = WeekMileageFuelModel();
    _week3FuelModel = WeekMileageFuelModel();
    _week4FuelModel = WeekMileageFuelModel();

    _totalDrivingScoreModel = WeekDrivingScoreModel();
  }

  void _getLatestLocation() async {
    _latestLocationModel = new LatestLocationModel();
    _dashboardService.latestLocation(_selectedBasicAsset.assetId).then((value) {
      if (value != null) {
        setState(() {
          _latestLocationModel = LatestLocationModel.fromDynamicData(value);
        });
      }
    });
  }

  void _getAssetStatus() async {
    this._resetObjects();
    _currentAssetStatusModel = CurrentAssetStatusModel();
    if (_selectedBasicAsset != _basicAssetList[0]) {
      _dashboardService.assetStatus(_selectedBasicAsset.assetId).then((value) {
        setState(() {
          _currentAssetStatusModel =
              CurrentAssetStatusModel.fromDynamicData(value);
        });
      });
    }
  }

  void _getDrivingScoreReport() async {
    _dashboardService
        .weekDrivingScore(_selectedBasicAsset.assetId, weekNo: '4')
        .then((week1Response) {
      setState(() {
        _week1DrivingScoreModel = week1Response;
        _week1DrivingScoreModel.loading = true;
        _totalDrivingScoreModel = WeekDrivingScoreModel(
            weekAvgRating: _week1DrivingScoreModel.weekAvgRating,
            overSpeeding: _week1DrivingScoreModel.overSpeeding,
            idleScore: _week1DrivingScoreModel.idleScore,
            corneringScore: _week1DrivingScoreModel.corneringScore,
            brakingScore: _week1DrivingScoreModel.brakingScore);
      });
    });
    _dashboardService
        .weekDrivingScore(_selectedBasicAsset.assetId, weekNo: '3')
        .then((week2Response) {
      setState(() {
        _week2DrivingScoreModel = week2Response;
        _week2DrivingScoreModel.loading = true;
      });
    });
    _dashboardService
        .weekDrivingScore(_selectedBasicAsset.assetId, weekNo: '2')
        .then((week3Response) {
      setState(() {
        _week3DrivingScoreModel = week3Response;
        _week3DrivingScoreModel.loading = true;
      });
    });
    _dashboardService
        .weekDrivingScore(_selectedBasicAsset.assetId, weekNo: '1')
        .then((week4Response) {
      setState(() {
        _week4DrivingScoreModel = week4Response;
        _week4DrivingScoreModel.loading = true;
      });
    });
  }

  void _getWeeklyMileageReport() async {
    if (_mileageDataFetched == false) {
      _mileageDataFetched = true;
      _dashboardService2
          .weeklyMileage(_selectedBasicAsset.assetId, weekNo: '4', loader: true)
          .then((week1Response) => {
                setState(() {
                  _week1MileageModel = week1Response;
                  _week1MileageModel.loading = true;
                })
              });
      _dashboardService2
          .weeklyMileage(_selectedBasicAsset.assetId, weekNo: '3')
          .then((week2Response) {
        setState(() {
          _week2MileageModel = week2Response;
          _week2MileageModel.loading = true;
        });
      });
      _dashboardService2
          .weeklyMileage(_selectedBasicAsset.assetId, weekNo: '2')
          .then((week3Response) {
        setState(() {
          _week3MileageModel = week3Response;
          _week3MileageModel.loading = true;
        });
      });
      _dashboardService2
          .weeklyMileage(_selectedBasicAsset.assetId, weekNo: '1')
          .then((week4Response) {
        setState(() {
          _week4MileageModel = week4Response;
          _week4MileageModel.loading = true;
        });
      });
    }
  }

  void _getWeeklyFuelReport() async {
    if (_fuelDataFetched == false) {
      _fuelDataFetched = true;
      _dashboardService2
          .weeklyFuelConsumption(_selectedBasicAsset.assetId,
              weekNo: '4', loader: true)
          .then((week1Response) => {
                setState(() {
                  _week1FuelModel = week1Response;
                  _week1FuelModel.loading = true;
                })
              });
      _dashboardService2
          .weeklyFuelConsumption(_selectedBasicAsset.assetId, weekNo: '3')
          .then((week2Response) {
        setState(() {
          _week2FuelModel = week2Response;
          _week2FuelModel.loading = true;
        });
      });
      _dashboardService2
          .weeklyFuelConsumption(_selectedBasicAsset.assetId, weekNo: '2')
          .then((week3Response) {
        setState(() {
          _week3FuelModel = week3Response;
          _week3FuelModel.loading = true;
        });
      });
      _dashboardService2
          .weeklyFuelConsumption(_selectedBasicAsset.assetId, weekNo: '1')
          .then((week4Response) {
        setState(() {
          _week4FuelModel = week4Response;
          _week4FuelModel.loading = true;
        });
      });
    }
  }

  void _getPromotions() async {
    _promotionService.context = context;

    this._resetObjects();
    _promotionService.get().then((List<PromotionModel> value) {
      setState(() => _promotionModel = value);
    });
  }

//---------------------GROUP WORKING---------------------
  Future<void> _fetchGroup() async {
    await _secureStorage.readStore('username');
    _basicGroupList.addAll(await _basicListGroupService.groups());
    setState(() {
      _basicGroupList = _basicGroupList;
      print(
          "==============================API LENGTH====================${_basicGroupList.length}");
    });
  }

  Future<void> _fetchData(String groupId) async {
    _basicAssetList
        .addAll(await _basicListGroupService.assetsByGroups(groupId));
    setState(() {
      _basicAssetList = _basicAssetList;
    });

    _connectSocket();
  }

  final AuthService _authService = AuthService();
  final BaseService _baseService = BaseService();
  @override
  Widget build(BuildContext context) {
    _baseService.context = context;
    _basicListingService.context = context;
    _dashboardService.context = context;
    _dashboardService2.context = context;
    _basicListGroupService.context = context;
    _mapService.context = context;
    _authService.context = context;
    // _pushNotificationsManager.context = context;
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
            _searchAssetGroupContainer(sizingInformation),
            if (_basicAssetList.length > 1)
              _searchAssetContainer(sizingInformation),
            _bodyContent(sizingInformation),
            FooterPartial(
              sizingInformation: sizingInformation,
              homeActive: true,
              profileActive: false,
              supportActive: false,
            ),
          ],
        ),
      ),
    );
  }

  Widget _bodyContent(SizingInformation sizingInformation) {
    return Container(
      color: AppColors.dullWhite,
      padding: EdgeInsets.symmetric(
          horizontal: sizingInformation.safeBlockHorizontal * 7),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _statusOfAssetContainer(sizingInformation),
          SizedBox(
            height: sizingInformation.safeBlockHorizontal * 6,
          ),
          _buttonContainer(sizingInformation),
          _fuelTankStatusContainer(sizingInformation),
          // if (_week1DrivingScoreModel.weekAvgRating != null)
          _activityContainer(sizingInformation),
          // _frequentLocationContainer(sizingInformation),
          if (_promotionModel.length > 0) _promotionSlider(sizingInformation),
          if (_totalDrivingScoreModel.weekAvgRating != null)
            _drivingScoreContainer(sizingInformation),
          if (_totalDrivingScoreModel.weekAvgRating != null)
            _violationContainer(sizingInformation),
          SizedBox(
            height: sizingInformation.safeBlockHorizontal * 8,
          ),
          // _workingHoursContainer(sizingInformation),
        ],
      ),
    );
  }

  Widget _searchAssetGroupContainer(SizingInformation sizingInformation) {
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
                        _latestLocationModel.asset = null;
                        _currentAssetStatusModel = null;
                      });
                      _fetchData(_selectedGroup.groupId);
                    }
                    //_fetchCurrentLocationByGroup(_selectedGroup.groupId);
                    // _getAssetCurrentLocation(_selectedBasicAsset.assetId);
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

  Widget _searchAssetContainer(SizingInformation sizingInformation) {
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
                        newValue.plateNo == "Select Vehicle") {
                      return;
                    } else {
                      if (newValue != null && newValue != _selectedBasicAsset) {
                        setState(() {
                          _selectedBasicAsset = newValue;
                        });
                        if (_selectedBasicAsset.assetId != '') {
                          this._getLatestLocation();
                          this._getAssetStatus();
                          this._getDrivingScoreReport();
                          this._socketStatus();
                        }
                      }
                    }
                  },
                ),
              ),
            ),
            SizedBox(
              height: sizingInformation.safeBlockHorizontal * 1,
            ),
            if (_latestLocationModel.asset?.plateNo != null)
              vehicleDetail(sizingInformation: sizingInformation)
          ],
        ),
      ),
    );
  }

  Widget vehicleDetail(
      {required SizingInformation sizingInformation, VoidCallback? onPress}) {
    return GestureDetector(
      onTap: () {
        _currentAssetStatusModel?.latestLocationModel?.asset?.assetId =
            _selectedBasicAsset.assetId;
        _currentAssetStatusModel?.latestLocationModel?.asset?.plateNo =
            _selectedBasicAsset.plateNo!;
        Navigator.pushNamed(
          context,
          FollowScreen.id,
          arguments: _currentAssetStatusModel,
        );
      },
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: Text(_latestLocationModel.formattedAddress ?? "N/A",
                style: Styles.descriptionStyle(sizingInformation)),
          ),
          SizedBox(
            height: sizingInformation.safeBlockHorizontal * 5,
          ),
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width / 2.85,
                  child: Text(
                    _latestLocationModel.asset?.plateNo ?? "N/A",
                    softWrap: true,
                    style: TextStyle(
                      fontSize: sizingInformation.safeBlockHorizontal * 4.4,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: AssetListMethod.assetStatusColor(
                            _latestLocationModel.status ?? "Nr"),
                        shape: BoxShape.circle,
                      ),
                      padding: EdgeInsets.all(
                        sizingInformation.safeBlockHorizontal * 1,
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          shape: BoxShape.circle,
                        ),
                        padding: EdgeInsets.all(
                          sizingInformation.safeBlockHorizontal * 0.5,
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            color: AssetListMethod.assetStatusColor(
                                _latestLocationModel.status ?? "Nr"),
                            shape: BoxShape.circle,
                          ),
                          padding: EdgeInsets.all(
                              sizingInformation.safeBlockHorizontal * 1),
                          child: FaIcon(
                            FontAwesomeIcons.key,
                            color: AppColors.white,
                            size: sizingInformation.safeBlockHorizontal * 3,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: sizingInformation.safeBlockHorizontal * 2,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Speed ${_latestLocationModel.speedFormat}',
                          style: TextStyle(
                            fontSize:
                                sizingInformation.safeBlockHorizontal * 3.7,
                            color: AssetListMethod.assetStatusColor(
                                _latestLocationModel.status ?? "Nr"),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(
                          height: sizingInformation.safeBlockHorizontal * 0.2,
                        ),
                        Text(
                          'Status: ${_latestLocationModel.status}',
                          style: TextStyle(
                            color: AppColors.info,
                            fontSize:
                                sizingInformation.safeBlockHorizontal * 3.5,
                          ),
                        )
                      ],
                    ),
                  ],
                )
              ],
            ),
          ),
          SizedBox(
            height: sizingInformation.safeBlockHorizontal * 3,
          ),
        ],
      ),
    );
  }

  Widget _statusOfAssetContainer(SizingInformation sizingInformation) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: sizingInformation.safeBlockHorizontal * 4,
        ),
        Text(
          'Status of Vehicle',
          style: TextStyle(
            fontSize: sizingInformation.safeBlockHorizontal * 4.4,
            fontWeight: FontWeight.bold,
          ),
        ),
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
              icon: Icons.speed,
              iconColor: AppColors.primary,
              iconSize: 6.7,
              label: 'Mileage',
              value: '${_currentAssetStatusModel?.distance ?? '--'} km',
              showError: _selectedBasicAsset.assetId == '',
            ),
            AssetStatusWidget(
              sizingInformation: sizingInformation,
              isPrimary: false,
              isFirst: false,
              isLast: false,
              icon: FontAwesomeIcons.carSide,
              iconColor: AppColors.grey,
              iconSize: 6.7,
              label: 'Odo Reading',
              value: '${_latestLocationModel.odoReading ?? '--'} km',
              showError: _selectedBasicAsset.assetId == '',
            ),
            AssetStatusWidget(
              sizingInformation: sizingInformation,
              isPrimary: false,
              isFirst: false,
              isLast: true,
              icon: FontAwesomeIcons.mugHot,
              iconColor: AppColors.orange,
              iconSize: 6.7,
              label: 'Consumption',
              value: '${_currentAssetStatusModel?.consumption ?? '--'} ltr',
              showError: _selectedBasicAsset.assetId == '',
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
              icon: Icons.local_gas_station_outlined,
              iconColor: AppColors.brightGreen,
              iconSize: 6.7,
              label: 'Fuel',
              value: '${_latestLocationModel.fuel ?? '--'} ltr',
              showError: _selectedBasicAsset.assetId == '',
            ),
            AssetStatusWidget(
              sizingInformation: sizingInformation,
              isPrimary: false,
              isFirst: false,
              isLast: false,
              icon: FontAwesomeIcons.temperatureLow,
              iconColor: AppColors.seaGreen,
              iconSize: 6.7,
              label: 'Temperature',
              value: '${_latestLocationModel.temperature ?? '--'} C',
              showError: _selectedBasicAsset.assetId == '',
            ),
            AssetStatusWidget(
              sizingInformation: sizingInformation,
              isPrimary: false,
              isFirst: false,
              isLast: true,
              icon: FontAwesomeIcons.doorOpen,
              iconColor: AppColors.brightPurple,
              iconSize: 6.7,
              label: 'Door',
              value: _latestLocationModel.door ?? '--',
              showError: _selectedBasicAsset.assetId == '',
            ),
          ],
        ),
      ],
    );
  }

  Widget _buttonContainer(SizingInformation sizingInformation) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          height: sizingInformation.safeBlockVertical * 5.5,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(6)),
            color: AppColors.silver,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22),
            child: Center(
              child: GestureDetector(
                onTap: () {
                  if (_selectedBasicAsset.assetId == '' ||
                      _selectedBasicAsset.assetId.isEmpty) {
                    HomeScreenMethods.showNoVehicleSelectError(context);
                  } else {
                    _currentAssetStatusModel?.latestLocationModel?.asset
                        ?.assetId = "${_selectedBasicAsset.assetId}";
                    _currentAssetStatusModel?.latestLocationModel?.asset
                        ?.plateNo = _selectedBasicAsset.plateNo!;
                    print(_currentAssetStatusModel
                        ?.latestLocationModel?.asset?.assetId);
                    print(_selectedBasicAsset.assetId);
                    print(_currentAssetStatusModel
                        ?.latestLocationModel?.asset?.plateNo);
                    print(_selectedBasicAsset.plateNo!);
                    Navigator.pushNamed(
                      context,
                      FollowScreen.id,
                      arguments: _currentAssetStatusModel,
                    );
                  }
                },
                child: Text(
                  'Follow',
                  style: TextStyle(
                    fontSize: sizingInformation.safeBlockHorizontal * 4,
                    fontFamily: 'CeraPro Regular',
                  ),
                ),
              ),
            ),
          ),
        ),
        Container(
          height: sizingInformation.safeBlockVertical * 5.5,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(6)),
            color: AppColors.silver,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22),
            child: Center(
              child: GestureDetector(
                onTap: () {
                  if (_selectedBasicAsset != _basicAssetList[0]) {
                    print(_selectedBasicAsset);
                    Navigator.pushNamed(
                      context,
                      HistoryScreen.id,
                      arguments: _selectedBasicAsset != _basicAssetList[0]
                          ? _selectedBasicAsset
                          : null,
                    );
                  } else {
                    HomeScreenMethods.showNoVehicleSelectError(context);
                  }
                },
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
        Container(
          height: sizingInformation.safeBlockVertical * 5.5,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(6)),
            color: AppColors.silver,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22),
            child: Center(
              child: GestureDetector(
                onTap: () {
                  if (_selectedBasicAsset != _basicAssetList[0])
                    Navigator.pushNamed(
                      context,
                      ReportMainScreen.id,
                      arguments: _selectedBasicAsset != _basicAssetList[0]
                          ? _selectedBasicAsset.assetId
                          : null,
                    );
                  else {
                    HomeScreenMethods.showNoVehicleSelectError(context);
                  }
                },
                child: Text(
                  'Reports',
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

  Widget _fuelTankStatusContainer(SizingInformation sizingInformation) {
    return GestureDetector(
      onTap: () {
        if (_currentAssetStatusModel?.consumption == null) {
          HomeScreenMethods.showNoVehicleSelectError(context);
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: sizingInformation.safeBlockHorizontal * 6,
          ),
          Text(
            'Fuel Tank Status',
            style: TextStyle(
              fontSize: sizingInformation.safeBlockHorizontal * 4.4,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(
            height: sizingInformation.safeBlockHorizontal * 5,
          ),
          WhiteContainerWidget(
            sizingInformation: sizingInformation,
            horizontalMargin: 0,
            child: Column(
              children: [
                FuelStatusItemWidget(
                    sizingInformation: sizingInformation,
                    iconColor: AppColors.primary,
                    label: 'Tank Volume',
                    value:
                        // '${_currentAssetStatusModel?.latestLocationModel?.fuel ?? '--'} ltr',
                        '${_latestLocationModel.fuel ?? '0'} ltr'),
                FuelStatusItemWidget(
                  sizingInformation: sizingInformation,
                  iconColor: AppColors.brightGreen,
                  label: 'Filling IN',
                  value:
                      '${_currentAssetStatusModel?.systemFilling ?? '--'} ltr',
                ),
                FuelStatusItemWidget(
                  sizingInformation: sizingInformation,
                  iconColor: AppColors.yellow,
                  label: 'Pouring Off',
                  value: '${_currentAssetStatusModel?.pouring ?? '--'} ltr',
                ),
                FuelStatusItemWidget(
                  sizingInformation: sizingInformation,
                  iconColor: AppColors.blueGrey,
                  label: 'Consumption',
                  value: '${_currentAssetStatusModel?.consumption ?? '--'} ltr',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _activityContainer(SizingInformation sizingInformation) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: sizingInformation.safeBlockHorizontal * 6,
        ),
        Text(
          'Overall Activity (Last 4 Weeks)',
          style: TextStyle(
            fontSize: sizingInformation.safeBlockHorizontal * 4.4,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(
          height: sizingInformation.safeBlockHorizontal * 5,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GestureDetector(
              onTap: () {
                if (_selectedBasicAsset.assetId == '') {
                  HomeScreenMethods.showNoVehicleSelectError(context);
                } else {
                  setState(() {
                    _activeActivity = 'driving-score';
                  });
                }
              },
              child: HomeTabButtonWidget(
                sizingInformation: sizingInformation,
                bgColor: _activeActivity == 'driving-score'
                    ? AppColors.primary
                    : AppColors.silver,
                label: 'Driving Score',
                labelColor: _activeActivity == 'driving-score'
                    ? AppColors.white
                    : AppColors.black,
              ),
            ),
            GestureDetector(
              onTap: () {
                if (_selectedBasicAsset.assetId == '') {
                  HomeScreenMethods.showNoVehicleSelectError(context);
                } else {
                  setState(() {
                    _activeActivity = 'mileage';
                  });

                  this._getWeeklyMileageReport();
                }
              },
              child: HomeTabButtonWidget(
                sizingInformation: sizingInformation,
                bgColor: _activeActivity == 'mileage'
                    ? AppColors.darkYellow
                    : AppColors.silver,
                label: 'Mileage',
                labelColor: _activeActivity == 'mileage'
                    ? AppColors.white
                    : AppColors.black,
              ),
            ),
            GestureDetector(
              onTap: () {
                if (_selectedBasicAsset.assetId == '') {
                  HomeScreenMethods.showNoVehicleSelectError(context);
                } else {
                  setState(() {
                    _activeActivity = 'fuel';
                  });

                  this._getWeeklyFuelReport();
                }
              },
              child: HomeTabButtonWidget(
                sizingInformation: sizingInformation,
                bgColor: _activeActivity == 'fuel'
                    ? AppColors.brightGreen
                    : AppColors.silver,
                label: 'Fuel',
                labelColor: _activeActivity == 'fuel'
                    ? AppColors.white
                    : AppColors.black,
              ),
            ),
          ],
        ),
        SizedBox(
          height: sizingInformation.safeBlockHorizontal * 4,
        ),
        Column(
          children: [
            if (_activeActivity == 'mileage')
              HomeBarContainerWidget(
                sizingInformation: sizingInformation,
                highlightColor: AppColors.darkYellow,
                weekOneLoaded: _week1MileageModel.loading ?? false,
                weekOneValue: _week1MileageModel.totalWeekDistance ?? 0,
                weekOneBarLabel: '${_week1MileageModel.weekAvgDistance}',
                weekOneBottomLabel: 'Week 1',
                weekOneBottomLabelInfo1: _week1MileageModel.weekMonth ?? "N/A",
                weekOneBottomLabelInfo2:
                    '${_week1MileageModel.weekStartDay} - ${_week1MileageModel.weekEndDay}',
                weekTwoLoaded: _week2MileageModel.loading ?? false,
                weekTwoValue: _week2MileageModel.totalWeekDistance ?? 0,
                weekTwoBarLabel: '${_week2MileageModel.weekAvgDistance}',
                weekTwoBottomLabel: 'Week 2',
                weekTwoBottomLabelInfo1: _week2MileageModel.weekMonth ?? "N/A",
                weekTwoBottomLabelInfo2:
                    '${_week2MileageModel.weekStartDay} - ${_week2MileageModel.weekEndDay}',
                weekThreeLoaded: _week3MileageModel.loading ?? false,
                weekThreeValue: _week3MileageModel.totalWeekDistance ?? 0,
                weekThreeBarLabel: '${_week3MileageModel.weekAvgDistance}',
                weekThreeBottomLabel: 'Week 3',
                weekThreeBottomLabelInfo1:
                    _week3MileageModel.weekMonth ?? "N/A",
                weekThreeBottomLabelInfo2:
                    '${_week3MileageModel.weekStartDay} - ${_week3MileageModel.weekEndDay}',
                weekFourLoaded: _week4MileageModel.loading ?? false,
                weekFourValue: _week4MileageModel.totalWeekDistance ?? 0,
                weekFourBarLabel: '${_week4MileageModel.weekAvgDistance}',
                weekFourBottomLabel: 'Week 4',
                weekFourBottomLabelInfo1: _week4MileageModel.weekMonth ?? "N/A",
                weekFourBottomLabelInfo2:
                    '${_week4MileageModel.weekStartDay} - ${_week4MileageModel.weekEndDay}',
                weekTotalBottomLabel: 'Total',
                weekTotalBottomLabelInfo1: '',
                weekTotalBottomLabelInfo2: '',
              ),
            if (_activeActivity == 'fuel')
              HomeBarContainerWidget(
                  sizingInformation: sizingInformation,
                  highlightColor: AppColors.brightGreen,
                  weekOneLoaded: _week1FuelModel.loading ?? false,
                  weekOneValue: _week1FuelModel.totalWeekFuelConsumption ?? 0,
                  weekOneBarLabel: '${_week1FuelModel.weekAvgFuelConsumption}',
                  weekOneBottomLabel: 'Week 1',
                  weekOneBottomLabelInfo1: _week1FuelModel.weekMonth ?? "N/A",
                  weekOneBottomLabelInfo2:
                      '${_week1FuelModel.weekStartDay} - ${_week1FuelModel.weekEndDay}',
                  weekTwoLoaded: _week2FuelModel.loading ?? false,
                  weekTwoValue: _week2FuelModel.totalWeekFuelConsumption ?? 0,
                  weekTwoBarLabel: '${_week2FuelModel.weekAvgFuelConsumption}',
                  weekTwoBottomLabel: 'Week 2',
                  weekTwoBottomLabelInfo1: _week2FuelModel.weekMonth ?? "N/A",
                  weekTwoBottomLabelInfo2:
                      '${_week2FuelModel.weekStartDay} - ${_week2FuelModel.weekEndDay}',
                  weekThreeLoaded: _week3FuelModel.loading ?? false,
                  weekThreeValue: _week3FuelModel.totalWeekFuelConsumption ?? 0,
                  weekThreeBarLabel:
                      '${_week3FuelModel.weekAvgFuelConsumption}',
                  weekThreeBottomLabel: 'Week 3',
                  weekThreeBottomLabelInfo1: _week3FuelModel.weekMonth ?? "N/A",
                  weekThreeBottomLabelInfo2:
                      '${_week3FuelModel.weekStartDay} - ${_week3FuelModel.weekEndDay}',
                  weekFourLoaded: _week4FuelModel.loading ?? false,
                  weekFourValue: _week4FuelModel.totalWeekFuelConsumption ?? 0,
                  weekFourBarLabel: '${_week4FuelModel.weekAvgFuelConsumption}',
                  weekFourBottomLabel: 'Week 4',
                  weekFourBottomLabelInfo1: _week4FuelModel.weekMonth ?? "N/A",
                  weekFourBottomLabelInfo2:
                      '${_week4FuelModel.weekStartDay} - ${_week4FuelModel.weekEndDay}',
                  weekTotalBottomLabel: 'Total',
                  weekTotalBottomLabelInfo1: '',
                  weekTotalBottomLabelInfo2: ''),
            if (_activeActivity == 'driving-score')
              HomeBarContainerWidget(
                sizingInformation: sizingInformation,
                highlightColor: AppColors.primary,
                weekOneLoaded: _week1DrivingScoreModel.loading ?? false,
                weekOneValue: _week1DrivingScoreModel.weekAvgRating ?? 0,
                weekOneBottomLabelInfo1:
                    _week1DrivingScoreModel.weekMonth ?? "N/A",
                weekOneBottomLabelInfo2:
                    '${_week1DrivingScoreModel.weekStartDay} - ${_week1DrivingScoreModel.weekEndDay}',
                weekOneBottomLabel: 'Week 1',
                weekTwoLoaded: _week2DrivingScoreModel.loading ?? false,
                weekTwoValue: _week2DrivingScoreModel.weekAvgRating ?? 0,
                weekTwoBottomLabel: 'Week 2',
                weekTwoBottomLabelInfo1:
                    _week2DrivingScoreModel.weekMonth ?? "N/A",
                weekTwoBottomLabelInfo2:
                    '${_week2DrivingScoreModel.weekStartDay} - ${_week2DrivingScoreModel.weekEndDay}',
                weekThreeLoaded: _week3DrivingScoreModel.loading ?? false,
                weekThreeValue: _week3DrivingScoreModel.weekAvgRating ?? 0,
                weekThreeBottomLabel: 'Week 3',
                weekThreeBottomLabelInfo1:
                    _week3DrivingScoreModel.weekMonth ?? "N/A",
                weekThreeBottomLabelInfo2:
                    '${_week3DrivingScoreModel.weekStartDay} - ${_week3DrivingScoreModel.weekEndDay}',
                weekFourLoaded: _week4DrivingScoreModel.loading ?? false,
                weekFourValue: _week4DrivingScoreModel.weekAvgRating ?? 0,
                weekFourBottomLabel: 'Week 4',
                weekFourBottomLabelInfo1:
                    _week4DrivingScoreModel.weekMonth ?? "N/A",
                weekFourBottomLabelInfo2:
                    '${_week4DrivingScoreModel.weekStartDay} - ${_week4DrivingScoreModel.weekEndDay}',
                weekTotalValue: 0,
                weekTotalBottomLabel: 'Avg',
                weekTotalBottomLabelInfo1: '',
                weekTotalBottomLabelInfo2: '',
                isAvg: true,
              ),
          ],
        ),
        SizedBox(
          height: sizingInformation.safeBlockHorizontal * 5,
        ),
      ],
    );
  }

  Widget _frequentLocationContainer(SizingInformation sizingInformation) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Most Frequent Location',
          style: TextStyle(
            fontSize: sizingInformation.safeBlockHorizontal * 4.4,
            fontWeight: FontWeight.bold,
            fontFamily: 'CeraPro Regular',
            color: AppColors.info,
          ),
        ),
        SizedBox(
          height: sizingInformation.safeBlockHorizontal * 5,
        ),
        WhiteContainerWidget(
          sizingInformation: sizingInformation,
          horizontalMargin: 0,
          verticalPadding: 6,
          horizontalPadding: 4,
          child: Column(
            children: [
              HomeFrequentTileWidget(
                sizingInformation: sizingInformation,
                label1: '350, Johar town Block F1, Lahore',
                label2: '45',
              ),
              Divider(
                height: sizingInformation.safeBlockHorizontal * 10,
                thickness: sizingInformation.safeBlockHorizontal * 0.3,
                color: AppColors.silver,
              ),
              HomeFrequentTileWidget(
                sizingInformation: sizingInformation,
                label1: '350, Johar town Block F1, Lahore',
                label2: '45',
              ),
              Divider(
                height: sizingInformation.safeBlockHorizontal * 10,
                thickness: sizingInformation.safeBlockHorizontal * 0.3,
                color: AppColors.silver,
              ),
              HomeFrequentTileWidget(
                sizingInformation: sizingInformation,
                label1: '350, Johar town Block F1, Lahore',
                label2: '45',
              ),
              Divider(
                height: sizingInformation.safeBlockHorizontal * 10,
                thickness: sizingInformation.safeBlockHorizontal * 0.3,
                color: AppColors.silver,
              ),
              HomeFrequentTileWidget(
                sizingInformation: sizingInformation,
                label1: '350, Johar town Block F1, Lahore',
                label2: '45',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _promotionSlider(SizingInformation sizingInformation) {
    return Column(
      children: [
        Container(
          color: Colors.grey[200],
          height: sizingInformation.safeBlockVertical * 45,
          width: sizingInformation.screenWidth,
          padding: EdgeInsets.zero,
          child: CarouselSlider(
            items: _promotionModel
                .map<Widget>((item) => Container(
                    child: ClipRRect(
                        borderRadius: BorderRadius.all(Radius.circular(5.0)),
                        child: Image.network(
                          item.imagePath,
                          width: sizingInformation.safeBlockVertical * 90,
                          fit: BoxFit.contain,
                        ))))
                .toList(),
            options: CarouselOptions(
              height: sizingInformation.safeBlockVertical * 80,
              enableInfiniteScroll: false,
              enlargeCenterPage: true,
              aspectRatio: 3.0,
              viewportFraction: 1,
              onPageChanged: (index, reason) {
                setState(() {
                  _currentSliderImageIndex = index;
                });
              },
            ),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: _promotionModel.map((obj) {
            int index = _promotionModel.indexOf(obj);
            return Container(
              width: 8.0,
              height: 8.0,
              margin: EdgeInsets.symmetric(vertical: 10.0, horizontal: 2.0),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _currentSliderImageIndex == index
                    ? AppColors.primary
                    : AppColors.grey,
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _drivingScoreContainer(SizingInformation sizingInformation) {
    return Column(
      children: [
        SizedBox(
          height: sizingInformation.safeBlockHorizontal * 4,
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            'Driving Score',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: sizingInformation.safeBlockHorizontal * 4.4,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(
          height: sizingInformation.safeBlockHorizontal * 5,
        ),
        WhiteContainerWidget(
          sizingInformation: sizingInformation,
          horizontalMargin: 0,
          child: Container(
            // transform: Matrix4.translationValues(
            //   0.0,
            //   -(sizingInformation.safeBlockHorizontal * 14),
            //   0.0,
            // ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: _totalDrivingScoreModel.weekAvgRating! > 85
                            ? AppColors.brightGreen
                            : AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                      padding: EdgeInsets.all(
                          sizingInformation.safeBlockHorizontal * 2),
                      child: Icon(
                        _totalDrivingScoreModel.weekAvgRating! > 85
                            ? Icons.sentiment_satisfied
                            : Icons.sentiment_dissatisfied,
                        color: AppColors.white,
                        size: sizingInformation.safeBlockHorizontal * 8,
                      ),
                    ),
                    CircularPercentIndicator(
                      radius: sizingInformation.safeBlockHorizontal * 25,
                      lineWidth: sizingInformation.safeBlockHorizontal * 5,
                      reverse: true,
                      percent: 0.01 *
                          double.parse(_totalDrivingScoreModel.weekAvgRating!
                              .toStringAsFixed(0)),
                      center: Text(
                          "${_totalDrivingScoreModel.weekAvgRating?.toStringAsFixed(0)}%",
                          style: Styles.headingStyle(sizingInformation)),
                      progressColor: AppColors.info2,
                      backgroundColor: AppColors.white,
                      circularStrokeCap: CircularStrokeCap.butt,
                      animation: true,
                      widgetIndicator: Align(
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.white,
                          ),
                          padding: EdgeInsets.all(
                              sizingInformation.safeBlockHorizontal * 1.5),
                          child: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.orange,
                            ),
                            width: sizingInformation.safeBlockHorizontal * 3.8,
                          ),
                        ),
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.info2,
                        shape: BoxShape.circle,
                      ),
                      padding: EdgeInsets.all(
                          sizingInformation.safeBlockHorizontal * 2),
                      child: Icon(
                        Icons.arrow_upward,
                        color: AppColors.white,
                        size: sizingInformation.safeBlockHorizontal * 8,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: sizingInformation.safeBlockHorizontal * 5,
                ),
                Text(
                    _totalDrivingScoreModel.weekAvgRating! > 85
                        ? 'You Are Driving Safely Please Keep IT UP'
                        : 'Please Control "OVER SPEED" To Ensure Your Safety',
                    textAlign: TextAlign.center,
                    style: Styles.descriptionStyle(sizingInformation)),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _violationContainer(SizingInformation sizingInformation) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: sizingInformation.safeBlockHorizontal * 6,
        ),
        Text('Violations', style: Styles.headingStyle(sizingInformation)),
        SizedBox(
          height: sizingInformation.safeBlockHorizontal * 5,
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            HomeBar2Widget(
              sizingInformation: sizingInformation,
              bgColor: AppColors.primary,
              label: 'Over Speed',
              labelColor: AppColors.info2,
              value: num.parse(
                  _totalDrivingScoreModel.overSpeeding!.toStringAsFixed(2)),
              valueColor: AppColors.primary,
            ),
            SizedBox(
              width: sizingInformation.safeBlockHorizontal * 2,
            ),
            HomeBar2Widget(
              sizingInformation: sizingInformation,
              bgColor: AppColors.yellow,
              label: 'Excess Idling',
              labelColor: AppColors.info2,
              value: num.parse(
                  _totalDrivingScoreModel.idleScore!.toStringAsFixed(2)),
              valueColor: AppColors.yellow,
            ),
            SizedBox(
              width: sizingInformation.safeBlockHorizontal * 2,
            ),
            HomeBar2Widget(
              sizingInformation: sizingInformation,
              bgColor: AppColors.info2,
              label: 'Harsh Braking',
              labelColor: AppColors.info2,
              value: num.parse(
                  _totalDrivingScoreModel.brakingScore!.toStringAsFixed(2)),
              valueColor: AppColors.info2,
            ),
            SizedBox(
              width: sizingInformation.safeBlockHorizontal * 2,
            ),
            HomeBar2Widget(
              sizingInformation: sizingInformation,
              bgColor: AppColors.brightGreen,
              label: 'Harsh Cornering',
              labelColor: AppColors.info2,
              value: num.parse(
                  _totalDrivingScoreModel.corneringScore!.toStringAsFixed(2)),
              valueColor: AppColors.brightGreen,
            ),
          ],
        ),
      ],
    );
  }

  Widget _workingHoursContainer(SizingInformation sizingInformation) {
    return WhiteContainerWidget(
      sizingInformation: sizingInformation,
      horizontalMargin: 0,
      verticalPadding: 3,
      child: Column(
        children: [
          Row(
            children: [
              HomeMileageWidget(
                sizingInformation: sizingInformation,
                label: 'Business Hrs',
                operationalDays: 'Mon. to Sat.',
                hours: '960',
              ),
              HomeMileageWidget(
                sizingInformation: sizingInformation,
                label: 'Private Hrs',
                operationalDays: 'Mon. to Sat.',
                hours: '960',
              ),
            ],
          ),
          SizedBox(
            height: sizingInformation.safeBlockHorizontal * 3,
          ),
          RichText(
            text: TextSpan(
              text: 'Default Business Hours: ',
              style: TextStyle(
                color: AppColors.info,
                fontFamily: 'CeraPro Light',
                fontSize: sizingInformation.safeBlockHorizontal * 3.7,
                fontWeight: FontWeight.bold,
              ),
              children: <TextSpan>[
                TextSpan(
                  text: '9am - 5pm',
                  style: TextStyle(
                    fontFamily: 'CeraPro Bold',
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: sizingInformation.safeBlockHorizontal * 1,
          ),
        ],
      ),
    );
  }
}
