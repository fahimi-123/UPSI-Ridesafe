import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';

class LiveRouteCard extends StatelessWidget {
  final LatLng pickupPoint;
  final LatLng destinationPoint;
  final String pickupLabel;
  final String destinationLabel;

  const LiveRouteCard({
    super.key,
    required this.pickupPoint,
    required this.destinationPoint,
    this.pickupLabel = 'KHAR',
    this.destinationLabel = 'Kampus Sultan Idris',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 190,
      decoration: BoxDecoration(
        color: const Color(0xFFE2E8F0),
        borderRadius: BorderRadius.circular(16),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          FlutterMap(
            options: MapOptions(
              initialCenter: LatLng(
                (pickupPoint.latitude + destinationPoint.latitude) / 2,
                (pickupPoint.longitude + destinationPoint.longitude) / 2,
              ),
              initialZoom: 15.2,
              interactionOptions: const InteractionOptions(
                flags: InteractiveFlag.none,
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
                    points: [pickupPoint, destinationPoint],
                    strokeWidth: 4,
                    color: const Color(0xFF155EEF),
                  ),
                ],
              ),
              MarkerLayer(
                markers: [
                  Marker(
                    point: pickupPoint,
                    width: 20,
                    height: 20,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFF155EEF),
                          width: 4,
                        ),
                      ),
                    ),
                  ),
                  Marker(
                    point: destinationPoint,
                    width: 24,
                    height: 24,
                    child: const Icon(
                      Icons.location_on,
                      color: Color(0xFF155EEF),
                      size: 24,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Positioned(
            left: 12,
            bottom: 28,
            child: _MapTag(label: pickupLabel),
          ),
          Positioned(
            right: 12,
            top: 34,
            child: _MapTag(label: destinationLabel),
          ),
        ],
      ),
    );
  }
}

class _MapTag extends StatelessWidget {
  final String label;
  const _MapTag({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: Color(0xFF1E293B),
        ),
      ),
    );
  }
}