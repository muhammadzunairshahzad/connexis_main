import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class TrackerScreen extends StatefulWidget {
  static const id = '/tracker';
  @override
  _TrackerScreenState createState() => _TrackerScreenState();
}

class _TrackerScreenState extends State<TrackerScreen> {
  Completer<GoogleMapController> _mapController = Completer();
  List<Marker> allMarkers = [];
  // SocketIO socketIO;

  static final CameraPosition _kGooglePlex = CameraPosition(
    target: LatLng(31.456475, 74.283199),
    zoom: 12.4746,
  );

  void _onMapCreated(GoogleMapController controller) {
    setState(() {
      _mapController.complete(controller);
      allMarkers.add(
        Marker(
          markerId: MarkerId('ichra'),
          position: LatLng(31.531220, 74.321267),
          infoWindow: InfoWindow(title: 'Ichra'),
          icon: BitmapDescriptor.defaultMarkerWithHue(
            BitmapDescriptor.hueYellow,
          ),
        ),
      );
      allMarkers.add(
        Marker(
          markerId: MarkerId('gulberg'),
          position: LatLng(31.509125, 74.344461),
          infoWindow: InfoWindow(title: 'Gulberg'),
          icon: BitmapDescriptor.defaultMarkerWithHue(
            BitmapDescriptor.hueGreen,
          ),
        ),
      );
      allMarkers.add(
        Marker(
          markerId: MarkerId('20190425VE5e32d4'),
          position: LatLng(31.485271, 74.329244),
          infoWindow: InfoWindow(title: 'Model Town'),
          icon: BitmapDescriptor.defaultMarkerWithHue(
            BitmapDescriptor.hueRed,
          ),
        ),
      );
    });
  }

  @override
  void initState() {
    // TODO: implement initState

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return new Scaffold(
      appBar: AppBar(
        title: Text('Tracker'),
      ),
      body: Stack(
        children: <Widget>[
          _buildGoogleMap(context),
        ],
      ),
    );
  }

  Widget _buildGoogleMap(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height,
      width: MediaQuery.of(context).size.width,
      child: GoogleMap(
        mapType: MapType.normal,
        initialCameraPosition: _kGooglePlex,
        onMapCreated: _onMapCreated,
        markers: Set.of(allMarkers),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}
