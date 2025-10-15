import 'package:connexistechnologies/models/asset_list_model.dart';
import 'package:connexistechnologies/models/basic_asset_list_model.dart';
import 'package:connexistechnologies/models/current_asset_status_model.dart';
import 'package:connexistechnologies/partials/background_partial.dart';
import 'package:connexistechnologies/partials/footer_partial.dart';
import 'package:connexistechnologies/partials/header_partial.dart';
import 'package:connexistechnologies/screens/asset/asset_detail_screen.dart';
import 'package:connexistechnologies/screens/map/map_methods.dart';
import 'package:connexistechnologies/screens/report/report_main_screen.dart';
import 'package:connexistechnologies/services/asset_service.dart';
import 'package:connexistechnologies/services/socketio_service.dart';
import 'package:connexistechnologies/utilities/storage/secure_storage.dart';
import 'package:connexistechnologies/values/colors.dart';
import 'package:connexistechnologies/widgets/asset_list_tile.dart';
import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:connexistechnologies/widgets/info_label.dart';
import 'package:connexistechnologies/widgets/white_container.dart';
import 'package:flutter/material.dart';

import '../../utilities/core/global_variable.dart';
import '../home/home_screen.dart';
import 'asset_list_screen_method.dart';

class AssetListScreen extends StatefulWidget {
  static const id = '/asset_list_screen';

  @override
  _AssetListScreenState createState() => _AssetListScreenState();
}

class _AssetListScreenState extends State<AssetListScreen> {
  final SecureStorage storage = SecureStorage();
  final AssetService _assetService = AssetService();
  List<AssetListModel> _allAssets = [];
  List<AssetListModel> _filteredAssets = [];
  Map<String, int> _summary = AssetListMethod.initSummaryData();
  SocketIoService _socketIoService = SocketIoService();
  String _currentStatusFilter = MapMethods.assetTotal;
  TextEditingController _searchFilterController = TextEditingController();
  bool showAppBar = true;
  ScrollController scrollController = ScrollController();
  String username = '';

  @override
  void initState() {
    super.initState();
    scrollController.addListener(() {
      if (scrollController.offset > 110) {
        setState(() {
          showAppBar = false;
        });
      } else {
        setState(() {
          showAppBar = true;
        });
      }
    });
    _fetchData();
  }

  @override
  void dispose() {
    super.dispose();
    _socketIoService.cancelEchoSubscription(
        screen: "asset list screen cancelEchoSubscription");
  }

  void _fetchData() async {
    final name = await storage.readStore('username');
    _assetService.summary().then((value) {
      setState(() {
        _summary = value.map((key, dynamic val) => MapEntry(key, val as int));
      });
    });
    _assetService.list().then((value) {
      setState(() {
        _allAssets = value!;
        _filteredAssets = value;
      });
      _connectSocket();
    });
    setState(() {
      username = name;
    });
  }

  void _connectSocket() async {
    await _socketIoService.instance();
    this._socketStatus();

    _socketIoService.listenToEvent(event: GlobalVariable.socketChannelReceiver);
    _socketIoService.socket.on(GlobalVariable.socketChannelReceiver, (data) {
      _socketListener(data);
    });
  }

  void _socketStatus() async {
    List<BasicAssetListModel> assets = [];
    for (AssetListModel asset in _allAssets) {
      if (asset.asset!.assetId != '') {
        assets.add(BasicAssetListModel(assetId: asset.asset!.assetId));
      }
    }
    _socketIoService.emitAssets(assets);
  }

  void _socketListener(List<dynamic> data) {
    print("asset screen");
    if (!mounted) return;
    CurrentAssetStatusModel socketLocation =
        CurrentAssetStatusModel.fromDynamicDataList(data).list!.first;
    updateAsset(socketLocation);
  }

  void updateAsset(CurrentAssetStatusModel socketData) {
    Map<String, dynamic> updatedData = AssetListMethod.updateAssetStatusInList(
      _allAssets,
      _filteredAssets,
      socketData,
      _currentStatusFilter,
      _searchFilterController.text.isNotEmpty,
    );

    if (updatedData['oldStatus'] != updatedData['newStatus']) {
      updatedData['oldStatus'] =
          updatedData['oldStatus'] == MapMethods.assetNoGPS
              ? 'noGPS'
              : updatedData['oldStatus'].toLowerCase();
      updatedData['newStatus'] =
          updatedData['newStatus'] == MapMethods.assetNoGPS
              ? 'noGPS'
              : updatedData['newStatus'].toLowerCase();

      setState(() {
        _summary[updatedData['oldStatus']] =
            (_summary[updatedData['oldStatus']] ?? 0) - 1;
        _summary[updatedData['newStatus']] =
            (_summary[updatedData['newStatus']] ?? 0) + 1;
      });
    }

    setState(() {
      _allAssets = updatedData['allAssets'];
      _filteredAssets = updatedData['filteredAssets'];
    });
  }

