import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../domain/entities/delivery_location_entity.dart';
import '../../domain/use_cases/get_delivery_tracking_use_case.dart';
import '../../domain/use_cases/post_delivery_tracking_use_case.dart';

part 'order_details_state.dart';

class OrderDetailsCubit extends Cubit<OrderDetailsState> {
  final GetDeliveryTrackingUseCase getDeliveryTrackingUseCase;
  final PostDeliveryTrackingUseCase postDeliveryTrackingUseCase;

  OrderDetailsCubit({
    required this.getDeliveryTrackingUseCase,
    required this.postDeliveryTrackingUseCase,
  }) : super(OrderDetailsInitial());

  void loadOrderDetails(int orderId) async {
    try {
      emit(OrderDetailsLoading());

      final deliveryLocation = await getDeliveryLocation(orderId);

      emit(OrderDetailsLoaded(
        deliveryLocation: deliveryLocation,
      ));
    } catch (e) {
      emit(OrderDetailsError(error: e.toString()));
    }
  }

  Future<DeliveryLocationEntity> getDeliveryLocation(int orderId) async {
    return await getDeliveryTrackingUseCase(orderId);
  }

  Future<void> postDeliveryLocation({
    required int orderId,
    required String lat,
    required String long,
  }) async {
    try {
      await postDeliveryTrackingUseCase(
        orderId: orderId,
        lat: lat,
        long: long,
      );
     } catch (e) {
      log('[Cubit] Error posting location: $e');
    }
  }
}
