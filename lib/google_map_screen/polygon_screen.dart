import 'dart:async';
import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:googlemaptwo/google_map_screen/stylegooglethem.dart';

class PolygonScreen extends StatefulWidget {
  const PolygonScreen({super.key});

  @override
  State<PolygonScreen> createState() => _PolygonScreenState();
}

class _PolygonScreenState extends State<PolygonScreen> {
  final Completer<GoogleMapController> _completer = Completer();
  final CameraPosition initialCameraPosition = const CameraPosition(
    target: LatLng(23.801238272102882, 90.41144570065929),
    zoom: 14.14,
  );

  List<Marker> _markerList = [
    Marker(
      markerId: MarkerId("1"),
      icon: BitmapDescriptor.defaultMarker,
      position: LatLng(23.801238272102882, 90.41144570065929),
      infoWindow: InfoWindow(title: "Dhaka", snippet: "Dhaka Bangladesh"),
    ),
  ];

  List<LatLng> _points = [
    // 🔴 START POINT
    LatLng(23.861849945717807, 90.47496040314438),

    // Uttara
    LatLng(23.875854, 90.379543),

    // Airport
    LatLng(23.843758, 90.403397),

    // Mirpur
    LatLng(23.810331, 90.412521),

    // Gulshan
    LatLng(23.792566, 90.407307),

    // Banani
    LatLng(23.793660, 90.404305),

    // Dhanmondi
    LatLng(23.746466, 90.376015),

    // Mohammadpur
    LatLng(23.763800, 90.358315),

    // Motijheel
    LatLng(23.733558, 90.417343),

    // Jatrabari
    LatLng(23.710577, 90.435469),

    // 🔴 END POINT (same as start)
    LatLng(23.861849945717807, 90.47496040314438),
  ];

  Set<Polygon> _polygonList = HashSet<Polygon>();

  @override
  void initState() {
    super.initState();
    _polygonList.add(
      Polygon(
        polygonId: PolygonId("1"),
        points: _points,
        fillColor: Colors.white.withOpacity(0.2),
        geodesic: true,
        strokeWidth: 2,
        strokeColor: Colors.blueAccent,
        visible: true,
        zIndex: 0,
        consumeTapEvents: true,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Polygon Screen"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Container(
              height: 600,
              child: GoogleMap(
                markers: Set.of(_markerList),
                polygons: _polygonList,
                onMapCreated: (GoogleMapController controller) {
                  _completer.complete(controller);
                },
                initialCameraPosition: initialCameraPosition,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Stylegooglethem()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              child: const Text(
                "Next",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
