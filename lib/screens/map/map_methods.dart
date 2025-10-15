import 'dart:math';
import 'package:connexistechnologies/models/current_asset_status_model.dart';
import 'package:connexistechnologies/models/latest.location.model.dart';
import 'package:connexistechnologies/values/asset_values.dart';
import 'package:connexistechnologies/values/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapMethods {
  static const String assetTotal = 'Total';
  static const String assetStop = 'Stop';
  static const String assetMoving = 'Moving';
  static const String assetIdle = 'Idle';
  static const String assetNR = 'Nr';
  static const String assetNoGPS = 'NoGPS';

  static CameraPosition mapInitialPosition({zoom = 12.4746}) {
    return CameraPosition(
      target: LatLng(31.456475, 74.283199),
      zoom: zoom,
    );
  }

  static Future<BitmapDescriptor> getCustomMarkerIcon(String assetPath) async {
    final ByteData data = await rootBundle.load(assetPath);
    final Uint8List bytes = data.buffer.asUint8List();
    return BitmapDescriptor.fromBytes(bytes);
  }

  static Future<BitmapDescriptor> generateImageMarker(
      dynamic trackerData) async {
    BitmapDescriptor icon =
        await getCustomMarkerIcon(AssetValues.redPin); // Default icon
    dynamic trackerIO;
    var speed;

    if (trackerData is LatestLocationModel) {
      trackerIO = trackerData.trackerIO;
      speed = trackerData.speed;
    } else {
      try {
        trackerIO = trackerData['tracker_io'];
        speed = trackerData['speed'];
      } on NoSuchMethodError {
        trackerIO = trackerData.latestLocationModel.trackerIO;
        speed = trackerData.latestLocationModel.speed;
      }
    }

    if (trackerIO != null) {
      if (speed > 5 &&
          trackerIO.firstWhere(
                  (element) =>
                      element['mapping_key_type'] == 1 &&
                      element['io_value'] == 1,
                  orElse: () => null) !=
              null) {
        icon = await getCustomMarkerIcon(AssetValues.greenPin);
      } else if (speed <= 5 &&
          trackerIO.firstWhere(
                  (element) =>
                      element['mapping_key_type'] == 1 &&
                      element['io_value'] == 1,
                  orElse: () => null) !=
              null) {
        icon = await getCustomMarkerIcon(AssetValues.yellowPin);
      }
    }

    return icon;
  }

  static Future<BitmapDescriptor> generateImageMarker2(
      dynamic trackerData) async {
    BitmapDescriptor icon = await BitmapDescriptor.fromAssetImage(
        ImageConfiguration(devicePixelRatio: 4.0), AssetValues.redPin);
    dynamic trackerIO;
    var speed;
    if (trackerData is LatestLocationModel) {
      trackerIO = trackerData.trackerIO;
      speed = trackerData.speed;
    } else {
      try {
        trackerIO = trackerData['tracker_io'];
        speed = trackerData['speed'];
      } on NoSuchMethodError {
        trackerIO = trackerData.latestLocationModel.trackerIO;
        speed = trackerData.latestLocationModel.speed;
      }
    }
    if (trackerIO != null) {
      if (speed > 5 &&
          trackerIO.firstWhere(
                  (element) =>
                      element['mapping_key_type'] == 1 &&
                      element['io_value'] == 1,
                  orElse: () => null) !=
              null) {
        icon = await BitmapDescriptor.fromAssetImage(
            ImageConfiguration(devicePixelRatio: 2.0), AssetValues.greenPin);
      } else if (speed <= 5 &&
          trackerIO.firstWhere(
                  (element) =>
                      element['mapping_key_type'] == 1 &&
                      element['io_value'] == 1,
                  orElse: () => null) !=
              null) {
        icon = await BitmapDescriptor.fromAssetImage(
            ImageConfiguration(devicePixelRatio: 2.0), AssetValues.yellowPin);
      }
    }

    return icon;
  }

  static String assetStatusInterpreter(int speed, dynamic trackerIO) {
    String status = MapMethods.assetStop;
    if (trackerIO != null) {
      if (speed > 5 &&
          trackerIO.firstWhere(
                  (element) =>
                      element['mapping_key_type'] == 1 &&
                      element['io_value'] == 1,
                  orElse: () => null) !=
              null) {
        status = MapMethods.assetMoving;
      } else if (speed <= 5 &&
          trackerIO.firstWhere(
                  (element) =>
                      element['mapping_key_type'] == 1 &&
                      element['io_value'] == 1,
                  orElse: () => null) !=
              null) {
        status = MapMethods.assetIdle;
      }
    }

    return status;
  }

  static Color getColorByAssetState(String state) {
    Color color = AppColors.primary;
    switch (state) {
      case MapMethods.assetMoving:
        color = AppColors.green;
        break;
      case MapMethods.assetIdle:
        color = AppColors.darkYellow;
        break;
    }

    return color;
  }

  static Future<Map<String, dynamic>> updateMarkerPosition(
      LatestLocationModel location, List<Marker> markers) async {
    LatLng latLng = LatLng(
      location.latitude!,
      location.longitude!,
    );
    CameraPosition newPosition = CameraPosition(
      target: latLng,
      tilt: 59.440717697143555,
      zoom: 18,
    );
    if (location.latitude! > 0 &&
        location.longitude! > 0 &&
        markers.length > 0) {
      final marker = markers.firstWhere(
        (element) => element.markerId == MarkerId(location.asset!.assetId),
        orElse: () => Marker(
          markerId: MarkerId('default'),
          position: LatLng(0, 0), // Provide a default position
          infoWindow: InfoWindow(title: 'Default Marker'),
          icon: BitmapDescriptor.defaultMarker,
        ),
      );

      BitmapDescriptor icon = await MapMethods.generateImageMarker(location);

      Marker _marker = Marker(
        markerId: marker.markerId,
        position: latLng,
        infoWindow: InfoWindow(title: marker.infoWindow.title),
        icon: icon,
      );

      int index = markers.indexWhere(
          (element) => element.markerId == MarkerId(location.asset!.assetId));
      markers[index] = _marker;
    }

    return {"markers": markers, "position": newPosition};
  }

  static Future<Marker> addMarker(
      {markerId, trackerData, required LatLng latLng, plateNo = 'info'}) async {
    late LatLng ltLg;

    BitmapDescriptor icon = await MapMethods.generateImageMarker(trackerData);
    Marker _marker = Marker(
      markerId: MarkerId(trackerData['vehicle_id']),
      position: latLng,
      infoWindow: InfoWindow(title: plateNo),
      icon: icon,
    );

    return _marker;
  }

  static CameraPosition newCameraPosition({
    LatLng? latLng,
    double? latitude,
    double? longitude,
    zoom = 16,
  }) {
    late LatLng ltLg;
    if (latLng == null) {
      ltLg = LatLng(
        latitude!,
        longitude!,
      );
    }

    CameraPosition newPosition = CameraPosition(
      target: latLng ?? ltLg,
      tilt: 59.440717697143555,
      zoom: zoom,
    );

    return newPosition;
  }

  static Future<Map<String, dynamic>> addAndRemoveMarker(List<Marker> markers,
      CurrentAssetStatusModel currentAssetStatusModel, String plateNo,
      {zoom = 18.0}) async {
    LatLng latLng = LatLng(
      currentAssetStatusModel.latestLocationModel!.latitude!,
      currentAssetStatusModel.latestLocationModel!.longitude!,
    );
    CameraPosition newPosition = CameraPosition(
      // bearing: 192.8334901395799,
      target: latLng,
      tilt: 59.440717697143555,
      zoom: zoom,
    );
    BitmapDescriptor icon =
        await MapMethods.generateImageMarker(currentAssetStatusModel);
    markers.add(
      Marker(
        markerId: MarkerId(
            currentAssetStatusModel.latestLocationModel!.asset!.assetId),
        position: latLng,
        infoWindow: InfoWindow(title: plateNo),
        // icon: BitmapDescriptor.defaultMarker,
        icon: icon,
      ),
    );

    return {"markers": markers, "newPosition": newPosition};
  }

  static LatLng calculateIntermediatePoint(
      LatLng point1, LatLng point2, double perc) {
    double lat1 = MapMethods.degreesToRadians(point1.latitude);
    double lng1 = MapMethods.degreesToRadians(point1.longitude);
    double lat2 = MapMethods.degreesToRadians(point2.latitude);
    double lng2 = MapMethods.degreesToRadians(point2.longitude);

    double deltaLat = lat2 - lat1;
    double deltaLng = lng2 - lng1;

    double calcA = sin(deltaLat / 2) * sin(deltaLat / 2) +
        cos(lat1) * cos(lat2) * sin(deltaLng / 2) * sin(deltaLng / 2);
    double calcB = 2 * atan2(sqrt(calcA), sqrt(1 - calcA));

    double A = sin((1 - perc) * calcB) / sin(calcB);
    double B = sin(perc * calcB) / sin(calcB);

    double x = A * cos(lat1) * cos(lng1) + B * cos(lat2) * cos(lng2);
    double y = A * cos(lat1) * sin(lng1) + B * cos(lat2) * sin(lng2);
    double z = A * sin(lat1) + B * sin(lat2);

    double lat3 = atan2(z, sqrt(x * x + y * y));
    double lng3 = atan2(y, x);

    return LatLng(radiansToDegrees(lat3), radiansToDegrees(lng3));
  }

  static double degreesToRadians(double degrees) {
    return degrees * (pi / 180);
  }

  static double radiansToDegrees(double radians) {
    return radians * (180 / pi);
  }

  static ignitionIO(trackerIO) {
    return trackerIO.firstWhere((element) => element['mapping_key_type'] == 1,
        orElse: () => null);
  }

  static ignition(trackerIO) {
    var ignitionIO = MapMethods.ignitionIO(trackerIO);
    return ignitionIO != null ? ignitionIO['io_value'] : 0;
  }

  static odoReadingIO(trackerIO) {
    try {
      return trackerIO.firstWhere((element) => element['mapping_key_type'] == 4,
          orElse: () => null);
    } catch (e) {
      print(e);
    }
  }

  static odoReading(trackerIO) {
    var odoReading = MapMethods.odoReadingIO(trackerIO);
    return odoReading != null ? odoReading['io_value'] : 0;
  }

  static String extractStatus(trackerIO, speed) {
    String status = 'Stop';
    var ign = ignition(trackerIO);
    if (ign == 1) {
      if (speed > 0) {
        status = 'Moving';
      }
      if (speed <= 0) {
        status = 'Idle';
      }
    }

    return status;
  }

  static fuelLevelIO(trackerIO) {
    var fuel = trackerIO.firstWhere(
        (element) => element['mapping_key_type'] == 7,
        orElse: () => null);

    if (fuel == null) {
      fuel = trackerIO.firstWhere(
          (element) => element['mapping_key_type'] == 10,
          orElse: () => null);

      if (fuel == null) {
        fuel = trackerIO.firstWhere(
            (element) => element['mapping_key_type'] == 11,
            orElse: () => null);

        if (fuel == null) {
          fuel = trackerIO.firstWhere(
              (element) => element['mapping_key_type'] == 12,
              orElse: () => null);

          if (fuel == null) {
            fuel = trackerIO.firstWhere(
                (element) => element['mapping_key_type'] == 13,
                orElse: () => null);
          }
        }
      }
    }

    return fuel;
  }

  static fuelLevel(trackerIO) {
    var fuel = MapMethods.fuelLevelIO(trackerIO);
    return fuel != null ? fuel['io_value'] : 0;
  }

  static temperatureIO(trackerIO) {
    var temperature = trackerIO.firstWhere(
        (element) => element['mapping_key_type'] == 14,
        orElse: () => null);

    if (temperature == null) {
      temperature = trackerIO.firstWhere(
          (element) => element['mapping_key_type'] == 15,
          orElse: () => null);

      if (temperature == null) {
        temperature = trackerIO.firstWhere(
            (element) => element['mapping_key_type'] == 16,
            orElse: () => null);

        if (temperature == null) {
          temperature = trackerIO.firstWhere(
              (element) => element['mapping_key_type'] == 17,
              orElse: () => null);

          if (temperature == null) {
            temperature = trackerIO.firstWhere(
                (element) => element['mapping_key_type'] == 18,
                orElse: () => null);

            if (temperature == null) {
              temperature = trackerIO.firstWhere(
                  (element) => element['mapping_key_type'] == 19,
                  orElse: () => null);
            }
          }
        }
      }
    }

    return temperature;
  }

  static temperature(trackerIO) {
    var temp = MapMethods.temperatureIO(trackerIO);
    return temp != null ? temp['io_value'] : 0;
  }
}

class Multimarker {
  List<Marker> marker;
  CameraPosition latLng;

  Multimarker({required this.latLng, required this.marker});
}