  @override
  Widget build(BuildContext context) {
    _assetService.context = context;
    return BaseWidget(builder: (context, sizingInformation) {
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
                      activeStatusButton: true,
                      showAppBar: showAppBar,
                    ),
                    if (showAppBar == true)
                      _summaryContainer(sizingInformation),
                    _contentContainer(sizingInformation),
                  ],
                ),
                if (_filteredAssets.length < 2)
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: FooterPartial(
                      sizingInformation: sizingInformation,
                      homeActive: true,
                      profileActive: false,
                      supportActive: false,
                    ),
                  ),
              ],
            ),
          ),
        ),
      );
    });
  }

  Widget _summaryContainer(SizingInformation sizingInformation) {
    return Container(
      height: sizingInformation.blockSizeVertical * 20,
      child: WhiteContainerWidget(
        sizingInformation: sizingInformation,
        verticalMargin: 3,
        child: Column(
          children: [
            TextField(
              maxLines: 1,
              controller: _searchFilterController,
              style: TextStyle(
                fontSize: sizingInformation.fonts.fourteen,
              ),
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: 'Search Vehicle and Enter',
                hintStyle: TextStyle(
                  fontSize: sizingInformation.safeBlockHorizontal * 4,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'CeraPro Regular',
                ),
                prefixIcon: Icon(
                  Icons.search,
                  color: AppColors.dullBlack,
                  size: sizingInformation.fonts.fourteen,
                ),
              ),
              onChanged: (text) => {
                _currentStatusFilter = MapMethods.assetTotal,
                _filteredAssets = AssetListMethod.filterAssets(_allAssets,
                    search: _searchFilterController.text),
                setState(() => _filteredAssets),
              },
            ),
            Padding(
              padding: EdgeInsets.only(
                top: sizingInformation.safeBlockVertical * 2,
              ),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => {
                      _currentStatusFilter = MapMethods.assetTotal,
                      _filteredAssets = AssetListMethod.filterAssets(
                        _allAssets,
                        search: _searchFilterController.text,
                        status: MapMethods.assetTotal,
                      ),
                      setState(() => _filteredAssets),
                    },
                    child: InfoLabel(
                      sizingInformation: sizingInformation,
                      no: _summary['total'] ?? 0,
                      title: 'Total',
                      titleColor: AppColors.seaGreen,
                      onTap: () {
                        _currentStatusFilter = MapMethods.assetTotal;
                        _filteredAssets = AssetListMethod.filterAssets(
                          _allAssets,
                          search: _searchFilterController.text,
                          status: MapMethods.assetTotal,
                        );
                        setState(() => _filteredAssets);
                      },
                    ),
                  ),
                  GestureDetector(
                    onTap: () => {
                      _currentStatusFilter = MapMethods.assetStop,
                      _filteredAssets = AssetListMethod.filterAssets(
                        _allAssets,
                        search: _searchFilterController.text,
                        status: MapMethods.assetStop,
                      ),
                      setState(() => _filteredAssets),
                    },
                    child: InfoLabel(
                      sizingInformation: sizingInformation,
                      no: _summary['stop'] ?? 0,
                      title: 'Stop',
                      titleColor: AppColors.primary,
                      onTap: () {
                        _currentStatusFilter = MapMethods.assetStop;
                        _filteredAssets = AssetListMethod.filterAssets(
                          _allAssets,
                          search: _searchFilterController.text,
                          status: MapMethods.assetStop,
                        );
                        setState(() => _filteredAssets);
                      },
                    ),
                  ),
                  GestureDetector(
                    onTap: () => {
                      _currentStatusFilter = MapMethods.assetMoving,
                      _filteredAssets = AssetListMethod.filterAssets(
                        _allAssets,
                        search: _searchFilterController.text,
                        status: MapMethods.assetMoving,
                      ),
                      setState(() => _filteredAssets),
                    },
                    child: InfoLabel(
                      sizingInformation: sizingInformation,
                      no: _summary['moving'] ?? 0,
                      title: 'Moving',
                      titleColor: AppColors.brightGreen,
                      onTap: () {
                        _currentStatusFilter = MapMethods.assetMoving;
                        _filteredAssets = AssetListMethod.filterAssets(
                          _allAssets,
                          search: _searchFilterController.text,
                          status: MapMethods.assetMoving,
                        );
                        setState(() => _filteredAssets);
                      },
                    ),
                  ),
                  GestureDetector(
                    onTap: () => {
                      _currentStatusFilter = MapMethods.assetIdle,
                      _filteredAssets = AssetListMethod.filterAssets(
                        _allAssets,
                        search: _searchFilterController.text,
                        status: MapMethods.assetIdle,
                      ),
                      setState(() => _filteredAssets),
                    },
                    child: InfoLabel(
                      sizingInformation: sizingInformation,
                      no: _summary['idle'] ?? 0,
                      title: 'Idle',
                      titleColor: AppColors.yellow,
                      onTap: () {
                        _currentStatusFilter = MapMethods.assetIdle;
                        _filteredAssets = AssetListMethod.filterAssets(
                          _allAssets,
                          search: _searchFilterController.text,
                          status: MapMethods.assetIdle,
                        );
                        setState(() => _filteredAssets);
                      },
                    ),
                  ),
                  GestureDetector(
                    onTap: () => {
                      _currentStatusFilter = MapMethods.assetNR,
                      _filteredAssets = AssetListMethod.filterAssets(
                        _allAssets,
                        search: _searchFilterController.text,
                        status: MapMethods.assetNR,
                      ),
                      setState(() => _filteredAssets),
                    },
                    child: InfoLabel(
                      sizingInformation: sizingInformation,
                      no: _summary['nr'] ?? 0,
                      title: 'NR',
                      titleColor: AppColors.info,
                      onTap: () {
                        _currentStatusFilter = MapMethods.assetNR;
                        _filteredAssets = AssetListMethod.filterAssets(
                          _allAssets,
                          search: _searchFilterController.text,
                          status: MapMethods.assetNR,
                        );
                        setState(() => _filteredAssets);
                      },
                    ),
                  ),
                  GestureDetector(
                    onTap: () => {
                      _currentStatusFilter = MapMethods.assetNoGPS,
                      _filteredAssets = AssetListMethod.filterAssets(
                        _allAssets,
                        search: _searchFilterController.text,
                        status: MapMethods.assetNoGPS,
                      ),
                      setState(() => _filteredAssets),
                    },
                    child: InfoLabel(
                      sizingInformation: sizingInformation,
                      no: _summary['noGPS'] ?? 0,
                      title: 'NoGPS',
                      titleColor: AppColors.blueGrey,
                      onTap: () {
                        _currentStatusFilter = MapMethods.assetNoGPS;
                        _filteredAssets = AssetListMethod.filterAssets(
                          _allAssets,
                          search: _searchFilterController.text,
                          status: MapMethods.assetNoGPS,
                        );
                        setState(() => _filteredAssets);
                      },
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _contentContainer(SizingInformation sizingInformation) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.only(
          top: sizingInformation.blockSizeVertical * 2,
        ),
        color: AppColors.dullWhite,
        child: ListView.builder(
          scrollDirection: Axis.vertical,
          controller: scrollController,
          itemCount:
              _filteredAssets.isNotEmpty ? _filteredAssets.length + 1 : 0,
          itemBuilder: (BuildContext context, int index) {
            if (index == _filteredAssets.length) {
              if (_filteredAssets.length > 1) {
                return FooterPartial(
                  sizingInformation: sizingInformation,
                  homeActive: true,
                  profileActive: false,
                  supportActive: false,
                );
              } else {
                return SizedBox(
                    height: sizingInformation.safeAreaHorizontal * 1);
              }
            }
            return AssetListTile(
              sizingInformation: sizingInformation,
              date: _filteredAssets[index].latestLocationModel?.date ?? "NA",
              time: _filteredAssets[index].latestLocationModel?.time ?? "NA",
              assetSource: AssetListMethod.assetStatusImage(
                  _filteredAssets[index].latestLocationModel?.status ?? "NA"),
              plateNo: _filteredAssets[index].asset?.plateNo ?? "NA",
              speed: _filteredAssets[index].latestLocationModel?.speed ?? 0,
              address: _filteredAssets[index]
                      .latestLocationModel
                      ?.formattedAddress ??
                  "NA",
              onPressedReport: () => Navigator.pushNamed(
                context,
                ReportMainScreen.id,
                arguments: _filteredAssets[index].asset!.assetId,
              ),
              onPressedDetail: () => Navigator.pushNamed(
                context,
                AssetDetailScreen.id,
                arguments: _filteredAssets[index].asset!.assetId,
              ),
            );
          },
        ),
      ),
    );
  }
}
