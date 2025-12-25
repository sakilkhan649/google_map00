import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:googlemaptwo/google_map_screen/polygon_screen.dart';

import '../utils/image.dart';

class GooglemapRoundmarker extends StatefulWidget {
  const GooglemapRoundmarker({super.key});

  @override
  State<GooglemapRoundmarker> createState() => _GooglemapRoundmarkerState();
}

class _GooglemapRoundmarkerState extends State<GooglemapRoundmarker> {
  final Completer<GoogleMapController> _completer = Completer();

  final CameraPosition _cameraPosition = const CameraPosition(
    target: LatLng(23.8017531667528, 90.43260825148754),
    zoom: 14.14,
  );

  final List<Marker> _markerList = [];

  final List<LatLng> _listLatLng = const [
    LatLng(23.8017531667528, 90.43260825148754),
    LatLng(23.795470570291073, 90.41372550210008),
    LatLng(23.8185576185972, 90.40222419110954),
    LatLng(23.79719831460473, 90.39295447777386),
  ];

  final List<String> imageAssets = [
    AppImages.sakilImage,
    AppImages.sakilImage,
    AppImages.sakilImage,
    AppImages.sakilImage,
  ];

  final List<String> tile = [
    "Mirpur 10",
    "Mirpur 11",
    "Mirpur 12",
    "Mirpur 13",
  ];

  final List<String> subtitle = [
    "Dhaka Mirpur 10",
    "Dhaka Mirpur 11",
    "Dhaka Mirpur 12",
    "Dhaka Mirpur 13",
  ];

  // 🔵 ROUND IMAGE MAKER FUNCTION
  Future<Uint8List> getRoundBytesFromAsset(String path, int size) async {
    final ByteData data = await rootBundle.load(path);

    final ui.Codec codec = await ui.instantiateImageCodec(
      data.buffer.asUint8List(),
      targetWidth: size,
      targetHeight: size,
    );

    final ui.FrameInfo frameInfo = await codec.getNextFrame();
    final ui.Image image = frameInfo.image;

    final ui.PictureRecorder recorder = ui.PictureRecorder();
    final Canvas canvas = Canvas(recorder);

    final Paint paint = Paint()..isAntiAlias = true;
    final double radius = size / 2;

    // draw circle
    canvas.drawCircle(Offset(radius, radius), radius, paint);

    // draw image inside circle
    paint.blendMode = BlendMode.srcIn;
    canvas.drawImage(image, Offset.zero, paint);

    final ui.Image circularImage = await recorder.endRecording().toImage(
      size,
      size,
    );

    final ByteData? byteData = await circularImage.toByteData(
      format: ui.ImageByteFormat.png,
    );

    return byteData!.buffer.asUint8List();
  }

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final List<Marker> markers = [];

    for (int i = 0; i < imageAssets.length; i++) {
      final Uint8List icon = await getRoundBytesFromAsset(imageAssets[i], 120);

      markers.add(
        Marker(
          markerId: MarkerId(i.toString()),
          position: _listLatLng[i],
          icon: BitmapDescriptor.fromBytes(icon),
          infoWindow: InfoWindow(title: tile[i], snippet: subtitle[i]),
        ),
      );
    }

    setState(() {
      _markerList
        ..clear()
        ..addAll(markers);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Google Map Round Marker"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            SizedBox(
              height: 600,
              child: GoogleMap(
                markers: Set.of(_markerList),
                initialCameraPosition: _cameraPosition,
                onMapCreated: (controller) {
                  _completer.complete(controller);
                },
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PolygonScreen()),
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
