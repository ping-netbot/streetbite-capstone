import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../data/datasources/vendor_local_data_source.dart';
import '../../../domain/entities/vendor.dart';

/// Full-screen "Nearby vendors" map.
///
/// The vendor list is local data; the map itself needs a Google Maps API key in
/// `android/app/src/main/AndroidManifest.xml` (see the README).
class VendorMapScreen extends StatefulWidget {
  const VendorMapScreen({super.key});

  @override
  State<VendorMapScreen> createState() => _VendorMapScreenState();
}

class _VendorMapScreenState extends State<VendorMapScreen> {
  static const CameraPosition _initialCamera = CameraPosition(
    target: LatLng(30.6, 31.1),
    zoom: 6.2,
  );

  final List<Vendor> _vendors = const VendorLocalDataSource().fetchVendors();
  Vendor? _selected;

  Set<Marker> _buildMarkers(BuildContext context) {
    return _vendors.map((Vendor vendor) {
      return Marker(
        markerId: MarkerId(vendor.id),
        position: LatLng(vendor.latitude, vendor.longitude),
        infoWindow: InfoWindow(
          title: vendor.name,
          snippet:
              '${vendor.cuisine} - ${vendor.city} - '
              '${context.l10n.rating} ${vendor.rating}',
        ),
        onTap: () => setState(() => _selected = vendor),
      );
    }).toSet();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.nearbyVendors)),
      body: Stack(
        children: <Widget>[
          GoogleMap(
            initialCameraPosition: _initialCamera,
            markers: _buildMarkers(context),
            myLocationButtonEnabled: false,
            compassEnabled: true,
            mapToolbarEnabled: false,
          ),
          if (_selected != null)
            Positioned(
              left: 16,
              right: 16,
              bottom: 20,
              child: _VendorCard(
                vendor: _selected!,
                onClose: () => setState(() => _selected = null),
              ),
            ),
        ],
      ),
    );
  }
}

class _VendorCard extends StatelessWidget {
  const _VendorCard({required this.vendor, required this.onClose});

  final Vendor vendor;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 12, 6, 12),
        child: Row(
          children: <Widget>[
            CircleAvatar(
              backgroundColor: theme.colorScheme.primary,
              child: const Icon(Icons.storefront_rounded, color: Colors.white),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    vendor.name,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${vendor.cuisine} · ${vendor.city}',
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            Row(
              children: <Widget>[
                const Icon(Icons.star_rounded, size: 18, color: Colors.amber),
                Text('${vendor.rating}'),
              ],
            ),
            IconButton(
              onPressed: onClose,
              tooltip: context.l10n.close,
              icon: const Icon(Icons.close_rounded),
            ),
          ],
        ),
      ),
    );
  }
}
