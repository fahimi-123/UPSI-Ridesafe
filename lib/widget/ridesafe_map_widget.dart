import 'package:material_ui/material_ui.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class RideSafeMapWidget extends StatelessWidget {
  final LatLng pickupPoint;
  final LatLng destinationPoint;
  final String pickupLabel;
  final String destinationLabel;
  final List<LatLng>? routePoints;
  final double height;
  final bool interactive;

  const RideSafeMapWidget({
    super.key,
    required this.pickupPoint,
    required this.destinationPoint,
    this.pickupLabel = 'KHAR',
    this.destinationLabel = 'Kampus Sultan Idris',
    this.routePoints,
    this.height = 170,
    this.interactive = false,
  });

  // Default UPSI / Tanjong Malim reference points
  static const LatLng kDefaultPickup = LatLng(3.7365, 101.5248);
  static const LatLng kDefaultDestination = LatLng(3.7438, 101.5295);

  List<LatLng> get _effectiveRoute {
    if (routePoints != null && routePoints!.length >= 2) {
      return routePoints!;
    }
    final midLat = (pickupPoint.latitude + destinationPoint.latitude) / 2;
    return [
      pickupPoint,
      LatLng(midLat, pickupPoint.longitude),
      LatLng(midLat, destinationPoint.longitude),
      destinationPoint,
    ];
  }

  LatLng get _centerPoint {
    return LatLng(
      (pickupPoint.latitude + destinationPoint.latitude) / 2,
      (pickupPoint.longitude + destinationPoint.longitude) / 2,
    );
  }

  @override
  Widget build(BuildContext context) {
    final points = _effectiveRoute;

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: Stack(
          children: [
            FlutterMap(
              options: MapOptions(
                initialCenter: _centerPoint,
                initialZoom: 14.5,
                interactionOptions: InteractionOptions(
                  flags: interactive
                      ? InteractiveFlag.all
                      : InteractiveFlag.none,
                ),
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.upsi.ridesafe',
                ),
                PolylineLayer(
                  polylines: [
                    Polyline(
                      points: points,
                      strokeWidth: 4.0,
                      color: const Color(0xFF0B4F9C),
                    ),
                  ],
                ),
                MarkerLayer(
                  markers: [
                    Marker(
                      point: pickupPoint,
                      width: 110,
                      height: 44,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.92),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              pickupLabel,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF1F2937),
                              ),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Container(
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: const Color(0xFF0B4F9C),
                                width: 3,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Marker(
                      point: destinationPoint,
                      width: 140,
                      height: 44,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.92),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              destinationLabel,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF1F2937),
                              ),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Container(
                            width: 12,
                            height: 12,
                            decoration: const BoxDecoration(
                              color: Color(0xFF2E7D5B),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Positioned(
              right: 8,
              bottom: 6,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.8),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text(
                  '© OpenStreetMap',
                  style: TextStyle(fontSize: 9, color: Color(0xFF4B5563)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}