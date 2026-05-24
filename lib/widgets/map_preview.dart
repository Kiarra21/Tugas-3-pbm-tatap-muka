import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

import '../core/app_text.dart';
import '../core/app_theme.dart';

class MapPreview extends StatelessWidget {
  const MapPreview({super.key, this.position, this.point});

  final Position? position;
  final LatLng? point;

  @override
  Widget build(BuildContext context) {
    final mapPoint =
        point ??
        (position == null
            ? null
            : LatLng(position!.latitude, position!.longitude));

    if (mapPoint == null) {
      return Container(
        height: AppSpacing.mapHeight,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.section,
          borderRadius: BorderRadius.circular(AppSpacing.radius),
          border: Border.all(color: AppColors.border),
        ),
        child: Text(
          AppText.locationWaiting,
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: AppColors.muted),
        ),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppSpacing.radius),
      child: SizedBox(
        height: AppSpacing.mapHeight,
        child: FlutterMap(
          options: MapOptions(
            initialCenter: mapPoint,
            initialZoom: AppSpacing.initialZoom,
          ),
          children: [
            TileLayer(
              urlTemplate: AppText.tileUrl,
              userAgentPackageName: AppText.userAgent,
            ),
            MarkerLayer(
              markers: [
                Marker(
                  point: mapPoint,
                  width: AppSpacing.markerSize,
                  height: AppSpacing.markerSize,
                  child: const Icon(
                    Icons.location_pin,
                    color: AppColors.accent,
                    size: AppSpacing.markerSize,
                  ),
                ),
              ],
            ),
            RichAttributionWidget(
              attributions: [TextSourceAttribution(AppText.mapAttribution)],
            ),
          ],
        ),
      ),
    );
  }
}
