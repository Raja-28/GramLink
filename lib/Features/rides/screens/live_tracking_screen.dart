import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../../widgets/primary_button.dart';

/// A screen that shows the live location of the driver moving towards the user.
class LiveTrackingScreen extends StatefulWidget {
  const LiveTrackingScreen({super.key});

  @override
  State<LiveTrackingScreen> createState() => _LiveTrackingScreenState();
}

class _LiveTrackingScreenState extends State<LiveTrackingScreen> {
  final Completer<GoogleMapController> _controller = Completer();
  // Dummy start and end points for the ride
  static const LatLng _driverInitialPosition = LatLng(11.0210, 76.9650);
  static const LatLng _userPickupPosition = LatLng(11.0168, 76.9558);

  Marker? _driverMarker;
  Timer? _movementTimer;
  double _progress = 0.0;

  @override
  void initState() {
    super.initState();
    // Set the initial driver marker
    _driverMarker = Marker(
      markerId: const MarkerId('driver'),
      position: _driverInitialPosition,
      icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueCyan),
      anchor: const Offset(0.5, 0.5),
      flat: true, // Makes the marker lie flat on the map
    );

    // Simulate the driver's movement
    _startDriverMovement();
  }

  /// Simulates the driver moving from their start position to the user's location.
  void _startDriverMovement() {
    _movementTimer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      setState(() {
        _progress += 0.001; // Adjust this value to change the speed
        if (_progress >= 1) {
          _progress = 1;
          _movementTimer?.cancel();
        }

        // Linear interpolation to calculate the new position
        final newPosition = LatLng(
          _driverInitialPosition.latitude + (_userPickupPosition.latitude - _driverInitialPosition.latitude) * _progress,
          _driverInitialPosition.longitude + (_userPickupPosition.longitude - _driverInitialPosition.longitude) * _progress,
        );

        _driverMarker = _driverMarker?.copyWith(positionParam: newPosition);
      });
    });
  }

  @override
  void dispose() {
    _movementTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Driver is on the way'),
      ),
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: const CameraPosition(
              target: _userPickupPosition,
              zoom: 14.5,
            ),
            onMapCreated: (GoogleMapController controller) {
              _controller.complete(controller);
            },
            markers: _driverMarker != null ? {_driverMarker!} : {},
            polylines: {
              // Polyline to show the route
              Polyline(
                polylineId: const PolylineId('route'),
                points: const [_driverInitialPosition, _userPickupPosition],
                color: Colors.blue,
                width: 5,
              ),
            },
          ),
          // --- UI OVERLAY ---
          // Bottom sheet showing driver details and ETA.
          _buildDriverDetailsSheet(),
        ],
      ),
    );
  }

  /// A card positioned at the bottom showing the driver's details.
  Widget _buildDriverDetailsSheet() {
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
            children: [
              Row(
                children: [
                  const CircleAvatar(radius: 30, child: Icon(Icons.person, size: 30)),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Driver: Kumar',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const Text('Arriving in 5 mins (ETA)', style: TextStyle(fontSize: 16)),
                    ],
                  ),
                ],
              ),
              const Divider(height: 32),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      icon: const Icon(Icons.cancel_outlined),
                      label: const Text('Cancel Ride'),
                      onPressed: () {
                        // TODO: Implement ride cancellation logic
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: PrimaryButton(
                      text: 'Call Driver',
                      onPressed: () {
                        // TODO: Implement call functionality
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
