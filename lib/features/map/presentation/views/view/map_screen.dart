import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapView extends StatefulWidget {
  const MapView({super.key});

  @override
  State<MapView> createState() => MapViewState();
}

class MapViewState extends State<MapView> {
  final Completer<GoogleMapController> _controller =
  Completer<GoogleMapController>();
  static const CameraPosition _kShop = CameraPosition(bearing: 192.8334901395799,
      target: LatLng(31.036778907716883, 31.391447781355378),
      zoom: 16);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GoogleMap(
        mapType: MapType.normal,
        markers: {
          Marker(
            markerId: MarkerId('Flower Shop'),
            position: LatLng(31.036778907716883, 31.391447781355378),
            icon:BitmapDescriptor. defaultMarker,
            draggable: true,
          )
        },
        initialCameraPosition: _kShop,
        onMapCreated: (GoogleMapController controller) {
          _controller.complete(controller);
        },
      ),
    );
  }
}