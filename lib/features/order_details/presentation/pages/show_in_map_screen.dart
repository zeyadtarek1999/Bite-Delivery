import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../../../generated/locale_keys.g.dart';
import '../../../../shared_widgets/custom_app_bar/custom_app_bar.dart';
import '../../../../core/utils/app_colors.dart';

class MapScreen extends StatefulWidget {
  final double latitude;
  final double longitude;

  const MapScreen({super.key, required this.latitude, required this.longitude});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  GoogleMapController? _mapController;
  bool _isMapReady = false;

  @override
  Widget build(BuildContext context) {
    final CameraPosition initialPosition = CameraPosition(
      target: LatLng(widget.latitude, widget.longitude),
      zoom: 15,
    );

    return Scaffold(
      appBar: CustomAppBar(
        onBackPressed: () => Navigator.pop(context),
        title: LocaleKeys.mapLocation.tr(),
      ),
      body: Stack(
        children: [
          // Google Map
          GoogleMap(
            initialCameraPosition: initialPosition,
            onMapCreated: (controller) {
              setState(() {
                _mapController = controller;
                _isMapReady = true;
              });
            },
            markers: {
              Marker(
                markerId: const MarkerId('orderLocation'),
                position: LatLng(widget.latitude, widget.longitude),
                infoWindow: InfoWindow(title: LocaleKeys.deliveryLocation.tr()),
              ),
            },
          ),

          // Loading overlay
          if (!_isMapReady)
            Container(
              color: Colors.white.withOpacity(0.7),
              child: Center(
                child: CircularProgressIndicator(
                  color: AppColors.mainColor,
                  strokeWidth: 3,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
