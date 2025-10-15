import 'dart:async';

import 'package:connexistechnologies/utilities/core/helper.dart';
import 'package:connexistechnologies/utilities/storage/secure_storage.dart';
import 'package:connexistechnologies/values/colors.dart';
import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:connexistechnologies/widgets/custom_tile.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:map_launcher/map_launcher.dart';

import '../../partials/background_partial.dart';
import '../../partials/footer_partial.dart';
import '../../partials/header_partial.dart';

class SupportScreen extends StatefulWidget {
  static const String id = '/support_screen';

  @override
  _SupportScreenState createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  final SecureStorage storage = SecureStorage();
  String username = '';
  late String greeting;

  @override
  void initState() {
    greeting = Helper.makeGreeting();
    _getName();
    super.initState();
  }

  void _launchMapsUrl() async {
    final availableMaps = await MapLauncher.installedMaps;
    //     availableMaps); // [AvailableMap { mapName: Google Maps, mapType: google }, ...]

    await availableMaps.first.showMarker(
      coords: Coords(31.4232851, 74.2176484),
      title: "Connexis Technologies PVT Ltd.",
    );
  }

  void _getName() async {
    username = await storage.readStore('username');
    setState(() {
      username = username;
    });
  }

  final Marker marker = const Marker(
    markerId: MarkerId('selected-location'),
    position: LatLng(31.4232851, 74.2176484),
    infoWindow: InfoWindow(
      title: "Connexis Technologies PVT Ltd.",
      snippet: 'Lat: 31.4232851, Long: 74.2176484',
    ),
    icon: BitmapDescriptor.defaultMarker, // Default red pin marker
  );
  Completer<GoogleMapController> mapController =
      Completer<GoogleMapController>();
  @override
  Widget build(BuildContext context) {
    return BaseWidget(builder: (context, sizingInformation) {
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
                    addNavigation: true,
                    showAppBar: true,
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                        ),
                        padding: EdgeInsets.only(
                          top: sizingInformation.safeBlockHorizontal * 1,
                          left: sizingInformation.safeBlockHorizontal * 1,
                          right: sizingInformation.safeBlockHorizontal * 1,
                          bottom: sizingInformation.safeBlockHorizontal * 5,
                        ),
                        child: Column(
                          children: [
                            Container(
                              height: sizingInformation.safeBlockVertical * 25,
                              width: double.infinity,
                              child: GestureDetector(
                                // onTap: _launchMapsUrl,
                                child: GoogleMap(
                                  initialCameraPosition: const CameraPosition(
                                    target: LatLng(31.4232851, 74.2176484),
                                    zoom: 17.4746,
                                  ),
                                  markers: {
                                    marker,
                                  },
                                  // markers: {marker},
                                  onMapCreated:
                                      (GoogleMapController controller) {
                                    mapController.complete(controller);
                                  },
                                ),
                              ),
                            ),
                            // Container(
                            //   height: sizingInformation.safeBlockVertical * 25,
                            //   width: double.infinity,
                            //   child: GestureDetector(
                            //     onTap: _launchMapsUrl,
                            //     child: Image.asset(
                            //       'assets/images/location-marker.png',
                            //       fit: BoxFit.fill,
                            //     ),
                            //   ),
                            // ),
                            Container(
                              alignment: Alignment.topLeft,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomTile(
                                    sizingInformation: sizingInformation,
                                    title: 'Connexis PVT LTD',
                                    subTitle:
                                        'House # 1201, Block C Lda Avenue Phase 1 Lda Avenue, Lahore, Punjab 54000',
                                  ),
                                  CustomTile(
                                    sizingInformation: sizingInformation,
                                    title: 'UAN',
                                    subTitle:
                                        '+92-42-38100900\n+92-42-34500786',
                                  ),
                                  CustomTile(
                                    sizingInformation: sizingInformation,
                                    title: 'Email',
                                    subTitle: 'info@connexistracking.com',
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  FooterPartial(
                    sizingInformation: sizingInformation,
                    homeActive: false,
                    profileActive: false,
                    supportActive: true,
                  ),
                ],
              )
            ],
          ),
        ),
      );
    });
  }
}
