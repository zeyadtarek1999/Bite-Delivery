import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:http/http.dart' as http;

import 'package:latlong2/latlong.dart' as latLng;

import '../../../../config/routes/app_routes.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../generated/locale_keys.g.dart';
import '../../../../shared_widgets/buttons/elevated_btn_widget.dart';
import '../../../../shared_widgets/custom_app_bar/custom_app_bar.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../home_layout/presentation/pages/home_layout.dart';
import '../../../my_orders/presentation/manager/my_orders_cubit.dart';
import '../../../order_details/presentation/manager/order_details_cubit.dart';
import '../../domain/entities/all_product_entity.dart';
import 'package:image/image.dart' as img;

class DeliveryTrackScreen extends StatefulWidget {
  final OrderDetailsEntity order;

  const DeliveryTrackScreen({
    super.key,
    required this.order,
  });

  @override
  State<DeliveryTrackScreen> createState() => _DeliveryTrackScreenState();
}

class _DeliveryTrackScreenState extends State<DeliveryTrackScreen> {
  GoogleMapController? _mapController;
  bool _isLoading = true;
  Position? _currentPosition;
  Set<Polyline> _polylines = {};
  Set<Marker> _markers = {};
  Timer? _locationTimer;
  BitmapDescriptor? _bikeIcon;

  @override
  void initState() {
    super.initState();
    _loadBikeIcon();
    _loadMapData();
    _startLocationPosting();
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

  void _startLocationPosting() {
    _locationTimer = Timer.periodic(const Duration(seconds: 10), (_) async {
      final hasPermission = await _handleLocationPermission();
      if (!hasPermission) return;

      try {
        final position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high,
        );

        context.read<OrderDetailsCubit>().postDeliveryLocation(
              orderId: widget.order.id ?? 0,
              lat: position.latitude.toString(),
              long: position.longitude.toString(),
            );

        log(" Posted location: ${position.latitude}, ${position.longitude}");

        final latLng = LatLng(position.latitude, position.longitude);
        _updateBikeMarker(latLng);
      } catch (e) {
        log(" Failed to get current position: $e");
      }
    });
  }

  void _updateBikeMarker(LatLng position) {
    final bikeMarker = Marker(
      markerId: const MarkerId('bike'),
      position: position,
      icon: _bikeIcon ?? BitmapDescriptor.defaultMarker,
      infoWindow: InfoWindow(title: LocaleKeys.yourLocation.tr()),
    );

    setState(() {
      _markers.removeWhere((m) => m.markerId == const MarkerId('bike'));
      _markers.add(bikeMarker);
    });

    _mapController?.animateCamera(CameraUpdate.newLatLng(position));
  }

  Future<void> _loadMapData() async {
    final hasPermission = await _handleLocationPermission();

    if (!hasPermission) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      return;
    }

    try {
      _currentPosition = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      final start =
          LatLng(_currentPosition!.latitude, _currentPosition!.longitude);
      final end = LatLng(
        double.tryParse(widget.order.address?.lat?.toString() ?? '') ?? 0.0,
        double.tryParse(widget.order.address?.long?.toString() ?? '') ?? 0.0,
      );

      final List<LatLng> routePoints = await _getStreetRoute(start, end);

      _markers = {
        Marker(
          markerId: const MarkerId('start'),
          position: start,
          infoWindow: InfoWindow(title: LocaleKeys.yourLocation.tr()),
          icon:
              BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
        ),
        Marker(
          markerId: const MarkerId('end'),
          position: end,
          infoWindow: InfoWindow(title: LocaleKeys.orderLocation.tr()),
        ),
      };

      _updateBikeMarker(start); // Initial marker

      _polylines = {
        Polyline(
          polylineId: const PolylineId('route'),
          color: AppColors.mainColor,
          width: 5,
          points: routePoints,
        ),
      };

      if (!mounted) return;
      setState(() => _isLoading = false);
    } catch (e) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      _showErrorDialog(context, LocaleKeys.failedToLoadMap.tr());
    }
  }

  Future<List<LatLng>> _getStreetRoute(LatLng start, LatLng end) async {
    const apiKey =
        'eyJvcmciOiI1YjNjZTM1OTc4NTExMTAwMDFjZjYyNDgiLCJpZCI6ImFmYmUzODQ4YzA4YTRmY2RhODlkZjg1NzY3ZmZjZDRlIiwiaCI6Im11cm11cjY0In0=';
    final url = Uri.parse(
        'https://api.openrouteservice.org/v2/directions/driving-car/geojson');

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
      return coords
          .map<LatLng>((c) => LatLng(c[1].toDouble(), c[0].toDouble()))
          .toList();
    } else {
      throw Exception("Failed to fetch route: ${response.body}");
    }
  }

  Future<bool> _handleLocationPermission() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      _showErrorDialog(context, LocaleKeys.locationServiceDisabled.tr());
      return false;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        _showErrorDialog(context, LocaleKeys.locationPermissionDenied.tr());
        return false;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      _showErrorDialog(
          context, LocaleKeys.locationPermissionPermanentlyDenied.tr());
      return false;
    }

    return true;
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

    return WillPopScope(
      onWillPop: () async {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => HomeLayout()),
              (route) => false,
        );
        return true;
      },
      child: Scaffold(
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12),
          child: CustomElevatedButtonWidget(
            btnWidth: double.infinity,
            btnHeight: 50,
            text: LocaleKeys.end_delivery.tr(),
            onPressed: () {
              context
                  .read<MyOrdersCubit>()
                  .completeOrder(widget.order.id ?? 0, context);
            },
            textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).primaryColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
          ),
        ),
        appBar: CustomAppBar(
          title: LocaleKeys.trackDelivery.tr(),
          onBackPressed: () => Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (_) => HomeLayout()),
            (route) => false,
          ),
        ),
        body: Stack(
          children: [
            GoogleMap(
              initialCameraPosition: initialCamera,
              onMapCreated: (controller) => _mapController = controller,
              myLocationEnabled: true,
              myLocationButtonEnabled: true,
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
      ),
    );
  }
}
