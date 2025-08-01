import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:http/http.dart' as http;

import '../../../../config/routes/app_routes.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../generated/locale_keys.g.dart';
import '../../../../shared_widgets/custom_app_bar/custom_app_bar.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../order_details/domain/entities/delivery_location_entity.dart';
import '../../../order_details/presentation/manager/order_details_cubit.dart';
import '../../domain/entities/all_product_entity.dart';
import 'package:image/image.dart' as img;

class ManagerTrackDeliveryScreen extends StatefulWidget {
  final OrderDetailsEntity order;


  const ManagerTrackDeliveryScreen({
    super.key,
    required this.order
  });

  @override
  State<ManagerTrackDeliveryScreen> createState() => _ManagerTrackDeliveryScreenState();
}

class _ManagerTrackDeliveryScreenState extends State<ManagerTrackDeliveryScreen> {
  GoogleMapController? _mapController;
  bool _isLoading = true;
  Timer? _locationTimer;
  Set<Polyline> _polylines = {};
  Set<Marker> _markers = {};
  BitmapDescriptor? _bikeIcon;

  @override
  void initState() {
    super.initState();
    _loadBikeIcon();
    _fetchAndDisplayLocation();
    _startPollingLocation();
  }

  @override
  void dispose() {
    _locationTimer?.cancel();
    super.dispose();
  }

  Future<void> _loadBikeIcon() async {
    final ByteData byteData =
    await rootBundle.load('assets/images/bike_marker.png');
    final Uint8List bytes = byteData.buffer.asUint8List();

    final img.Image? originalImage = img.decodeImage(bytes);
    final img.Image resized =
    img.copyResize(originalImage!, width: 100, height: 100);

    final Uint8List resizedBytes = Uint8List.fromList(img.encodePng(resized));

    _bikeIcon = BitmapDescriptor.fromBytes(resizedBytes);
  }

  void _startPollingLocation() {
    _locationTimer = Timer.periodic(const Duration(minutes: 1), (_) async {
      _fetchAndDisplayLocation();
    });
  }

  Future<void> _fetchAndDisplayLocation() async {
    try {
      final deliveryLocation = await context.read<OrderDetailsCubit>().getDeliveryLocation(widget.order.delivery?.user?.id ?? 0);

      final currentLatLng = LatLng(
        double.parse(deliveryLocation.current.lat),
        double.parse(deliveryLocation.current.long),
      );
      final destinationLatLng = LatLng(
        double.parse(deliveryLocation.destination.lat),
        double.parse(deliveryLocation.destination.long),
      );

      final routePoints = await _getStreetRoute(currentLatLng, destinationLatLng);

      final bikeMarker = Marker(
        markerId: const MarkerId('bike'),
        position: currentLatLng,
        icon: _bikeIcon ?? BitmapDescriptor.defaultMarker,
        infoWindow: InfoWindow(title: LocaleKeys.currentLocation.tr()),
      );

      final endMarker = Marker(
        markerId: const MarkerId('end'),
        position: destinationLatLng,
        infoWindow: InfoWindow(title: LocaleKeys.deliveryLocation.tr()),
      );

      setState(() {
        _markers = {bikeMarker, endMarker};
        _polylines = {
          Polyline(
            polylineId: const PolylineId('route'),
            color: AppColors.mainColor,
            width: 5,
            points: routePoints,
          ),
        };
        _isLoading = false;
      });

      _mapController?.animateCamera(CameraUpdate.newLatLng(currentLatLng));
    } catch (e) {
      log(' Error fetching delivery location: $e');
      if (mounted) {
        setState(() => _isLoading = false);
        _showErrorDialog(context, LocaleKeys.failedToLoadMap.tr());
      }
    }
  }

  Future<List<LatLng>> _getStreetRoute(LatLng start, LatLng end) async {
    const apiKey = 'eyJvcmciOiI1YjNjZTM1OTc4NTExMTAwMDFjZjYyNDgiLCJpZCI6ImFmYmUzODQ4YzA4YTRmY2RhODlkZjg1NzY3ZmZjZDRlIiwiaCI6Im11cm11cjY0In0=';
    final url = Uri.parse('https://api.openrouteservice.org/v2/directions/driving-car/geojson');

    final response = await http.post(
      url,
      headers: {
        'Authorization': apiKey,
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        "coordinates": [
          [start.longitude, start.latitude],
          [end.longitude, end.latitude],
        ]
      }),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final coords = data['features'][0]['geometry']['coordinates'] as List;
      return coords.map<LatLng>((c) => LatLng(c[1].toDouble(), c[0].toDouble())).toList();
    } else {
      throw Exception("Failed to fetch route: ${response.body}");
    }
  }

  void _showErrorDialog(BuildContext context, String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(LocaleKeys.error.tr()),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(LocaleKeys.ok.tr()),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final initialCamera = CameraPosition(
      target: LatLng(
        double.tryParse(widget.order.address?.lat?.toString() ?? '') ?? 0.0,
        double.tryParse(widget.order.address?.long?.toString() ?? '') ?? 0.0,
      ),
      zoom: 14,
    );

    return Scaffold(
      appBar: CustomAppBar(
        title: LocaleKeys.trackDelivery.tr(),
        onBackPressed: () => Navigator.pop(context),
      ),
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: initialCamera,
            onMapCreated: (controller) => _mapController = controller,
            myLocationEnabled: false,
            myLocationButtonEnabled: false,
            markers: _markers,
            polylines: _polylines,
          ),
          if (_isLoading)
            Container(
              color: Colors.white.withOpacity(0.6),
              child: const Center(
                child: CircularProgressIndicator(),
              ),
            ),
          Positioned(
            top: 16,
            left: 16,
            right: 16,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              decoration: BoxDecoration(
                color: AppColors.containerColor,
                borderRadius: BorderRadius.circular(15.r),
              ),
              child: Row(
                children: [
                  Assets.icons.delivary.svg(width: 45.w, height: 45.w),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.order.delivery?.user?.name ?? '-',
                          style:
                          Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColors.white,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Row(
                          children: [
                            Assets.icons.homeIcon2
                                .svg(color: AppColors.mainColor),
                            SizedBox(width: 8.w),
                            Expanded(
                              child: Text(
                                widget.order.delivery!.branch!.name!,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w300,
                                  color: AppColors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          AppRoutes.myOrderDetailsDeliveryScreen,
                          arguments: widget.order,
                        );
                      },
                      child: Assets.icons.ordersIcon
                          .svg(width: 30.w, color: AppColors.white)),
                ],
              ),
            ),
          ),

        ],
      ),
    );
  }
}
