import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../../widgets/primary_button.dart';
import 'live_tracking_screen.dart'; // <-- 1. Import the new live tracking screen

/// The main screen for the Savaari (Mobility) Hub, providing an Uber-like
/// experience for booking local rides.
class RideBookingScreen extends StatefulWidget {
  const RideBookingScreen({super.key});

  @override
  State<RideBookingScreen> createState() => _RideBookingScreenState();
}

class _RideBookingScreenState extends State<RideBookingScreen> {
  final Completer<GoogleMapController> _controller = Completer();
  static const CameraPosition _initialPosition = CameraPosition(
    target: LatLng(11.0168, 76.9558), // Coimbatore
    zoom: 14.0,
  );

  final Set<Marker> _driverMarkers = {};

  @override
  void initState() {
    super.initState();
    _addDummyDriverMarkers();
  }

  /// Adds placeholder markers to the map to simulate available drivers.
  void _addDummyDriverMarkers() {
    setState(() {
      _driverMarkers.add(
        Marker(
          markerId: const MarkerId('driver_1'),
          position: const LatLng(11.0180, 76.9650),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueCyan),
        ),
      );
      _driverMarkers.add(
        Marker(
          markerId: const MarkerId('driver_2'),
          position: const LatLng(11.0120, 76.9590),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueCyan),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Book a Ride (Savaari)'),
      ),
      // The body is a Stack to overlay UI elements on top of the map.
      body: Stack(
        children: [
          // The Google Map is the base layer.
          GoogleMap(
            mapType: MapType.normal,
            initialCameraPosition: _initialPosition,
            onMapCreated: (GoogleMapController controller) {
              _controller.complete(controller);
            },
            markers: _driverMarkers,
          ),
          // --- UI OVERLAYS ---
          _buildLocationInputCard(),
          _buildFareDetailsSheet(),
        ],
      ),
    );
  }

  /// A card positioned at the top of the screen for location inputs.
  Widget _buildLocationInputCard() {
    return Positioned(
      top: 10,
      left: 15,
      right: 15,
      child: Card(
        elevation: 8,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              TextFormField(
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.location_on, color: Colors.green),
                  hintText: 'Pickup Location',
                  border: InputBorder.none,
                ),
              ),
              const Divider(),
              TextFormField(
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.location_on, color: Colors.red),
                  hintText: 'Drop-off Location',
                  border: InputBorder.none,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// A bottom sheet positioned at the bottom showing fare and booking details.
  Widget _buildFareDetailsSheet() {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Card(
        margin: EdgeInsets.zero,
        elevation: 10,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Fixed Fare:', style: Theme.of(context).textTheme.titleLarge),
                  Text('₹120', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                'Estimated Time: 15 mins',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 16),
              PrimaryButton(
                text: 'Confirm Booking',
                // --- 2. UPDATED: onPressed now navigates to the tracking screen ---
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const LiveTrackingScreen()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

