import 'package:bakeDelivary/features/my_orders/domain/entities/my_order_delivery_entity.dart';
import 'package:bakeDelivary/features/my_orders/domain/use_cases/complete_order_uc.dart';
import 'package:bakeDelivary/features/my_orders/domain/use_cases/fetch_my_order_delivery_uc.dart';
import 'package:bakeDelivary/generated/locale_keys.g.dart';
import 'package:bloc/bloc.dart';
import 'package:bakeDelivary/features/my_orders/domain/use_cases/fetch_my_order_uc.dart';
import 'package:bakeDelivary/features/my_orders/domain/entities/orders_entity.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:meta/meta.dart';

import '../../../home_layout/presentation/pages/home_layout.dart';

part 'my_orders_state.dart';

class MyOrdersCubit extends Cubit<MyOrdersState> {
  final FetchOrdersUseCase fetchOrdersUseCase;
  final FetchMyDeliveryOrdersUseCase fetchMyDeliveryOrdersUseCase;
  final CompleteOrderUseCase completeOrderUseCase;

 /// Pagination state
  int? nextPage = 1;

  MyOrdersCubit({required this.fetchOrdersUseCase ,required this.fetchMyDeliveryOrdersUseCase,  required this.completeOrderUseCase,
  }) : super(MyOrdersInitial());

  void loadOrders({required int page, required int limit, bool reset = false}) async {
    try {
      emit(MyOrdersLoading());

      if (reset) {
        nextPage = 1;
       /// Clear the previous orders if the pagination is reset
        emit(MyOrdersInitial());
      }

      if (nextPage != null) {
       /// Fetch the orders with pagination
        final ordersWithPagination = await fetchOrdersUseCase.execute(page: nextPage!, limit: limit);

       /// Check if the nextPage is null (meaning there's no more data to fetch)
        nextPage = ordersWithPagination.pagination.nextPage;

       /// Fetch orders and emit the state with the loaded orders and pagination data
        emit(MyOrdersLoaded(
          orders: ordersWithPagination.orders,
          pagination: ordersWithPagination.pagination,
        ));
      } else {
       /// No more data, return an empty list
        emit(MyOrdersLoaded(
          orders: [],
          pagination: PaginationEntity(currentPage: 1, totalPages: 1),
        ));
      }
    } catch (e) {
     /// In case of error, emit an error state
      emit(MyOrdersError(error: e.toString()));
    }
  }
  List<OrderEntityDelivery> deliveryOrders = [];

  // Future<void> loadDeliveryOrders() async {
  //   emit(DeliveryOrdersLoading());
  //   try {
  //     deliveryOrders = await fetchMyDeliveryOrdersUseCase.execute();
  //     emit(DeliveryOrdersLoaded(deliveryOrders));
  //   } catch (e) {
  //     emit(DeliveryOrdersError(e.toString()));
  //   }
  // }
  Future<void> completeOrder(int orderId, BuildContext context) async {
    emit(CompleteOrderLoading());
    try {
      await completeOrderUseCase.execute(orderId);

       Fluttertoast.showToast(
         msg: LocaleKeys.orderCompletedSuccessfully.tr(),
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.green,
        textColor: Colors.white,
        fontSize: 14.0,
      );

      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => HomeLayout()),
            (route) => false,
      );

      emit(CompleteOrderSuccess());
    } catch (e) {
      emit(CompleteOrderError(e.toString()));
    }
  }

}
