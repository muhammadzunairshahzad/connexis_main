import 'package:connexistechnologies/models/asset_detail_model.dart';
import 'package:connexistechnologies/partials/footer_partial.dart';
import 'package:connexistechnologies/partials/header_partial.dart';
import 'package:connexistechnologies/services/asset_service.dart';
import 'package:connexistechnologies/utilities/storage/secure_storage.dart';
import 'package:connexistechnologies/values/colors.dart';
import 'package:connexistechnologies/widgets/asset_detail_tile.dart';
import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:flutter/material.dart';

class AssetDetailScreen extends StatefulWidget {
  static const id = '/asset_detail_screen';

  final String assetId;

  AssetDetailScreen({required this.assetId});

  @override
  _AssetDetailScreenState createState() => _AssetDetailScreenState();
}

class _AssetDetailScreenState extends State<AssetDetailScreen> {
  final SecureStorage secureStorage = SecureStorage();
  final AssetService _assetService = AssetService();
  String username = '';
  AssetDetailModel _assetDetailModel = AssetDetailModel();
  bool showAppBar = true;
  ScrollController scrollController = ScrollController();

  @override
  void initState() {
    _fetchData();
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
  }

  Future<void> _fetchData() async {
    final name = await secureStorage.readStore('username');
    name.toString();
    _assetDetailModel = await _assetService.detail(widget.assetId);
    setState(() {
      username = name;
    });
  }

  @override
  Widget build(BuildContext context) {
    _assetService.context = context;
    return BaseWidget(builder: (context, sizingInformation) {
      return Scaffold(
        backgroundColor: AppColors.primary,
        body: SafeArea(
          child: Column(
            children: [
              HeaderPartial(
                sizingInformation: sizingInformation,
                activeStatusButton: true,
                showAppBar: showAppBar,
              ),
              _contentContainer(sizingInformation),
            ],
          ),
        ),
      );
    });
  }

  Widget _contentContainer(SizingInformation sizingInformation) {
    return Expanded(
      child: Container(
        // width: sizingInformation.safeBlockHorizontal * 100,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(40),
            topRight: Radius.circular(40),
          ),
          color: AppColors.dullWhite,
        ),
        margin: EdgeInsets.only(
          top: sizingInformation.safeBlockVertical * 1,
        ),
        padding: EdgeInsets.only(
          top: sizingInformation.safeBlockVertical * 5,
          // bottom: sizingInformation.safeBlockVertical * 3,
        ),
        child: ListView(
          controller: scrollController,
          children: [
            showAppBar
                ? Container()
                : SizedBox(
                    height: 90,
                  ),
            AssetDetailTile(
              sizingInformation: sizingInformation,
              // icon: Icons.access_time,
              icon: Icons.access_time,
              iconColor: AppColors.grey,
              label: 'Date Time:',
              value: _assetDetailModel.receivingDateTime ?? '--',
            ),
            AssetDetailTile(
              sizingInformation: sizingInformation,
              icon: Icons.speed,
              iconColor: AppColors.green,
              label: 'Speed:',
              value: '${_assetDetailModel.speed} km/h' ?? '--',
            ),
            AssetDetailTile(
              sizingInformation: sizingInformation,
              icon: Icons.wifi_tethering,
              iconColor: AppColors.blueGrey,
              label: 'Satellites:',
              value: _assetDetailModel.satellite ?? '--',
            ),
            AssetDetailTile(
              sizingInformation: sizingInformation,
              icon: Icons.location_on,
              iconColor: AppColors.primary,
              label: 'Location:',
              value: _assetDetailModel.address ?? '--',
            ),
            AssetDetailTile(
              sizingInformation: sizingInformation,
              icon: Icons.signal_cellular_alt,
              iconColor: AppColors.yellow,
              label: 'GSM Signal:',
              value: _assetDetailModel.gsmSignal ?? '--',
            ),
            AssetDetailTile(
              sizingInformation: sizingInformation,
              icon: Icons.power_settings_new,
              iconColor: AppColors.brightPurple,
              label: 'Ignition:',
              value: _assetDetailModel.ignition ?? '--',
            ),
            AssetDetailTile(
              sizingInformation: sizingInformation,
              icon: Icons.power_outlined,
              iconColor: AppColors.seaGreen,
              label: 'Main Power:',
              value: _assetDetailModel.mainPower ?? '--',
            ),
            AssetDetailTile(
              sizingInformation: sizingInformation,
              icon: Icons.local_gas_station_outlined,
              iconColor: AppColors.brightGreen,
              label: 'Fuel Level:',
              value: _assetDetailModel.fuelLevel ?? '--',
            ),
            FooterPartial(
              sizingInformation: sizingInformation,
              homeActive: true,
              profileActive: false,
              supportActive: false,
            )
          ],
        ),
      ),
    );
  }
}
