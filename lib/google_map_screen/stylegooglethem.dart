import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:googlemaptwo/utils/map_them.dart';

class Stylegooglethem extends StatefulWidget {
  const Stylegooglethem({super.key});

  @override
  State<Stylegooglethem> createState() => _StylegooglethemState();
}

class _StylegooglethemState extends State<Stylegooglethem> {
  final Completer<GoogleMapController> _completer = Completer();
  final CameraPosition initialCameraPosition = const CameraPosition(
    target: LatLng(23.801238272102882, 90.41144570065929),
    zoom: 14.14,
  );
  final List<Marker> _markerList = [];

  late String _selectedTheme;
  late String _mapTheme;

  @override
  void initState() {
    super.initState();
    _markerList.add(
      Marker(
        markerId: MarkerId("1"),
        icon: BitmapDescriptor.defaultMarker,
        position: LatLng(23.801238272102882, 90.41144570065929),
        infoWindow: InfoWindow(title: "Dhaka", snippet: "Dhaka Bangladesh"),
      ),
    );
    DefaultAssetBundle.of(context).loadString(MapThem.standerd_Them).then((
      value,
    ) {
      _mapTheme = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Style Google Theme"),
        centerTitle: true,
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert),
            onSelected: (String value) {
              setState(() {
                _selectedTheme = value;
              });
            },
            itemBuilder: (BuildContext context) => [
              PopupMenuItem<String>(
                value: "Standers Them",
                onTap: () {
                  _completer.future.then((value) {
                    DefaultAssetBundle.of(
                      context,
                    ).loadString(MapThem.standerd_Them).then((map) {
                      value.setMapStyle(map);
                    });
                  });
                },
                child: Text("Stander Them"),
              ),
              PopupMenuItem<String>(
                value: "Dark Them",
                onTap: () {
                  _completer.future.then((value) {
                    DefaultAssetBundle.of(
                      context,
                    ).loadString(MapThem.dark_Them).then((map) {
                      value.setMapStyle(map);
                    });
                  });
                },
                child: Text("Dark Them"),
              ),
              PopupMenuItem<String>(
                value: "Night Them",
                onTap: () {
                  _completer.future.then((value) {
                    DefaultAssetBundle.of(
                      context,
                    ).loadString(MapThem.night_Them).then((map) {
                      value.setMapStyle(map);
                    });
                  });
                },
                child: Text("Night Them"),
              ),
            ],
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Container(
            height: 600,
            decoration: BoxDecoration(border: Border.all(color: Colors.white)),
            child: GoogleMap(
              initialCameraPosition: initialCameraPosition,
              markers: Set.of(_markerList),
              onMapCreated: (GoogleMapController controller) {
                controller.setMapStyle(_mapTheme);
                _completer.complete(controller);
              },
            ),
          ),
        ),
      ),
    );
  }
}
