import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../../widgets/voice_note_player.dart';
import '../../create/screens/create_listing_launcher_screen.dart'; // <-- 1. Import the new launcher screen

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final Completer<GoogleMapController> _controller = Completer();
  static const CameraPosition _initialPosition = CameraPosition(
    target: LatLng(11.0168, 76.9558), // Coimbatore
    zoom: 14.0,
  );

  final Set<Marker> _markers = {};
  // --- REMOVED: No longer need to track the speed dial state ---
  // bool _isSpeedDialOpen = false;

  BitmapDescriptor _vegetableIcon = BitmapDescriptor.defaultMarker;
  BitmapDescriptor _serviceIcon = BitmapDescriptor.defaultMarker;

  @override
  void initState() {
    super.initState();
    _loadCustomIcons().then((_) {
      _addDummyMarkers();
    });
  }

  Future<void> _loadCustomIcons() async {
    _vegetableIcon = await BitmapDescriptor.fromAssetImage(
        const ImageConfiguration(size: Size(48, 48)), 'assets/icons/vegetable_marker.png');
    _serviceIcon = await BitmapDescriptor.fromAssetImage(
        const ImageConfiguration(size: Size(48, 48)), 'assets/icons/service_marker.png');
    if (mounted) {
      setState(() {});
    }
  }

  void _addDummyMarkers() {
    setState(() {
      _markers.add(
        Marker(
          markerId: const MarkerId('produce_1'),
          position: const LatLng(11.0210, 76.9650),
          icon: _vegetableIcon,
          onTap: () => _showListingBottomSheet(
            title: 'Fresh Vegetables',
            userName: 'Ravi Kumar',
            audioUrl: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3',
          ),
        ),
      );
      _markers.add(
        Marker(
          markerId: const MarkerId('service_1'),
          position: const LatLng(11.0150, 76.9590),
          icon: _serviceIcon,
          onTap: () => _showListingBottomSheet(
            title: 'Plumbing Service',
            userName: 'Sita Devi',
            audioUrl: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3',
          ),
        ),
      );
    });
  }

  // --- REMOVED: The old _toggleSpeedDial function is no longer needed ---

  void _showListingBottomSheet({
    required String title,
    required String userName,
    required String audioUrl,
  }) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const CircleAvatar(radius: 24, child: Icon(Icons.person)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title, style: Theme.of(context).textTheme.headlineSmall),
                        Text('Posted by: $userName', style: Theme.of(context).textTheme.bodyLarge),
                      ],
                    ),
                  )
                ],
              ),
              const SizedBox(height: 16),
              VoiceNotePlayer(audioUrl: audioUrl),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(child: OutlinedButton.icon(onPressed: () {}, icon: const Icon(Icons.person_outline), label: const Text('View Profile'))),
                  const SizedBox(width: 16),
                  Expanded(child: ElevatedButton.icon(onPressed: () {}, icon: const Icon(Icons.chat_bubble_outline), label: const Text('Chat'))),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const TextField(
            decoration: InputDecoration(
              hintText: 'Search for "Rice", "Plumber"...',
              fillColor: Colors.white,
              border: InputBorder.none,
              prefixIcon: Icon(Icons.search),
            ),
          ),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(50.0),
            child: Padding(
              padding: const EdgeInsets.only(left: 8.0, bottom: 8.0),
              child: SizedBox(
                height: 40,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    FilterChip(label: const Text('Vegetables'), onSelected: (b) {}, showCheckmark: false),
                    const SizedBox(width: 8),
                    FilterChip(label: const Text('Repairs'), onSelected: (b) {}, showCheckmark: false),
                    const SizedBox(width: 8),
                    FilterChip(label: const Text('Transport'), onSelected: (b) {}, showCheckmark: false),
                    const SizedBox(width: 8),
                    FilterChip(label: const Text('Services'), onSelected: (b) {}, showCheckmark: false),
                  ],
                ),
              ),
            ),
          )
      ),
      body: GoogleMap(
        mapType: MapType.normal,
        initialCameraPosition: _initialPosition,
        onMapCreated: (GoogleMapController controller) {
          _controller.complete(controller);
        },
        markers: _markers,
      ),

    );
  }
}

