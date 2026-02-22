import 'dart:async';
import 'dart:collection';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../../l10n/app_localizations.dart';
import '../../routes/app_router.dart';
import '../setting/provider/location_provider.dart';

class MapPage extends ConsumerStatefulWidget {
  const MapPage({super.key});

  @override
  ConsumerState<MapPage> createState() => _MapPageState();
}

class _MapPageState extends ConsumerState<MapPage> {
  double long = 0.0, lat = 0.0;
  final Set<Marker> _markers = HashSet<Marker>();
  final Completer<GoogleMapController> _controller =
      Completer<GoogleMapController>();

  static const CameraPosition _initPosition = CameraPosition(
    target: LatLng(37.42796133580664, -122.085749655962),
    zoom: 14,
  );

  Future<void> getUserCurrentLocation() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    const LocationSettings locationSettings = LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 10,
    );

    final position = await Geolocator.getCurrentPosition(
      locationSettings: locationSettings,
    );

    _updateCamera(position.latitude, position.longitude);
    _addMarker(position.latitude, position.longitude);
  }

  Future<void> _updateCamera(double latitude, double longitude) async {
    final GoogleMapController controller = await _controller.future;
    controller.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(target: LatLng(latitude, longitude), zoom: 14),
      ),
    );
    setState(() {
      lat = latitude;
      long = longitude;
    });
  }

  void _addMarker(double latitude, double longitude) {
    setState(() {
      _markers.clear();
      _markers.add(
        Marker(
          markerId: const MarkerId('office'),
          position: LatLng(latitude, longitude),
          infoWindow: const InfoWindow(title: 'office'),
        ),
      );
      lat = latitude;
      long = longitude;
    });
  }

  @override
  void initState() {
    getUserCurrentLocation();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;

    ref.listen<AsyncValue>(locationProvider, (previous, next) {
      next.whenOrNull(
        data: (_) {
          context.goNamed(
            RouteConstants.root,
            pathParameters: PathParameters(rootTab: RootTab.setting).toMap(),
          );
        },
        error: (err, _) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Failed to save: $err')));
        },
      );
    });

    final locationState = ref.watch(locationProvider);
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(strings.map),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () {
            context.goNamed(
              RouteConstants.root,
              pathParameters: PathParameters(rootTab: RootTab.setting).toMap(),
            );
          },
        ),
      ),
      body: SafeArea(
        child: Stack(
          children: [
            GoogleMap(
              mapType: MapType.normal,
              initialCameraPosition: _initPosition,
              myLocationEnabled: true,
              compassEnabled: true,
              onMapCreated: (GoogleMapController controller) {
                _controller.complete(controller);
              },
              markers: _markers,
              onTap: (LatLng point) {
                _addMarker(point.latitude, point.longitude);
              },
            ),
            Positioned(
              bottom: 20,
              left: 60,
              right: 60,
              child: locationState.maybeWhen(
                loading: () => const Center(child: CircularProgressIndicator()),
                orElse: () => SizedBox(
                  height: 40,
                  child: FilledButton.icon(
                    onPressed: () {
                      ref
                          .read(locationProvider.notifier)
                          .updateOfficeLocation(lat, long);
                    },
                    style: FilledButton.styleFrom(
                      backgroundColor: colorScheme.primary,
                      foregroundColor: colorScheme.onPrimary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    icon: const Icon(Icons.pin_drop),
                    label: Text(strings.saveOfficeLocation),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
