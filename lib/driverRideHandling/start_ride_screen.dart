import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class StartRideScreen extends StatelessWidget {
  const StartRideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const GoogleMap(
            initialCameraPosition: CameraPosition(
              target: LatLng(13.0827, 80.2707),
              zoom: 15,
            ),
          ),
          Positioned(
            bottom: 40,
            left: 16,
            right: 16,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                minimumSize: const Size.fromHeight(50),
              ),
              onPressed: () {
                Navigator.pushNamed(context, '/in_ride');
              },
              child: const Text('Start Ride'),
            ),
          ),
        ],
      ),
    );
  }
}
