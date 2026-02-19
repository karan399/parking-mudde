import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import 'package:url_launcher/url_launcher.dart';



class ParkingSpot {
  final String id;
  final String name;
  final double lat;
  final double lng;
  final int slots;
  final double distance;

  ParkingSpot({
    required this.id,
    required this.name,
    required this.lat,
    required this.lng,
    required this.slots,
    required this.distance,
  });
}


class NearbyParkingMapScreen extends StatefulWidget {
  const NearbyParkingMapScreen({super.key});

  @override
  State<NearbyParkingMapScreen> createState() =>
      _NearbyParkingMapScreenState();
}

class _NearbyParkingMapScreenState extends State<NearbyParkingMapScreen> {
  late GoogleMapController mapController;

  final LatLng userLocation = const LatLng(28.6139, 77.2090);

  final List<ParkingSpot> parkingSpots = [
    ParkingSpot(
      id: "1",
      name: "Metro Parking",
      lat: 28.615,
      lng: 77.210,
      slots: 12,
      distance: 0.4,
    ),
    ParkingSpot(
      id: "2",
      name: "Mall Parking",
      lat: 28.612,
      lng: 77.207,
      slots: 5,
      distance: 0.7,
    ),
  ];

  Set<Marker> get markers => parkingSpots.map((spot) {
        return Marker(
          markerId: MarkerId(spot.id),
          position: LatLng(spot.lat, spot.lng),
          infoWindow: InfoWindow(title: spot.name),
        );
      }).toSet();

  void openGoogleMaps(double lat, double lng) async {
    final uri = Uri.parse(
        "https://www.google.com/maps/dir/?api=1&destination=$lat,$lng&travelmode=driving");

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
       appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.chevron_left, color: Color(0XFFfdd708), size: 40),
          onPressed: () {
            Get.back();
          },
        ),
        automaticallyImplyLeading: true,
        toolbarHeight: 60,
        elevation: 0.2,
        centerTitle: true,
        backgroundColor: Colors.white,
        title: Text(
          "Nearby Parking",
          style: TextStyle(fontSize: 18, color: Color(0XFFfdd708)),
        ),
      ),
     
      body: Stack(
        children: [
          /// 🗺 Google Map
          GoogleMap(
            initialCameraPosition: CameraPosition(
              target: userLocation,
              zoom: 15,
            ),
            myLocationEnabled: true,
            markers: markers,
            onMapCreated: (controller) {
              mapController = controller;
            },
          ),

          /// 📍 Bottom Parking List
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 190,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                boxShadow: [
                  BoxShadow(color: Colors.black26, blurRadius: 8)
                ],
              ),
              child: ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: parkingSpots.length,
                itemBuilder: (context, index) {
                  final spot = parkingSpots[index];

                  return Card(
                    child: ListTile(
                      title: Text(spot.name),
                      subtitle: Text(
                        "${spot.distance} km • ${spot.slots} slots available",
                      ),
                      trailing: ElevatedButton(
                        onPressed: () =>
                            openGoogleMaps(spot.lat, spot.lng),
                        child: const Text("Navigate"),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
