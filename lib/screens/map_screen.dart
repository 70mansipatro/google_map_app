import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../services/location_service.dart';
import '../widgets/zoom_buttons.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final MapController mapController = MapController();
  double zoom = 16;
  LatLng? currentLocation;

  List<LatLng> markers = [
    LatLng(28.6139, 77.2090), // Delhi
    LatLng(19.0760, 72.8777), // Mumbai
    LatLng(12.9716, 77.5946), // Bangalore
  ];

  @override
  void initState() {
    super.initState();
    startTracking();
  }

  void startTracking() async {
    bool granted = await LocationService.requestPermission();
    if (!granted) return;

    LocationService.getLiveLocation().listen((position) {
      setState(() {
        currentLocation = LatLng(position.latitude, position.longitude);
      });

      mapController.move(currentLocation!, zoom);
    });
  }

  void zoomIn() {
    zoom++;
    mapController.move(currentLocation!, zoom);
  }

  void zoomOut() {
    zoom--;
    mapController.move(currentLocation!, zoom);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: currentLocation == null
          ? const Center(child: CircularProgressIndicator())
          : Stack(
        children: [
          FlutterMap(
            mapController: mapController,
            options: MapOptions(
              center: currentLocation,
              zoom: zoom,
            ),
            children: [
              TileLayer(
                urlTemplate:
                "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
                subdomains: const ['a', 'b', 'c'],
              ),
              MarkerLayer(
                markers: [
                  Marker(
                    point: currentLocation!,
                    width: 50,
                    height: 50,
                    child: const Icon(Icons.location_pin,
                        color: Colors.red, size: 40),
                  ),
                  ...markers.map(
                        (e) => Marker(
                      point: e,
                      width: 40,
                      height: 40,
                      child: const Icon(Icons.place,
                          color: Colors.blue),
                    ),
                  ),
                ],
              ),
            ],
          ),
          ZoomButtons(onZoomIn: zoomIn, onZoomOut: zoomOut),
        ],
      ),
    );
  }
}
